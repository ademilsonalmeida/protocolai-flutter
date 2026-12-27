import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:protocolai/domain/brasilia_time.dart';

typedef Json = Map<String, Object?>;

/// API em memória com as rotas que o aplicativo usa e as mesmas recusas.
class FakeApi {
  FakeApi({DateTime Function()? now}) : now = now ?? DateTime.now;

  static const password = 'senha-de-teste';

  final DateTime Function() now;
  final calls = <String>[];
  final bodies = <String, String>{};
  final complaints = <Json>[];
  final _refusals = <String, http.Response>{};
  final _lostResponses = <String>{};
  final _validRefreshTokens = <String>{};
  final _validAccessTokens = <String>{};
  int _tokenCount = 0;

  bool isOffline = false;
  Json reading = {};

  late final http.Client client = MockClient(_handle);

  /// Conta registrada; o identificador do dono vem do e-mail.
  String email = 'ana@example.com';

  int countOf(String call) => calls.where((item) => item == call).length;

  /// Recusa a próxima chamada a [call], no formato `POST /complaints` ou
  /// `GET /complaints?page=2&pageSize=100`.
  void refuseNext(
    String call,
    int status, {
    required String code,
    String title = 'Recusado.',
    Map<String, String> errors = const {},
  }) => _refusals[call] = _problem(status, code, title, errors);

  /// Atende a próxima chamada, mas a resposta não chega ao aparelho.
  void loseNextResponse(String call) => _lostResponses.add(call);

  void expireAccessTokens() => _validAccessTokens.clear();

  void revokeSessions() {
    _validAccessTokens.clear();
    _validRefreshTokens.clear();
  }

  Json issueSession([String? userId]) {
    final issuedAt = now().millisecondsSinceEpoch ~/ 1000;
    final number = ++_tokenCount;
    final claims = {
      'sub': userId ?? 'user-$email',
      'iat': issuedAt,
      'exp': issuedAt + 900,
      'jti': number,
    };
    final payload = base64Url.encode(utf8.encode(jsonEncode(claims)));
    final accessToken = 'cabecalho.$payload.assinatura';
    final refreshToken = 'refresh-$number';
    _validAccessTokens.add(accessToken);
    _validRefreshTokens.add(refreshToken);
    return {
      'accessToken': accessToken,
      'accessTokenExpiresAt': toApiDate(now().add(const Duration(minutes: 15))),
      'refreshToken': refreshToken,
    };
  }

  Future<http.Response> _handle(http.Request request) async {
    if (isOffline) {
      throw http.ClientException('Sem conexão');
    }

    final path = request.url.path.replaceFirst('/api/v1', '');
    final call = '${request.method} $path';
    calls.add(call);
    bodies[call] = latin1.decode(request.bodyBytes);
    final callWithQuery = '$call?${request.url.query}';
    final refusal = _refusals.remove(call) ?? _refusals.remove(callWithQuery);
    if (refusal != null) {
      return refusal;
    }

    final response = _route(request, path.split('/').skip(1).toList());
    if (_lostResponses.remove(call)) {
      throw http.ClientException('Conexão encerrada');
    }

    return response;
  }

