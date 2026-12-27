import '../../domain/models/complaint.dart';
import '../../domain/models/drafts.dart';
import '../../domain/models/facts.dart';
import '../../domain/models/local_records.dart';
import '../../utils/clock.dart';
import '../../utils/result.dart';
import '../services/api_client.dart';
import '../services/authorized_api.dart';
import '../services/complaint_loader.dart';
import '../services/complaint_store.dart';

/// Reclamações já enviadas. A leitura vem sempre do aparelho; as mudanças
/// exigem conexão e gravam aqui a resposta da API.
abstract interface class ComplaintRepository {
  Stream<ComplaintList> watchList(ComplaintStatus? status);

  Stream<ComplaintDetails> watchDetails(String id);

  Future<Result<void>> refreshList();

  Future<Result<void>> refresh(String id);

  Future<Result<void>> edit(String id, ComplaintDraft draft);

  Future<Result<void>> delete(String id);

  /// Registra algo que aconteceu depois da reclamação.
  Future<Result<void>> report(String id, ComplaintFact fact);

  Future<Result<void>> requestRecording(
    String id,
    String contactId,
    DateTime requestedAt,
  );

  Future<Result<void>> removeContact(String id, String contactId);
}

class ComplaintRepositoryRemote implements ComplaintRepository {
  const ComplaintRepositoryRemote({
    required this._api,
    required this._store,
    required this._loader,
    this._now = systemClock,
  });

  static const _pageSize = 100;

  final AuthorizedApi _api;
  final ComplaintStore _store;
  final ComplaintLoader _loader;
  final Clock _now;

  @override
  Stream<ComplaintList> watchList(ComplaintStatus? status) =>
      _store.watchList(status);

  @override
  Stream<ComplaintDetails> watchDetails(String id) => _store.watchDetails(id);

  @override
  Future<Result<void>> refreshList() async {
    final startedAt = _now();
    final summaries = <ComplaintSummary>[];
    var total = 1;
    for (var page = 1; summaries.length < total; page++) {
      switch (await _loadPage(page)) {
        case Failure(:final reason):
          return Failure(reason);
        case Ok(value: (:final items, :final totalItems)):
          // Uma página vazia encerra a leitura mesmo que o total tenha mudado
          // entre as chamadas.
          total = items.isEmpty ? summaries.length : totalItems;
          summaries.addAll(items);
      }
    }
    await _store.replaceAll(summaries, startedAt);
    return const Ok(null);
  }

  // A API ainda não conhece uma reclamação que está na fila.
  @override
  Future<Result<void>> refresh(String id) async =>
      await _store.isPending(id) ? const Ok(null) : _loader.load(id);

  @override
  Future<Result<void>> edit(String id, ComplaintDraft draft) =>
      _change('PUT', '/complaints/$id', draft.toJson());

  @override
  Future<Result<void>> delete(String id) async {
    final result = await _api.run(ApiRequest('DELETE', '/complaints/$id'));
    if (result is Ok) {
      await _store.remove(id);
    }
    return result;
  }

  @override
  Future<Result<void>> report(String id, ComplaintFact fact) =>
      _change('POST', '/complaints/$id/${fact.path}', fact.body);

  @override
  Future<Result<void>> requestRecording(
    String id,
    String contactId,
    DateTime requestedAt,
  ) => _change(
    'POST',
    '/complaints/$id/contacts/$contactId/recording-request',
    occurredAtBody(requestedAt),
  );

  @override
  Future<Result<void>> removeContact(String id, String contactId) async {
    final path = '/complaints/$id/contacts/$contactId';
    final result = await _api.run(ApiRequest('DELETE', path));
    return result is Ok ? _loader.load(id) : result;
  }

  Future<Result<void>> _change(
    String method,
    String path,
    Map<String, Object?>? body,
  ) async {
    final result = await _api.send(
      ApiRequest(method, path, body: body),
      (json) => Complaint.fromJson(json! as Map<String, Object?>),
    );
    if (result case Ok(value: final complaint)) {
      await _store.save(complaint);
    }
    return result;
  }

  Future<Result<({List<ComplaintSummary> items, int totalItems})>> _loadPage(
    int page,
  ) => _api.send(
    ApiRequest('GET', '/complaints?page=$page&pageSize=$_pageSize'),
    (json) {
      final body = json! as Map<String, Object?>;
      return (
        items: [
          for (final item in body['items']! as List<Object?>)
            ComplaintSummary.fromJson(item! as Map<String, Object?>),
        ],
        totalItems: body['totalItems']! as int,
      );
    },
  );
}
