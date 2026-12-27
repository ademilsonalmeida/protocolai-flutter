import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:protocolai/data/repositories/auth_repository.dart';
import 'package:protocolai/data/repositories/complaint_repository.dart';
import 'package:protocolai/data/repositories/deadline_repository.dart';
import 'package:protocolai/data/repositories/evidence_repository.dart';
import 'package:protocolai/data/repositories/outbox_repository.dart';
import 'package:protocolai/data/services/api_client.dart';
import 'package:protocolai/data/services/app_database.dart';
import 'package:protocolai/data/services/authorized_api.dart';
import 'package:protocolai/data/services/complaint_loader.dart';
import 'package:protocolai/data/services/complaint_store.dart';
import 'package:protocolai/data/services/download_folder.dart';
import 'package:protocolai/data/services/local_data.dart';
import 'package:protocolai/domain/brasilia_time.dart';
import 'package:protocolai/domain/models/complaint.dart';
import 'package:protocolai/domain/models/drafts.dart';
import 'package:protocolai/domain/models/local_records.dart';
import 'package:protocolai/utils/app_failure.dart';
import 'package:protocolai/utils/result.dart';

import '../../testing/fake_api.dart';
import '../../testing/fake_device.dart';

void main() {
  late DateTime now;
  late FakeApi api;
  late AppDatabase database;
  late Directory folder;
  late MemorySessionStore sessions;
  late MemoryReminderScheduler scheduler;
  late AuthRepositoryRemote auth;
  late OutboxRepository outbox;
  late ComplaintRepository complaints;
  late DeadlineRepository deadlines;
  late EvidenceRepository evidences;

  DateTime clock() => now;

  AuthRepositoryRemote createAuth() => AuthRepositoryRemote(
    client: ApiClient(
      baseUrl: Uri.parse('http://localhost'),
      client: api.client,
    ),
    store: sessions,
    localData: LocalData(
      database: database,
      downloads: DownloadFolder(() async => folder),
      reminders: scheduler,
    ),
    now: clock,
  );

  setUp(() async {
    now = DateTime.now().toUtc();
    api = FakeApi(now: clock);
    database = createMemoryDatabase();
    folder = await Directory.systemTemp.createTemp('protocolai');
    sessions = MemorySessionStore();
    scheduler = MemoryReminderScheduler();
    auth = createAuth();
    final client = ApiClient(
      baseUrl: Uri.parse('http://localhost'),
      client: api.client,
    );
    final authorized = AuthorizedApi(client, auth);
    final store = ComplaintStore(database, now: clock);
    final loader = ComplaintLoader(authorized, store);
    outbox = OutboxRepositoryRemote(
      api: authorized,
      store: store,
      loader: loader,
    );
    complaints = ComplaintRepositoryRemote(
      api: authorized,
      store: store,
      loader: loader,
      now: clock,
    );
    deadlines = DeadlineRepositoryRemote(
      api: authorized,
      database: database,
      scheduler: scheduler,
      now: clock,
    );
    evidences = EvidenceRepositoryRemote(
      api: authorized,
      loader: loader,
      downloads: DownloadFolder(() async => folder),
    );
  });

  tearDown(() async {
    await database.close();
    await folder.delete(recursive: true);
  });

  Future<void> login([String email = 'ana@example.com']) async =>
      expect(await auth.login(email: email, password: FakeApi.password), isOk);

  Future<ComplaintList> list() => complaints.watchList(null).first;

  Future<ComplaintDetails> details(String id) =>
      complaints.watchDetails(id).first;

  ComplaintDraft draft([String companyName = 'Operadora Azul']) =>
      ComplaintDraft(
        companyName: companyName,
        sector: CompanySector.federallyRegulated,
        category: ComplaintCategory.undueCharge,
        subject: 'Cobrança em dobro',
        description: 'A fatura veio com duas mensalidades.',
        registeredAt: brasiliaDateTime(2026, 11, 9, 10),
      );

  final contact = ContactDraft(
    channel: ContactChannel.phone,
    occurredAt: brasiliaDateTime(2026, 11, 9, 14, 20),
    protocolNumber: '2026 0847 1530',
  );

  group('sessão', () {
    test('três chamadas com token vencido geram uma renovação', () async {
      await login();
      now = now.add(const Duration(minutes: 20));

      final results = await Future.wait([
        auth.loadProfile(),
        auth.loadProfile(),
        auth.loadProfile(),
      ]);

      expect(results, everyElement(isOk));
      expect(api.countOf('POST /auth/refresh'), 1);
      expect(sessions.session!.refreshToken, 'refresh-2');
    });

    test('um token recusado é renovado e a chamada repetida', () async {
      await login();
      api.expireAccessTokens();

      expect(await auth.loadProfile(), isOk);
      expect(api.countOf('GET /users/me'), 2);
    });

    test('relógio adiantado não renova a cada chamada', () async {
      now = now.add(const Duration(days: 400));
      await login();

      await auth.loadProfile();
      await auth.loadProfile();

      expect(api.countOf('POST /auth/refresh'), 0);
    });

    test('falta de conexão ao renovar mantém a sessão', () async {
      await login();
      now = now.add(const Duration(minutes: 20));
      api.isOffline = true;

      expect(await auth.loadProfile(), failsWith<OfflineFailure>());
      expect(auth.isSignedIn, isTrue);
      expect(sessions.session, isNotNull);
    });

    test('sessão recusada termina e mantém os dados locais', () async {
      await login();
      await outbox.addComplaint(draft());
      api.revokeSessions();

      expect(await auth.loadProfile(), failsWith<SessionExpiredFailure>());
      expect(auth.isSignedIn, isFalse);
      expect(auth.hasExpired, isTrue);
      expect(sessions.session, isNull);
      expect((await list()).pending, hasLength(1));
    });

    test('a mesma pessoa reencontra os dados; outra, não', () async {
      await login();
      await outbox.addComplaint(draft());
      api.revokeSessions();
      await auth.loadProfile();

      await login();
      expect((await list()).pending, hasLength(1));

      await login('bia@example.com');
      expect((await list()).isEmpty, isTrue);
    });

    test('sair apaga tokens, dados, downloads e lembretes', () async {
      await login();
      final id = await outbox.addComplaint(draft());
      await outbox.send();
      await evidences.downloadDossier(id);
      await deadlines.refresh();
      await deadlines.enableReminders();
      expect(folder.listSync(), isNotEmpty);

      await auth.logout();

      expect(auth.isSignedIn, isFalse);
      expect(auth.hasExpired, isFalse);
      expect(sessions.session, isNull);
      expect((await list()).isEmpty, isTrue);
      expect(await deadlines.watchAgenda().first, isEmpty);
      expect(folder.listSync(), isEmpty);
      expect(scheduler.scheduled, isEmpty);
      expect(api.countOf('POST /auth/logout'), 1);
    });

    test('sair sem conexão funciona do mesmo jeito', () async {
      await login();
      api.isOffline = true;

      expect(await auth.logout(), isOk);
      expect(auth.isSignedIn, isFalse);
    });

    test('uma resposta que chega depois da saída é descartada', () async {
      api.complaints.add(complaintJson());
      await login();

      final refresh = complaints.refreshList();
      await auth.logout();

      expect(await refresh, failsWith<SessionExpiredFailure>());
      expect((await list()).isEmpty, isTrue);
    });

    test('senha errada na exclusão aponta o campo e mantém a conta', () async {
      await login();

      final result = await auth.deleteAccount('errada');

      final failure = (result as Failure).reason as ApiFailure;
      expect(failure.fieldErrors, {'password': 'Senha incorreta.'});
      expect(auth.isSignedIn, isTrue);
      expect(api.countOf('POST /auth/refresh'), 0);
    });

    test('token de uma instalação anterior é apagado', () async {
      await login();
      await database.clear();

      final reopened = createAuth();
      await reopened.restore();

      expect(reopened.isSignedIn, isFalse);
      expect(sessions.session, isNull);
    });

    test('reabrir recupera a sessão', () async {
      await login();

      final reopened = createAuth();
      await reopened.restore();

      expect(reopened.isSignedIn, isTrue);
    });
  });

  group('fila de envio', () {
    setUp(login);

    test('registro sem conexão é enviado uma única vez', () async {
      api.isOffline = true;
      final id = await outbox.addComplaint(draft());
      expect(await outbox.send(), failsWith<OfflineFailure>());
      expect((await list()).pending.single.id, id);

      api.isOffline = false;
      await Future.wait([outbox.send(), outbox.send()]);
      await outbox.send();

      expect(api.countOf('POST /complaints'), 1);
      final sent = await list();
      expect(sent.pending, isEmpty);
      expect(sent.sent.single.id, id);
    });

    test('resposta perdida não duplica', () async {
      final id = await outbox.addComplaint(draft());
      api.loseNextResponse('POST /complaints');

      expect(await outbox.send(), failsWith<OfflineFailure>());
      expect(await outbox.send(), isOk);

      expect(api.complaints.single['id'], id);
      expect((await list()).sent, hasLength(1));
    });

    test('contato segue depois da reclamação ainda não enviada', () async {
      api.isOffline = true;
      final id = await outbox.addComplaint(draft());
      await outbox.addContact(id, contact);
      await outbox.send();
      api
        ..isOffline = false
        ..calls.clear();

      expect(await outbox.send(), isOk);

      expect(api.calls, [
        'POST /complaints',
        'POST /complaints/$id/contacts',
        'GET /complaints/$id',
      ]);
      final sent = (await details(id)).sent!;
      expect(sent.contacts.single.protocolNumber, '2026 0847 1530');
    });

    test('uma recusa não bloqueia as outras reclamações', () async {
      final refused = await outbox.addComplaint(draft('Recusada'));
      await outbox.addContact(refused, contact);
      final accepted = await outbox.addComplaint(draft('Aceita'));
      api.refuseNext(
        'POST /complaints',
        400,
        code: 'DATE_IN_FUTURE',
        errors: {'registeredAt': 'A data não pode estar no futuro.'},
      );

      expect(await outbox.send(), isOk);

      final result = await list();
      expect(result.sent.single.id, accepted);
      final rejected = result.pending.single;
      expect(rejected.rejection!.details, 'A data não pode estar no futuro.');
      expect(api.countOf('POST /complaints/$refused/contacts'), 0);

      await outbox.correctComplaint(rejected, draft('Corrigida'));
      expect(await outbox.send(), isOk);

      final corrected = (await details(refused)).sent!;
      expect(corrected.companyName, 'Corrigida');
      expect(corrected.contacts, hasLength(1));
    });

    test(
      'identificador repetido ganha outro, e os contatos vão junto',
      () async {
        final id = await outbox.addComplaint(draft());
        await outbox.addContact(id, contact);
        api.refuseNext('POST /complaints', 409, code: 'ID_ALREADY_IN_USE');
        await outbox.send();

        final rejected = (await list()).pending.single;
        final newId = await outbox.correctComplaint(rejected, draft());
        await outbox.send();

        expect(newId, isNot(id));
        expect((await details(newId)).sent!.contacts, hasLength(1));
        expect((await details(id)).isKnown, isFalse);
      },
    );

    test('erro temporário da API mantém a fila', () async {
      await outbox.addComplaint(draft());
      api.refuseNext('POST /complaints', 503, code: 'HTTP_503');

      expect(await outbox.send(), failsWith<ApiFailure>());
      expect((await list()).pending.single.rejection, isNull);
      expect(await outbox.send(), isOk);
    });

    test('descartar a reclamação leva os contatos dela', () async {
      api.isOffline = true;
      final id = await outbox.addComplaint(draft());
      await outbox.addContact(id, contact);

      await outbox.discard(id);

      expect(await outbox.watchSize().first, 0);
    });
  });

  group('cópia local', () {
    setUp(login);

    test('lê todas as páginas', () async {
      api.complaints.addAll([
        for (var i = 0; i < 230; i++) complaintJson(id: 'complaint-$i'),
      ]);

      expect(await complaints.refreshList(), isOk);

      expect((await list()).sent, hasLength(230));
      expect(api.countOf('GET /complaints'), 3);
    });

    test('falha na segunda página não altera a cópia', () async {
      api.complaints.add(complaintJson(id: 'antiga'));
      await complaints.refreshList();
      api.complaints
        ..clear()
        ..addAll([
          for (var i = 0; i < 150; i++) complaintJson(id: 'complaint-$i'),
        ]);

      api.refuseNext(
        'GET /complaints?page=2&pageSize=100',
        500,
        code: 'HTTP_500',
      );

      expect(await complaints.refreshList(), failsWith<ApiFailure>());
      expect((await list()).sent.single.id, 'antiga');
    });

    test('atualizar a lista mantém o detalhe já consultado', () async {
      api.complaints.add(complaintJson());
      await complaints.refreshList();
      await complaints.refresh('complaint-1');
      now = now.add(const Duration(seconds: 1));

      await complaints.refreshList();

      expect((await details('complaint-1')).sent, isNotNull);
    });

    test('reclamação excluída em outro aparelho some daqui', () async {
      api.complaints.add(complaintJson());
      await complaints.refresh('complaint-1');
      api.complaints.clear();

      expect(await complaints.refresh('complaint-1'), failsWith<ApiFailure>());
      expect((await details('complaint-1')).isKnown, isFalse);
    });

    test('atualizar uma reclamação pendente não a apaga', () async {
      api.isOffline = true;
      final id = await outbox.addComplaint(draft());
      api.isOffline = false;

      expect(await complaints.refresh(id), isOk);
      expect((await details(id)).pending, isNotNull);
    });
  });

  group('lembretes', () {
    setUp(login);

    test('permissão recusada mantém desligado', () async {
      scheduler.isPermissionGranted = false;

      expect(await deadlines.enableReminders(), isFalse);
      expect(await deadlines.watchRemindersEnabled().first, isFalse);
    });

    test('acompanham a agenda e param ao desligar', () async {
      api.complaints.add(complaintJson());
      await deadlines.refresh();
      expect(scheduler.scheduled, isEmpty);

      await deadlines.enableReminders();
      expect(scheduler.scheduled, hasLength(2));

      api.complaints.single['status'] = 'Resolved';
      await deadlines.refresh();
      expect(scheduler.scheduled, isEmpty);

      api.complaints.single['status'] = 'Open';
      await deadlines.refresh();
      await deadlines.disableReminders();
      expect(scheduler.scheduled, isEmpty);
    });
  });

  test('o nome do download não escapa da pasta temporária', () async {
    await login();
    api.complaints.add(complaintJson());
    final evidence = Evidence.fromJson(
      evidenceJson('evidence-1', fileName: '../../x.pdf'),
    );

    final result = await evidences.download('complaint-1', evidence);

    final file = (result as Ok<File>).value;
    expect(file.path, endsWith('/x.pdf'));
    expect(
      file.resolveSymbolicLinksSync(),
      startsWith(folder.resolveSymbolicLinksSync()),
    );
  });
}

final Matcher isOk = isA<Ok<Object?>>();

Matcher failsWith<T extends AppFailure>() =>
    isA<Failure<Object?>>().having((f) => f.reason, 'motivo', isA<T>());