  http.Response _route(http.Request request, List<String> path) {
    final method = request.method;
    switch ((method, path)) {
      case ('POST', ['auth', 'login']):
        final body = _json(request);
        email = body['email']! as String;
        return body['password'] == password
            ? _ok(issueSession())
            : _problem(
                401,
                'INVALID_CREDENTIALS',
                'E-mail ou senha inválidos.',
              );
      case ('POST', ['users']):
        email = _json(request)['email']! as String;
        return _ok(issueSession(), 201);
      case ('POST', ['auth', 'refresh']):
        return _validRefreshTokens.remove(_json(request)['refreshToken'])
            ? _ok(issueSession())
            : _problem(401, 'INVALID_REFRESH_TOKEN', 'Entre de novo.');
      case ('POST', ['auth', 'logout']):
        return http.Response('', 204);
    }

    final token = request.headers['Authorization']?.replaceFirst('Bearer ', '');
    if (!_validAccessTokens.contains(token)) {
      return _problem(401, 'HTTP_401', 'Unauthorized');
    }

    return switch ((method, path)) {
      ('GET', ['users', 'me']) => _ok({
        'id': 'user-$email',
        'name': 'Ana',
        'email': email,
        'createdAt': '2026-11-02T10:00:00-03:00',
      }),
      ('DELETE', ['users', 'me']) =>
        _json(request)['password'] == password
            ? http.Response('', 204)
            : _problem(
                401,
                'INVALID_CREDENTIALS',
                'E-mail ou senha inválidos.',
              ),
      ('GET', ['deadlines']) => _ok(_agenda()),
      ('POST', ['extractions']) => _ok(reading),
      ('GET', ['complaints']) => _ok(_page(request.url.queryParameters)),
      ('POST', ['complaints']) => _create(_json(request)),
      (_, ['complaints', final id, ...final rest]) => _change(
        request,
        id,
        rest,
      ),
      _ => _problem(404, 'HTTP_404', 'Not Found'),
    };
  }

  http.Response _create(Json body) {
    final existing = _find(body['id']! as String);
    if (existing != null) {
      return _ok(existing);
    }

    final complaint = complaintJson(
      id: body['id']! as String,
      companyName: body['companyName']! as String,
      subject: body['subject']! as String,
      description: body['description']! as String,
      sector: body['sector']! as String,
      category: body['category']! as String,
      registeredAt: DateTime.parse(body['registeredAt']! as String),
    );
    complaints.insert(0, complaint);
    return _ok(complaint, 201);
  }

  http.Response _change(http.Request request, String id, List<String> rest) {
    final complaint = _find(id);
    if (complaint == null) {
      return _problem(404, 'COMPLAINT_NOT_FOUND', 'Reclamação não encontrada.');
    }

    final contacts = complaint['contacts']! as List<Json>;
    final evidences = complaint['evidences']! as List<Json>;
    switch ((request.method, rest)) {
      case ('GET', []):
        break;
      case ('GET', ['dossier']) || ('GET', ['evidences', _, 'content']):
        return http.Response('conteúdo do arquivo', 200);
      case ('PUT', []):
        complaint.addAll(_json(request));
      case ('DELETE', []):
        complaints.remove(complaint);
        return http.Response('', 204);
      case ('POST', ['answer']):
        final body = _json(request);
        complaint['status'] = 'Answered';
        complaint['answeredAt'] = body['answeredAt'];
        complaint['answerSummary'] = body['summary'];
      case ('POST', ['charge-suspension']):
        complaint['chargeSuspendedAt'] = _json(request)['occurredAt'];
      case ('POST', ['history-request']):
        complaint['historyRequestedAt'] = _json(request)['occurredAt'];
      case ('POST', ['history-receipt']):
        complaint['historyReceivedAt'] = _json(request)['occurredAt'];
      case ('POST', ['resolve']):
        complaint['status'] = 'Resolved';
      case ('POST', ['reopen']):
        complaint['status'] = 'Open';
      case ('POST', ['contacts']):
        final contact = {..._json(request), 'recordingRequestedAt': null};
        contacts.removeWhere((item) => item['id'] == contact['id']);
        contacts.add(contact);
        return _ok(contact, 201);
      case ('DELETE', ['contacts', final contactId]):
        contacts.removeWhere((item) => item['id'] == contactId);
        return http.Response('', 204);
      case ('POST', ['contacts', final contactId, 'recording-request']):
        final contact = contacts.firstWhere((item) => item['id'] == contactId);
        contact['recordingRequestedAt'] = _json(request)['occurredAt'];
      case ('POST', ['evidences']):
        final evidence = evidenceJson('evidence-${evidences.length + 1}');
        evidences.add(evidence);
        return _ok(evidence, 201);
      case ('DELETE', ['evidences', final evidenceId]):
        evidences.removeWhere((item) => item['id'] == evidenceId);
        return http.Response('', 204);
      default:
        return _problem(404, 'HTTP_404', 'Not Found');
    }
    return _ok(complaint);
  }

