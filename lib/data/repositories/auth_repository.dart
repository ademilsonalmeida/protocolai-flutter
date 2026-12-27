import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../domain/models/account.dart';
import '../../utils/app_failure.dart';
import '../../utils/app_log.dart';
import '../../utils/clock.dart';
import '../../utils/result.dart';
import '../services/api_client.dart';
import '../services/authorized_api.dart';
import '../services/local_data.dart';
import '../services/session_store.dart';

/// Conta e sessão da pessoa. Avisa os ouvintes quando ela entra ou sai.
abstract class AuthRepository extends ChangeNotifier {
  bool get isSignedIn;

  /// A última sessão foi encerrada pela API, e não pela pessoa.
  bool get hasExpired;

  Future<Result<void>> register({
    required String name,
    required String email,
    required String password,
  });

  Future<Result<void>> login({required String email, required String password});

  /// Encerra a sessão e apaga os dados deste aparelho.
  Future<Result<void>> logout();

  Future<Result<UserProfile>> loadProfile();

  /// Exclui a conta na API e os dados deste aparelho.
  Future<Result<void>> deleteAccount(String password);
}

class AuthRepositoryRemote extends AuthRepository implements AccessTokenSource {
  AuthRepositoryRemote({
    required this._client,
    required this._store,
    required this._localData,
    this._now = systemClock,
  });

  static const _renewalMargin = Duration(seconds: 30);

  final ApiClient _client;
  final SessionStore _store;
  final LocalData _localData;
  final Clock _now;
  late final _api = AuthorizedApi(_client, this);

  Session? _session;
  bool _hasExpired = false;
  Future<Result<String>>? _renewal;

  @override
  bool get isSignedIn => _session != null;

  @override
  bool get hasExpired => _hasExpired;

  @override
  String? get userId => _session?.userId;

  /// Recupera a sessão guardada. Chame uma vez, ao abrir o aplicativo.
  ///
  /// O Keychain sobrevive à desinstalação no iOS; o banco local, não. Uma
  /// sessão sem dono no banco é de uma instalação anterior.
  Future<void> restore() async {
    final session = await _readSession();
    if (session != null && session.userId == await _localData.readOwner()) {
      _session = session;
      notifyListeners();
    } else {
      await _store.clear();
    }
  }

  @override
  Future<Result<void>> register({
    required String name,
    required String email,
    required String password,
  }) => _start('/users', {'name': name, 'email': email, 'password': password});

  @override
  Future<Result<void>> login({
    required String email,
    required String password,
  }) => _start('/auth/login', {'email': email, 'password': password});

  @override
  Future<Result<void>> logout() async {
    final session = _session;
    await _endLocally();
    // Sem conexão, o refresh token esquecido aqui vence sozinho em 30 dias.
    if (session != null) {
      await _client.send(
        ApiRequest(
          'POST',
          '/auth/logout',
          body: {'refreshToken': session.refreshToken},
        ),
        (_) {},
      );
    }
    return const Ok(null);
  }

  @override
  Future<Result<UserProfile>> loadProfile() => _api.send(
    const ApiRequest('GET', '/users/me'),
    (json) => UserProfile.fromJson(json! as Map<String, Object?>),
  );

  @override
  Future<Result<void>> deleteAccount(String password) async {
    final result = await _api.run(
      ApiRequest('DELETE', '/users/me', body: {'password': password}),
    );
    switch (result) {
      case Ok():
        await _endLocally();
        return result;
      case Failure(reason: ApiFailure(code: 'INVALID_CREDENTIALS') && final it):
        return Failure(_wrongPassword(it));
      case Failure():
        return result;
    }
  }

  @override
  Future<Result<String>> accessToken({String? rejected}) async {
    final session = _session;
    if (session == null) {
      return const Failure(SessionExpiredFailure());
    }

    final remaining = session.expiresAt.difference(_now());
    return session.accessToken != rejected && remaining > _renewalMargin
        ? Ok(session.accessToken)
        : _renewal ??= _renew(session).whenComplete(() => _renewal = null);
  }

  Future<Result<void>> _start(String path, Map<String, Object?> body) async {
    final result = await _client.send(
      ApiRequest('POST', path, body: body),
      _decodeSession,
    );
    switch (result) {
      case Failure(:final reason):
        return Failure(reason);
      case Ok(value: final session):
        await _localData.claimFor(session.userId);
        await _store.write(session);
        _session = session;
        _hasExpired = false;
        notifyListeners();
        return const Ok(null);
    }
  }

  // Reapresentar um refresh token revoga a sessão, por isso o par novo é
  // gravado antes de qualquer uso.
  Future<Result<String>> _renew(Session session) async {
    final result = await _client.send(
      ApiRequest(
        'POST',
        '/auth/refresh',
        body: {'refreshToken': session.refreshToken},
      ),
      _decodeSession,
    );
    if (_session != session) {
      return const Failure(SessionExpiredFailure());
    }

    switch (result) {
      case Ok(value: final renewed):
        await _store.write(renewed);
        _session = renewed;
        return Ok(renewed.accessToken);
      case Failure(reason: ApiFailure(code: 'INVALID_REFRESH_TOKEN')):
        await _expire();
        return const Failure(SessionExpiredFailure());
      case Failure(:final reason):
        return Failure(reason);
    }
  }

  Future<void> _expire() async {
    logEvent(LogLevel.warn, 'session_expired');
    _session = null;
    _hasExpired = true;
    await _store.clear();
    notifyListeners();
  }

  Future<void> _endLocally() async {
    _session = null;
    _hasExpired = false;
    await _store.clear();
    await _localData.clear();
    notifyListeners();
  }

  Future<Session?> _readSession() async {
    try {
      return await _store.read();
    } on Exception catch (error) {
      // O sistema pode perder a chave que protege os tokens.
      logEvent(LogLevel.error, 'session_unreadable', {
        'error': error.runtimeType.toString(),
      });
      return null;
    }
  }

  // O vencimento parte da duração do token e do relógio deste aparelho: com o
  // relógio adiantado, o horário da API pareceria sempre vencido.
  Session _decodeSession(Object? json) {
    final body = json! as Map<String, Object?>;
    final accessToken = body['accessToken']! as String;
    final claims = _claimsOf(accessToken);
    final lifetime = (claims['exp']! as int) - (claims['iat']! as int);
    return Session(
      userId: claims['sub']! as String,
      accessToken: accessToken,
      expiresAt: _now().add(Duration(seconds: lifetime)),
      refreshToken: body['refreshToken']! as String,
    );
  }

  // A assinatura é conferida pela API; aqui só interessam o dono e a duração.
  static Map<String, Object?> _claimsOf(String token) {
    final payload = base64Url.normalize(token.split('.')[1]);
    return jsonDecode(utf8.decode(base64Url.decode(payload)))
        as Map<String, Object?>;
  }

  static ApiFailure _wrongPassword(ApiFailure failure) {
    const message = 'Senha incorreta.';
    return ApiFailure(
      status: failure.status,
      code: failure.code,
      message: message,
      fieldErrors: const {'password': message},
    );
  }
}
