import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'package:protocolai/data/services/api_client.dart';
import 'package:protocolai/domain/local_file.dart';
import 'package:protocolai/utils/app_failure.dart';
import 'package:protocolai/utils/result.dart';

/// Usa um servidor HTTP real, para exercitar conexão, tempo e corpo.
void main() {
  late HttpServer server;
  late ApiClient api;

  setUp(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final client = HttpOverrides.runWithHttpOverrides(
      () => IOClient(HttpClient()),
      _RealHttp(),
    );
    addTearDown(client.close);
    addTearDown(() => server.close(force: true));
    api = ApiClient(
      baseUrl: Uri.parse('http://127.0.0.1:${server.port}'),
      client: client,
    );
  });

  void answer(Future<void> Function(HttpRequest request) handler) =>
      server.listen((request) async {
        await handler(request);
        await request.response.close();
      });

  Future<Result<T>> get<T>(
    T Function(Object? json) decode, {
    Duration timeout = const Duration(seconds: 5),
  }) => api.send(
    ApiRequest('GET', '/users/me', timeout: timeout),
    decode,
    accessToken: 'token',
  );

  test('usa o prefixo, o token e devolve o JSON', () async {
    answer((request) async {
      expect(request.uri.path, '/api/v1/users/me');
      expect(request.headers.value('authorization'), 'Bearer token');
      request.response.add(utf8.encode('{"name":"João"}'));
    });

    final result = await get((json) => (json! as Map)['name']);

    expect((result as Ok).value, 'João');
  });

  test('um ProblemDetails vira recusa com os erros de campo', () async {
    answer((request) async {
      request.response.statusCode = 400;
      request.response.headers.contentType = ContentType(
        'application',
        'problem+json',
        charset: 'utf-8',
      );
      request.response.add(
        utf8.encode(
          jsonEncode({
            'title': 'Confira os campos.',
            'code': 'VALIDATION_FAILED',
            'errors': {
              'email': ['Informe um e-mail válido.', 'Outro'],
            },
          }),
        ),
      );
    });

    final failure = (await get((_) {}) as Failure).reason as ApiFailure;

    expect(failure.status, 400);
    expect(failure.code, 'VALIDATION_FAILED');
    expect(failure.message, 'Confira os campos.');
    expect(failure.fieldErrors, {'email': 'Informe um e-mail válido.'});
  });

  test('um erro sem o formato da API mantém a situação', () async {
    answer((request) async => request.response.statusCode = 502);

    final failure = (await get((_) {}) as Failure).reason as ApiFailure;

    expect(failure.code, 'HTTP_502');
    expect(failure.isTemporary, isTrue);
  });

  test('resposta fora do contrato é falha inesperada', () async {
    answer((request) async => request.response.write('{"name":1}'));

    final result = await get((json) => (json! as Map)['name'] as String);

    expect((result as Failure).reason, isA<UnexpectedFailure>());
  });

  test('sem servidor, é falta de conexão', () async {
    await server.close(force: true);

    expect((await get((_) {}) as Failure).reason, isA<OfflineFailure>());
  });

  test('tempo esgotado é falta de conexão', () async {
    server.listen((_) {});

    final result = await get(
      (_) {},
      timeout: const Duration(milliseconds: 100),
    );

    expect((result as Failure).reason, isA<OfflineFailure>());
  });

  test('envia o arquivo sem alterar e com os campos', () async {
    late String body;
    answer((request) async => body = await latin1.decodeStream(request));
    final file = LocalFile(
      name: 'fatura.pdf',
      length: 4,
      open: () => Stream.value(ascii.encode('%PDF')),
    );

    final result = await api.send(
      ApiRequest(
        'POST',
        '/extractions',
        upload: ApiUpload(file, fields: const {'consent': 'true'}),
      ),
      (_) {},
    );

    expect(result, isA<Ok<void>>());
    expect(body, contains('filename="fatura.pdf"'));
    expect(body, contains('\r\n\r\n%PDF\r\n'));
    expect(body, contains('name="consent"\r\n\r\ntrue'));
  });

  test('grava o download no destino', () async {
    answer((request) async => request.response.write('conteúdo'));
    final folder = await Directory.systemTemp.createTemp('protocolai');
    addTearDown(() => folder.delete(recursive: true));

    final result = await api.download(
      const ApiRequest('GET', '/complaints/1/dossier'),
      File('${folder.path}/dossie.pdf'),
    );

    expect((result as Ok<File>).value.readAsBytesSync(), isNotEmpty);
  });

  test('uma falha do cliente HTTP não vira exceção', () async {
    final client = ApiClient(
      baseUrl: Uri.parse('http://localhost'),
      client: _BrokenClient(),
    );

    final result = await client.send(const ApiRequest('GET', '/'), (_) {});

    expect((result as Failure).reason, isA<OfflineFailure>());
  });
}

// O ambiente de teste do Flutter bloqueia HTTP; aqui o servidor é local.
class _RealHttp extends HttpOverrides {}

class _BrokenClient extends http.BaseClient {
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      throw http.ClientException('sem rota');
}