  Json? _find(String id) =>
      complaints.where((complaint) => complaint['id'] == id).firstOrNull;

  Json _page(Map<String, String> query) {
    final page = int.parse(query['page']!);
    final size = int.parse(query['pageSize']!);
    return {
      'items': [
        for (final complaint in complaints.skip((page - 1) * size).take(size))
          {
            ...complaint,
            'nextDeadline': (complaint['deadlines']! as List<Json>).firstOrNull,
          },
      ],
      'pageNumber': page,
      'pageSize': size,
      'totalItems': complaints.length,
    };
  }

  List<Json> _agenda() => [
    for (final complaint in complaints)
      if (complaint['status'] == 'Open')
        for (final deadline in complaint['deadlines']! as List<Json>)
          {
            'complaintId': complaint['id'],
            'companyName': complaint['companyName'],
            'subject': complaint['subject'],
            'deadline': deadline,
          },
  ];

  static Json _json(http.Request request) => jsonDecode(request.body) as Json;

  static http.Response _ok(Object? body, [int status = 200]) => http.Response(
    jsonEncode(body),
    status,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );

  static http.Response _problem(
    int status,
    String code,
    String title, [
    Map<String, String> errors = const {},
  ]) => http.Response(
    jsonEncode({
      'status': status,
      'title': title,
      'code': code,
      if (errors.isNotEmpty)
        'errors': {
          for (final MapEntry(:key, :value) in errors.entries) key: [value],
        },
    }),
    status,
    headers: {'content-type': 'application/problem+json; charset=utf-8'},
  );
}

/// Reclamação como a API responde, com um prazo de resposta de sete dias.
Json complaintJson({
  String id = 'complaint-1',
  String companyName = 'Operadora Azul',
  String subject = 'Cobrança em dobro',
  String description = 'A fatura veio com duas mensalidades.',
  String sector = 'FederallyRegulated',
  String category = 'UndueCharge',
  String status = 'Open',
  DateTime? registeredAt,
  bool isCoveredByDecree = true,
}) {
  final registered = registeredAt ?? DateTime.now();
  final due = registered.add(const Duration(days: 7));
  final isOverdue = due.isBefore(DateTime.now());
  return {
    'id': id,
    'companyName': companyName,
    'sector': sector,
    'category': category,
    'subject': subject,
    'description': description,
    'status': status,
    'registeredAt': toApiDate(registered),
    'answeredAt': null,
    'answerSummary': null,
    'chargeSuspendedAt': null,
    'historyRequestedAt': null,
    'historyReceivedAt': null,
    'resolvedAt': null,
    'updatedAt': toApiDate(registered),
    'isCoveredByDecree': isCoveredByDecree,
    'deadlines': <Json>[
      if (isCoveredByDecree)
        {
          'kind': 'ProviderResponse',
          'legalBasis': 'Decreto 13.135/2026, art. 21',
          'startsAt': toApiDate(registered),
          'dueAt': toApiDate(due),
          'status': isOverdue ? 'Overdue' : 'OnTrack',
          'contactId': null,
        },
    ],
    'contacts': <Json>[],
    'evidences': <Json>[],
  };
}

Json contactJson(String id, {String? protocolNumber = '2026 0847 1530'}) => {
  'id': id,
  'channel': 'Phone',
  'occurredAt': '2026-11-09T14:20:00-03:00',
  'protocolNumber': protocolNumber,
  'attendantName': 'Carla',
  'notes': 'Prometeu estornar em cinco dias.',
  'recordingRequestedAt': null,
};

Json evidenceJson(String id, {String fileName = 'fatura.pdf'}) => {
  'id': id,
  'fileName': fileName,
  'contentType': 'application/pdf',
  'sizeInBytes': 1572864,
  'sha256': 'a' * 64,
  'description': 'Fatura de outubro',
  'uploadedAt': '2026-11-10T09:00:00-03:00',
};
