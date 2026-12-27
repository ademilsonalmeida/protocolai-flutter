import 'dart:convert';

import 'package:drift/drift.dart';

import '../../domain/models/complaint.dart';
import '../../domain/models/drafts.dart';
import '../../domain/models/local_records.dart';
import '../../utils/app_failure.dart';
import '../../utils/clock.dart';
import 'app_database.dart';

/// Cópia local das reclamações e fila do que ainda falta enviar.
class ComplaintStore {
  const ComplaintStore(this._db, {this._now = systemClock});

  final AppDatabase _db;
  final Clock _now;

  Stream<ComplaintList> watchList(ComplaintStatus? status) =>
      _db.watchTables({_db.cachedComplaints, _db.outboxItems}, () async {
        final query = _db.select(_db.cachedComplaints)
          ..orderBy([(row) => OrderingTerm.desc(row.registeredAt)]);
        if (status != null) {
          query.where((row) => row.status.equals(status.name));
        }
        final rows = await query.get();
        // Para quem usa, uma reclamação não enviada ainda não tem resposta.
        final showsPending = status == null || status == ComplaintStatus.open;
        return ComplaintList(
          pending: showsPending ? await _pendingComplaints() : const [],
          sent: [
            for (final row in rows)
              ComplaintSummary.fromJson(_decode(row.summary)),
          ],
        );
      });

  Stream<ComplaintDetails> watchDetails(String id) =>
      _db.watchTables({_db.cachedComplaints, _db.outboxItems}, () async {
        final items = await _itemsOf(id);
        return ComplaintDetails(
          pending: items
              .where((item) => item.kind == OutboxKind.complaint)
              .map(_pendingComplaint)
              .firstOrNull,
          sent: await _find(id),
          contacts: [
            for (final item in items)
              if (item.kind == OutboxKind.contact) _pendingContact(item),
          ],
        );
      });

  Future<bool> isPending(String complaintId) async {
    final items = await _itemsOf(complaintId);
    return items.any((item) => item.kind == OutboxKind.complaint);
  }

  Stream<int> watchOutboxSize() {
    final size = _db.outboxItems.sequence.count();
    return (_db.selectOnly(
      _db.outboxItems,
    )..addColumns([size])).map((row) => row.read(size)!).watchSingle();
  }

  Future<void> save(Complaint complaint) => _db
      .into(_db.cachedComplaints)
      .insertOnConflictUpdate(_rowOf(complaint.summary, complaint));

  /// Apaga a cópia e os contatos ainda não enviados, que perderam o destino.
  Future<void> remove(String id) => _db.transaction(() async {
    await (_db.delete(
      _db.cachedComplaints,
    )..where((row) => row.id.equals(id))).go();
    await (_db.delete(
      _db.outboxItems,
    )..where((row) => row.complaintId.equals(id))).go();
  });

  /// Troca a listagem inteira. Linhas gravadas depois de [startedAt] são mais
  /// novas que a resposta e ficam como estão.
  Future<void> replaceAll(
    List<ComplaintSummary> summaries,
    DateTime startedAt,
  ) => _db.transaction(() async {
    final table = _db.cachedComplaints;
    final ids = {for (final summary in summaries) summary.id};
    final existing = {
      for (final row in await _db.select(table).get()) row.id: row,
    };
    for (final row in existing.values) {
      if (!ids.contains(row.id) && row.savedAt.isBefore(startedAt)) {
        await remove(row.id);
      }
    }
    for (final summary in summaries) {
      final current = existing[summary.id];
      if (current == null || current.savedAt.isBefore(startedAt)) {
        await _db.into(table).insertOnConflictUpdate(_rowOf(summary));
      }
    }
  });

  Future<void> enqueueComplaint(String id, ComplaintDraft draft) =>
      _enqueue(id, id, OutboxKind.complaint, draft.toJson());

  Future<void> enqueueContact(
    String complaintId,
    String id,
    ContactDraft draft,
  ) => _enqueue(id, complaintId, OutboxKind.contact, draft.toJson());

  /// Corrige um registro recusado sem tirá-lo do lugar na fila. Quando a
  /// reclamação troca de identificador, os contatos dela acompanham.
  Future<void> correctComplaint(
    String id,
    ComplaintDraft draft, {
    required String newId,
  }) => _db.transaction(() async {
    await (_db.update(_db.outboxItems)
          ..where((row) => row.complaintId.equals(id)))
        .write(OutboxItemsCompanion(complaintId: Value(newId)));
    await _correct(id, newId, draft.toJson());
  });

  Future<void> correctContact(
    String id,
    ContactDraft draft, {
    required String newId,
  }) => _correct(id, newId, draft.toJson());

  /// Tira da fila. Descartar uma reclamação descarta os contatos dela.
  Future<void> discard(String id) => (_db.delete(
    _db.outboxItems,
  )..where((row) => row.id.equals(id) | row.complaintId.equals(id))).go();

