import '../../domain/models/complaint.dart';
import '../../utils/app_failure.dart';
import '../../utils/result.dart';
import 'api_client.dart';
import 'authorized_api.dart';
import 'complaint_store.dart';

/// Traz a versão atual de uma reclamação para o aparelho.
class ComplaintLoader {
  const ComplaintLoader(this._api, this._store);

  final AuthorizedApi _api;
  final ComplaintStore _store;

  /// Uma reclamação que a API não tem mais também sai do aparelho.
  Future<Result<void>> load(String id) async {
    final result = await _api.send(
      ApiRequest('GET', '/complaints/$id'),
      (json) => Complaint.fromJson(json! as Map<String, Object?>),
    );
    switch (result) {
      case Ok(value: final complaint):
        await _store.save(complaint);
      case Failure(reason: ApiFailure(code: 'COMPLAINT_NOT_FOUND')):
        await _store.remove(id);
      case Failure():
        break;
    }
    return result;
  }
}
