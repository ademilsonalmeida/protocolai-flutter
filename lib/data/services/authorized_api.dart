import 'dart:io';

import '../../utils/app_failure.dart';
import '../../utils/result.dart';
import 'api_client.dart';

/// Quem fornece um token válido e sabe renová-lo.
abstract interface class AccessTokenSource {
  /// Pessoa conectada, ou nulo sem sessão.
  String? get userId;

  /// [rejected] é o token que a API acabou de recusar, se houver.
  Future<Result<String>> accessToken({String? rejected});
}

/// Chamadas em nome da pessoa conectada. Um token recusado é renovado e a
/// chamada é repetida uma única vez.
class AuthorizedApi {
  const AuthorizedApi(this._client, this._tokens);

  final ApiClient _client;
  final AccessTokenSource _tokens;

  Future<Result<T>> send<T>(
    ApiRequest request,
    T Function(Object? json) decode,
  ) =>
      _authorized((token) => _client.send(request, decode, accessToken: token));

  Future<Result<void>> run(ApiRequest request) => send(request, (_) {});

  Future<Result<File>> download(ApiRequest request, File target) => _authorized(
    (token) => _client.download(request, target, accessToken: token),
  );

  Future<Result<T>> _authorized<T>(
    Future<Result<T>> Function(String token) call,
  ) async {
    final userId = _tokens.userId;
    final result = await _withToken(call);
    // Quem chamou pode ter saído da conta enquanto a resposta vinha. Gravá-la
    // agora misturaria dados de duas pessoas.
    return _tokens.userId == userId
        ? result
        : const Failure(SessionExpiredFailure());
  }

  Future<Result<T>> _withToken<T>(
    Future<Result<T>> Function(String token) call, {
    String? rejected,
  }) async {
    switch (await _tokens.accessToken(rejected: rejected)) {
      case Failure(:final reason):
        return Failure(reason);
      case Ok(value: final token):
        final result = await call(token);
        return rejected == null && _isTokenRefused(result)
            ? _withToken(call, rejected: token)
            : result;
    }
  }

  // Uma senha errada também responde 401, mas com código próprio.
  static bool _isTokenRefused(Result<Object?> result) => switch (result) {
    Failure(reason: ApiFailure(code: 'HTTP_401')) => true,
    _ => false,
  };
}
