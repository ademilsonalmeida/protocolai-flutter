import 'dart:convert';

import 'package:uuid/uuid.dart';

import '../../domain/models/complaint.dart';
import '../../domain/models/drafts.dart';
import '../../domain/models/local_records.dart';
import '../../utils/app_failure.dart';
import '../../utils/app_log.dart';
import '../../utils/result.dart';
import '../services/api_client.dart';
import '../services/app_database.dart';
import '../services/authorized_api.dart';
import '../services/complaint_loader.dart';
import '../services/complaint_store.dart';

/// Registros feitos no aparelho e o envio deles, na ordem em que nasceram.
abstract interface class OutboxRepository {
  /// Quantos registros ainda não chegaram à API.
  Stream<int> watchSize();

  /// Guarda uma reclamação para envio e devolve o identificador dela.
  Future<String> addComplaint(ComplaintDraft draft);

  Future<void> addContact(String complaintId, ContactDraft draft);

  /// Corrige uma reclamação recusada e devolve o identificador, que só muda
  /// quando a recusa foi por ele já existir.
  Future<String> correctComplaint(
    PendingComplaint rejected,
    ComplaintDraft draft,
  );

  Future<void> correctContact(PendingContact rejected, ContactDraft draft);

  Future<void> discard(String id);

  /// Envia o que estiver na fila. Chamadas simultâneas compartilham o envio.
  Future<Result<void>> send();
}

class OutboxRepositoryRemote implements OutboxRepository {
  OutboxRepositoryRemote({
    required this._api,
    required this._store,
    required this._loader,
  });

  final AuthorizedApi _api;
  final ComplaintStore _store;
  final ComplaintLoader _loader;
  Future<Result<void>>? _sending;

  @override
  Stream<int> watchSize() => _store.watchOutboxSize();

  @override
  Future<String> addComplaint(ComplaintDraft draft) async {
    final id = _newId();
    await _store.enqueueComplaint(id, draft);
    return id;
  }

  @override
  Future<void> addContact(String complaintId, ContactDraft draft) =>
      _store.enqueueContact(complaintId, _newId(), draft);

  @override
  Future<String> correctComplaint(
    PendingComplaint rejected,
    ComplaintDraft draft,
  ) async {
    final newId = _idForCorrection(rejected);
    await _store.correctComplaint(rejected.id, draft, newId: newId);
    return newId;
  }

  @override
  Future<void> correctContact(PendingContact rejected, ContactDraft draft) =>
      _store.correctContact(
        rejected.id,
        draft,
        newId: _idForCorrection(rejected),
      );

  @override
  Future<void> discard(String id) => _store.discard(id);

  @override
  Future<Result<void>> send() =>
      _sending ??= _sendAll().whenComplete(() => _sending = null);

  Future<Result<void>> _sendAll() async {
    var item = await _store.nextToSend();
    while (item != null) {
      final failure = await switch (item.kind) {
        OutboxKind.complaint => _sendComplaint(item),
        OutboxKind.contact => _sendContact(item),
      };
      switch (failure) {
        case null:
          logEvent(LogLevel.info, 'outbox_sent', {'kind': item.kind.name});
        case ApiFailure(isTemporary: false):
          logEvent(LogLevel.warn, 'outbox_rejected', {
            'kind': item.kind.name,
            'code': failure.code,
          });
          await _store.reject(item, failure);
        case _:
          return Failure(failure);
      }
      item = await _store.nextToSend();
    }
    return const Ok(null);
  }

  Future<AppFailure?> _sendComplaint(OutboxItem item) async {
    final result = await _api.send(
      ApiRequest('POST', '/complaints', body: _bodyOf(item)),
      (json) => Complaint.fromJson(json! as Map<String, Object?>),
    );
    switch (result) {
      case Failure(:final reason):
        return reason;
      case Ok(value: final complaint):
        await _store.completeComplaint(item, complaint);
        return null;
    }
  }

  Future<AppFailure?> _sendContact(OutboxItem item) async {
    final id = item.complaintId;
    final result = await _api.send(
      ApiRequest('POST', '/complaints/$id/contacts', body: _bodyOf(item)),
      (json) => Contact.fromJson(json! as Map<String, Object?>),
    );
    switch (result) {
      case Failure(:final reason):
        return reason;
      case Ok(value: final contact):
        await _store.completeContact(item, contact);
        // O contato cria o prazo de guarda da gravação. Se esta leitura
        // falhar, o prazo aparece na próxima atualização.
        await _loader.load(id);
        return null;
    }
  }

  static Map<String, Object?> _bodyOf(OutboxItem item) =>
      jsonDecode(item.body) as Map<String, Object?>;

  static String _idForCorrection(PendingRecord<Object> record) =>
      record.rejection?.code == 'ID_ALREADY_IN_USE' ? _newId() : record.id;

  static String _newId() => const Uuid().v7();
}