  /// Próximo registro a enviar. Uma recusa segura os demais registros da mesma
  /// reclamação, que dependem dela, e deixa as outras seguirem.
  Future<OutboxItem?> nextToSend() async {
    final blocked = <String>{};
    for (final item in await _allItems()) {
      if (item.rejection != null) {
        blocked.add(item.complaintId);
      } else if (!blocked.contains(item.complaintId)) {
        return item;
      }
    }
    return null;
  }

  Future<void> reject(OutboxItem item, ApiFailure failure) =>
      (_db.update(
        _db.outboxItems,
      )..where((row) => row.sequence.equals(item.sequence))).write(
        OutboxItemsCompanion(
          rejection: Value(jsonEncode(_failureToJson(failure))),
        ),
      );

  Future<void> completeComplaint(OutboxItem item, Complaint complaint) =>
      _db.transaction(() async {
        await save(complaint);
        await _dequeue(item);
      });

  Future<void> completeContact(OutboxItem item, Contact contact) =>
      _db.transaction(() async {
        final complaint = await _find(item.complaintId);
        if (complaint != null) {
          final others = complaint.contacts.where((c) => c.id != contact.id);
          final contacts = [...others, contact]
            ..sort((a, b) => a.occurredAt.compareTo(b.occurredAt));
          await save(complaint.copyWith(contacts: contacts));
        }
        await _dequeue(item);
      });

  Future<void> _enqueue(
    String id,
    String complaintId,
    OutboxKind kind,
    Map<String, Object?> draft,
  ) => _db
      .into(_db.outboxItems)
      .insert(
        OutboxItemsCompanion.insert(
          id: id,
          complaintId: complaintId,
          kind: kind,
          body: _bodyOf(id, draft),
        ),
      );

  Future<void> _correct(String id, String newId, Map<String, Object?> draft) =>
      (_db.update(_db.outboxItems)..where((row) => row.id.equals(id))).write(
        OutboxItemsCompanion(
          id: Value(newId),
          body: Value(_bodyOf(newId, draft)),
          rejection: const Value(null),
        ),
      );

  static String _bodyOf(String id, Map<String, Object?> draft) =>
      jsonEncode({'id': id, ...draft});

  Future<void> _dequeue(OutboxItem item) => (_db.delete(
    _db.outboxItems,
  )..where((row) => row.sequence.equals(item.sequence))).go();

  Future<List<OutboxItem>> _allItems() => (_db.select(
    _db.outboxItems,
  )..orderBy([(row) => OrderingTerm.asc(row.sequence)])).get();

  Future<List<OutboxItem>> _itemsOf(String complaintId) async => [
    for (final item in await _allItems())
      if (item.complaintId == complaintId) item,
  ];

  Future<List<PendingComplaint>> _pendingComplaints() async => [
    for (final item in await _allItems())
      if (item.kind == OutboxKind.complaint) _pendingComplaint(item),
  ];

  Future<Complaint?> _find(String id) async {
    final query = _db.select(_db.cachedComplaints)
      ..where((row) => row.id.equals(id));
    final detail = (await query.getSingleOrNull())?.detail;
    return detail == null ? null : Complaint.fromJson(_decode(detail));
  }

  CachedComplaintsCompanion _rowOf(
    ComplaintSummary summary, [
    Complaint? complaint,
  ]) => CachedComplaintsCompanion.insert(
    id: summary.id,
    status: summary.status.name,
    registeredAt: summary.registeredAt,
    summary: jsonEncode(summary.toJson()),
    // A listagem não traz o detalhe; sem ele, a cópia anterior permanece.
    detail: complaint == null
        ? const Value.absent()
        : Value(jsonEncode(complaint.toJson())),
    savedAt: _now(),
  );

  static PendingComplaint _pendingComplaint(OutboxItem item) => PendingRecord(
    id: item.id,
    draft: ComplaintDraft.fromJson(_decode(item.body)),
    rejection: _rejectionOf(item),
  );

  static PendingContact _pendingContact(OutboxItem item) => PendingRecord(
    id: item.id,
    draft: ContactDraft.fromJson(_decode(item.body)),
    rejection: _rejectionOf(item),
  );
}

Map<String, Object?> _decode(String text) =>
    jsonDecode(text) as Map<String, Object?>;

Map<String, Object?> _failureToJson(ApiFailure failure) => {
  'status': failure.status,
  'code': failure.code,
  'message': failure.message,
  'fieldErrors': failure.fieldErrors,
};

ApiFailure? _rejectionOf(OutboxItem item) {
  if (item.rejection == null) {
    return null;
  }

  final json = _decode(item.rejection!);
  return ApiFailure(
    status: json['status']! as int,
    code: json['code']! as String,
    message: json['message']! as String,
    fieldErrors: (json['fieldErrors']! as Map<String, Object?>)
        .cast<String, String>(),
  );
}
