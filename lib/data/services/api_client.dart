import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../domain/local_file.dart';
import '../../utils/app_failure.dart';
import '../../utils/app_log.dart';
import '../../utils/result.dart';

/// Chamada à API, descrita sem abrir conexão para poder ser repetida.
class ApiRequest {
  const ApiRequest(
    this.method,
    this.path, {
    this.body,
    this.upload,
    this.timeout = const Duration(seconds: 15),
  });

  final String method;

  /// Caminho depois de `/api/v1`, com a consulta.
  final String path;
  final Map<String, Object?>? body;
  final ApiUpload? upload;
  final Duration timeout;
}

/// Arquivo enviado como `multipart/form-data`, acompanhado de campos de texto.
class ApiUpload {
  const ApiUpload(this.file, {this.fields = const {}});

  final LocalFile file;
  final Map<String, String> fields;
}

/// Traduz a API HTTP para [Result]. Não guarda sessão.
class ApiClient {
  ApiClient({required this._baseUrl, required this._client});

  final Uri _baseUrl;
  final http.Client _client;

  /// Envia e interpreta uma resposta JSON.
  Future<Result<T>> send<T>(
    ApiRequest request,
    T Function(Object? json) decode, {
    String? accessToken,
  }) => _exchange(request, accessToken, (response) async {
    final text = await response.stream.bytesToString();
    return _decode(request, text, decode);
  });

  /// Grava o conteúdo da resposta em [target].
  Future<Result<File>> download(
    ApiRequest request,
    File target, {
    String? accessToken,
  }) => _exchange(request, accessToken, (response) async {
    final sink = target.openWrite();
    try {
      await sink.addStream(response.stream);
    } finally {
      await sink.close();
    }
    return Ok(target);
  });

  Future<Result<T>> _exchange<T>(
    ApiRequest request,
    String? accessToken,
    Future<Result<T>> Function(http.StreamedResponse response) read,
  ) async {
    final elapsed = Stopwatch()..start();
    final abort = Completer<void>();
    final timer = Timer(request.timeout, abort.complete);
    try {
      final message = _build(request, abort.future);
      if (accessToken != null) {
        message.headers['Authorization'] = 'Bearer $accessToken';
      }

      final response = await _client.send(message);
      _log(request, elapsed, status: response.statusCode);
      return response.statusCode < 400
          ? await read(response)
          : Failure(await _refusal(response));
    } on FileSystemException catch (error) {
      _log(request, elapsed, error: error);
      return const Failure(UnexpectedFailure());
    } on http.ClientException catch (error) {
      _log(request, elapsed, error: error);
      return const Failure(OfflineFailure());
    } on IOException catch (error) {
      _log(request, elapsed, error: error);
      return const Failure(OfflineFailure());
    } finally {
      timer.cancel();
    }
  }

  http.BaseRequest _build(ApiRequest request, Future<void> abortTrigger) {
    final url = _baseUrl.resolve('/api/v1${request.path}');
    if (request.upload case final upload?) {
      final file = upload.file;
      return http.AbortableMultipartRequest(
          request.method,
          url,
          abortTrigger: abortTrigger,
        )
        ..fields.addAll(upload.fields)
        ..files.add(
          http.MultipartFile(
            'file',
            file.open(),
            file.length,
            filename: file.name,
          ),
        );
    }

    final message = http.AbortableRequest(
      request.method,
      url,
      abortTrigger: abortTrigger,
    );
    if (request.body case final body?) {
      message
        ..headers['Content-Type'] = 'application/json; charset=utf-8'
        ..body = jsonEncode(body);
    }
    return message;
  }

  Result<T> _decode<T>(
    ApiRequest request,
    String text,
    T Function(Object? json) decode,
  ) {
    try {
      return Ok(decode(text.isEmpty ? null : jsonDecode(text)));
      // Um campo ausente ou de outro tipo aparece como TypeError ou exceção,
      // conforme o conversor. Aqui os dois significam contrato quebrado.
      // ignore: avoid_catches_without_on_clauses
    } catch (error) {
      logEvent(LogLevel.error, 'api_contract_broken', {
        'path': loggablePath(request.path),
        'error': error.runtimeType.toString(),
      });
      return const Failure(UnexpectedFailure());
    }
  }

  Future<ApiFailure> _refusal(http.StreamedResponse response) async {
    final status = response.statusCode;
    final text = await response.stream.bytesToString();
    final fallback = ApiFailure(
      status: status,
      code: 'HTTP_$status',
      message: 'O Protocolaí não conseguiu atender agora. Tente mais tarde.',
    );
    try {
      return switch (jsonDecode(text)) {
        {'title': final String title, 'code': final String code} &&
            final Map<String, Object?> problem =>
          ApiFailure(
            status: status,
            code: code,
            message: title,
            fieldErrors: _fieldErrors(problem['errors']),
          ),
        _ => fallback,
      };
    } on FormatException {
      return fallback;
    }
  }

  static Map<String, String> _fieldErrors(Object? errors) => {
    if (errors is Map<String, Object?>)
      for (final MapEntry(:key, :value) in errors.entries)
        if (value case [final String first, ...]) key: first,
  };

  void _log(
    ApiRequest request,
    Stopwatch elapsed, {
    int? status,
    Object? error,
  }) => logEvent(
    status != null && status < 400 ? LogLevel.info : LogLevel.warn,
    'api_call',
    {
      'method': request.method,
      'path': loggablePath(request.path),
      'durationMs': elapsed.elapsedMilliseconds,
      'status': ?status,
      if (error != null) 'error': error.runtimeType.toString(),
    },
  );
}
