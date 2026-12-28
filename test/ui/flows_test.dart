import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:protocolai/routing/routes.dart';

import '../../testing/fake_api.dart';
import '../../testing/fake_device.dart';
import '../../testing/test_app.dart';

void main() {
  const id = 'complaint-1';

  group('conta', () {
    testWidgets('cadastro valida os campos e abre a agenda', (tester) async {
      final app = TestApp(tester);
      await app.open(Routes.landing, isSignedIn: false);
      await app.tap('Criar conta');
      final submit = find.widgetWithText(FilledButton, 'Criar conta');

      await app.tapOn(submit);
      expect(find.text('Informe seu nome.'), findsOneWidget);
      expect(find.text('Informe um e-mail válido.'), findsOneWidget);
      expect(find.text('Use pelo menos 10 caracteres.'), findsOneWidget);

      await app.fill('Nome', 'Ana');
      await app.fill('E-mail', 'ana@example.com');
      await app.fill('Senha', FakeApi.password);
      await app.tapOn(submit);

      expect(app.location, Routes.deadlines);
    });

    testWidgets('o erro acompanha a correção e só some quando resolvido', (
      tester,
    ) async {
      final app = TestApp(tester);
      await app.open(Routes.registration, isSignedIn: false);
      final tooShort = find.text('Use pelo menos 10 caracteres.');

      await app.fill('Senha', 'curta');
      expect(tooShort, findsNothing);

      await app.tapOn(find.widgetWithText(FilledButton, 'Criar conta'));
      await app.fill('Senha', '123456789');
      expect(tooShort, findsOneWidget);

      await app.fill('Senha', '1234567890');
      expect(tooShort, findsNothing);
      expect(find.text('Informe seu nome.'), findsOneWidget);
    });

    testWidgets('senha recusada é apagada e o e-mail permanece', (
      tester,
    ) async {
      final app = TestApp(tester);
      await app.open(Routes.login, isSignedIn: false);
      await app.fill('E-mail', 'ana@example.com');
      await app.fill('Senha', 'errada');
      await tester.tap(find.widgetWithText(FilledButton, 'Entrar'));
      await tester.pumpAndSettle();

      expect(find.text('E-mail ou senha inválidos.'), findsOneWidget);
      expect(find.text('ana@example.com'), findsOneWidget);
      expect(find.text('errada'), findsNothing);
    });

    testWidgets('sessão encerrada leva à entrada com aviso', (tester) async {
      final app = TestApp(tester);
      app.api.revokeSessions();
      await app.open(Routes.deadlines);
      app.api.revokeSessions();
      await app.tap('Conta');

      expect(app.location, Routes.login);
      expect(find.text('Sua sessão terminou. Entre de novo.'), findsOneWidget);
    });

    testWidgets('sair com pendências avisa o que será perdido', (tester) async {
      final app = TestApp(tester);
      await app.open(Routes.newComplaint);
      app.api.isOffline = true;
      await _fillComplaint(app);
      app.router.go(Routes.account);
      await tester.pumpAndSettle();

      await app.tap('Sair');
      expect(
        find.text('1 registro ainda não foi enviado e será perdido.'),
        findsOneWidget,
      );
      await app.tap('Cancelar');
      expect(app.location, Routes.account);

      await app.tap('Sair');
      await app.tap('Sair e perder');
      expect(app.location, Routes.landing);
      expect(app.sessions.session, isNull);
    });

    testWidgets('exclusão com senha errada aponta o campo', (tester) async {
      final app = TestApp(tester);
      await app.open(Routes.account);
      await app.tap('Excluir conta');
      await app.fill('Senha atual', 'errada');
      await app.tap('Excluir conta e dados');
      expect(find.text('Senha incorreta.'), findsOneWidget);

      await app.fill('Senha atual', FakeApi.password);
      await app.tap('Excluir conta e dados');
      expect(app.location, Routes.landing);
      expect(find.text('Conta e dados excluídos.'), findsOneWidget);
    });
  });

  group('reclamação', () {
    testWidgets('registrada sem conexão aparece e depois ganha prazo', (
      tester,
    ) async {
      final app = TestApp(tester);
      await app.open(Routes.complaints);
      app.api.isOffline = true;
      await app.tap('Registrar reclamação');
      await _fillComplaint(app);

      expect(find.text('Aguardando envio'), findsOneWidget);
      expect(find.text('Os prazos aparecem depois do envio.'), findsOneWidget);

      app.api.isOffline = false;
      await _pullToRefresh(tester);

      expect(find.text('Aguardando envio'), findsNothing);
      expect(find.text('Resposta da empresa'), findsOneWidget);
      expect(app.api.countOf('POST /complaints'), 1);
      await app.tapOn(find.byType(BackButton));
      expect(app.location, Routes.complaints);
      expect(find.text('Sem resposta da empresa'), findsOneWidget);
    });

    testWidgets('o teclado não volta depois de escolher a data', (
      tester,
    ) async {
      final app = TestApp(tester);
      await app.open(Routes.newComplaint);
      await app.fill('Resumo', 'Cobrança em dobro');
      expect(tester.testTextInput.isVisible, isTrue);

      await app.pickNow('Quando você reclamou na empresa');

      expect(tester.testTextInput.isVisible, isFalse);
    });

    testWidgets('a fila insiste sozinha com o aplicativo aberto', (
      tester,
    ) async {
      final app = TestApp(tester);
      await app.open(Routes.newComplaint);
      app.api.isOffline = true;
      await _fillComplaint(app);
      expect(find.text('Aguardando envio'), findsOneWidget);

      app.api.isOffline = false;
      await tester.pump(const Duration(minutes: 1));
      await tester.pumpAndSettle();

      expect(find.text('Aguardando envio'), findsNothing);
      expect(app.api.countOf('POST /complaints'), 1);
    });

    testWidgets('recusada mostra o motivo e pode ser corrigida', (
      tester,
    ) async {
      final app = TestApp(tester);
      await app.open(Routes.newComplaint);
      app.api.refuseNext(
        'POST /complaints',
        400,
        code: 'VALIDATION_FAILED',
        errors: {'companyName': 'Empresa inválida.'},
      );
      await _fillComplaint(app);

      expect(find.text('Não foi enviada'), findsOneWidget);
      expect(find.text('Empresa inválida.'), findsOneWidget);

      await app.tap('Corrigir');
      await app.fill('Empresa', 'Operadora Certa');
      await app.tap('Salvar alterações');

      expect(find.text('Não foi enviada'), findsNothing);
      expect(find.text('Operadora Certa'), findsOneWidget);
    });

    testWidgets('já consultada abre sem conexão com aviso', (tester) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      await app.open(Routes.complaint(id));
      app.api.isOffline = true;
      await _pullToRefresh(tester);

      expect(
        find.text('Sem conexão. Mostrando os dados salvos neste aparelho.'),
        findsOneWidget,
      );
      expect(find.text('Cobrança em dobro'), findsOneWidget);
    });

    testWidgets('sem cobertura do decreto explica a falta de prazo', (
      tester,
    ) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson(isCoveredByDecree: false));
      await app.open(Routes.complaint(id));

      expect(find.textContaining('O decreto do SAC não cobre'), findsOneWidget);
    });

    testWidgets('filtro mostra só a situação escolhida', (tester) async {
      final app = TestApp(tester);
      app.api.complaints.addAll([
        complaintJson(companyName: 'Aberta'),
        complaintJson(id: 'r', companyName: 'Fechada', status: 'Resolved'),
      ]);
      await app.open(Routes.complaints);
      await app.tap('Resolvidas');

      expect(find.text('Aberta'), findsNothing);
      expect(find.text('Fechada'), findsOneWidget);
    });
  });

  group('fatos', () {
    testWidgets('as opções seguem a categoria e o pedido de histórico', (
      tester,
    ) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson(category: 'General'));
      await app.open(Routes.complaint(id));
      expect(find.text('A cobrança foi suspensa'), findsNothing);
      expect(find.text('Recebi o histórico'), findsNothing);

      await app.tap('Pedi o histórico do atendimento');
      await app.tap('Registrar');
      expect(find.text('Pedido registrado.'), findsOneWidget);
      expect(find.text('Recebi o histórico'), findsOneWidget);
    });

    testWidgets('data fora de ordem aponta o campo e preserva o texto', (
      tester,
    ) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      await app.open(Routes.complaint(id));
      const message = 'A data vem antes da reclamação.';
      app.api.refuseNext(
        'POST /complaints/$id/answer',
        422,
        code: 'DATE_OUT_OF_ORDER',
        title: message,
        errors: {'answeredAt': message},
      );

      await app.tap('A empresa respondeu');
      await app.fill('O que a empresa respondeu', 'Vai estornar.');
      await app.tap('Registrar resposta');
      expect(find.text(message), findsOneWidget);
      expect(find.text('Vai estornar.'), findsOneWidget);

      await app.tap('Registrar resposta');
      expect(find.text('Resposta registrada.'), findsOneWidget);
      expect(find.text('Respondida pela empresa'), findsOneWidget);
    });

    testWidgets('resolver oculta as ações e reabrir devolve', (tester) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      await app.open(Routes.complaint(id));

      await app.tap('O problema foi resolvido');
      await app.tap('Marcar como resolvida');
      expect(find.text('A empresa respondeu'), findsNothing);
      expect(find.text('Editar'), findsNothing);
      expect(find.text('Registrar contato'), findsNothing);

      await app.tap('Reabrir');
      expect(find.text('A empresa respondeu'), findsOneWidget);
    });

    testWidgets('excluir volta à lista sem a reclamação', (tester) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      await app.open(Routes.complaint(id));

      await app.tap('Excluir reclamação');
      await app.tap('Excluir');

      expect(app.location, Routes.complaints);
      expect(find.text('Operadora Azul'), findsNothing);
      expect(find.text('Reclamação excluída.'), findsOneWidget);
    });

    testWidgets('sem conexão, o formulário mantém o que foi digitado', (
      tester,
    ) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      await app.open(Routes.complaint(id));
      app.api.isOffline = true;

      await app.tap('A empresa respondeu');
      await app.fill('O que a empresa respondeu', 'Vai estornar.');
      await app.tap('Registrar resposta');

      expect(
        find.text(
          'Sem conexão com o Protocolaí. Verifique a internet e tente de novo.',
        ),
        findsOneWidget,
      );
      expect(find.text('Vai estornar.'), findsOneWidget);
    });
  });

  group('contatos', () {
    testWidgets('registro, cópia do protocolo e remoção', (tester) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      await app.open(Routes.complaint(id));
      final copied = _captureClipboard(tester);

      await app.tap('Registrar contato');
      await app.choose('Canal', 'Telefone');
      await app.fill('Número do protocolo (opcional)', '2026 0847');
      await tester.tap(find.widgetWithText(FilledButton, 'Registrar contato'));
      await tester.pumpAndSettle();
      expect(find.text('2026 0847'), findsOneWidget);

      await app.tap('Copiar protocolo');
      expect(copied.single, '2026 0847');

      await app.tap('Remover contato');
      await app.tap('Remover');
      expect(find.text('2026 0847'), findsNothing);
    });

    testWidgets('sem consentimento nenhuma imagem é lida', (tester) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      await app.open(Routes.newContact(id));

      await app.tap('Escolher imagem');

      expect(app.api.countOf('POST /extractions'), 0);
    });

    testWidgets('print preenche o que encontrou e pede conferência', (
      tester,
    ) async {
      final app = TestApp(tester);
      app.api
        ..complaints.add(complaintJson())
        ..reading = {
          'companyName': 'Operadora Azul',
          'protocolNumber': '998877',
          'occurredAt': '2026-11-09T14:20:00-03:00',
          'channel': 'Chat',
          'summary': null,
        };
      await app.open(Routes.newContact(id));
      await app.fill('Anotações (opcional)', 'Digitado antes');

      await app.tapOn(find.byType(Checkbox));
      await app.tap('Escolher imagem');

      expect(find.text('998877'), findsOneWidget);
      expect(find.text('Chat'), findsOneWidget);
      expect(find.text('9 de novembro de 2026 às 14:20'), findsOneWidget);
      expect(find.text('Digitado antes'), findsOneWidget);
      expect(
        find.textContaining('Confira os dados lidos do print'),
        findsOneWidget,
      );
      expect(app.api.bodies['POST /extractions'], contains('name="consent"'));
    });

    testWidgets('leitura indisponível mantém o que foi digitado', (
      tester,
    ) async {
      final app = TestApp(tester);
      app.api
        ..complaints.add(complaintJson())
        ..refuseNext(
          'POST /extractions',
          503,
          code: 'EXTRACTION_UNAVAILABLE',
          title: 'A leitura de prints está indisponível.',
        );
      await app.open(Routes.newContact(id));
      await app.fill('Número do protocolo (opcional)', '2026 0847');
      await app.tapOn(find.byType(Checkbox));
      await app.tap('Escolher imagem');

      expect(
        find.text('A leitura de prints está indisponível.'),
        findsOneWidget,
      );
      expect(find.text('2026 0847'), findsOneWidget);
    });

    testWidgets('imagem acima de 5 MB não sai do aparelho', (tester) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      app.picker.file = fileOfSize(5 * 1024 * 1024 + 1);
      await app.open(Routes.newContact(id));
      await app.tapOn(find.byType(Checkbox));
      await app.tap('Escolher imagem');

      expect(find.textContaining('A imagem passa de 5 MB'), findsOneWidget);
      expect(app.api.countOf('POST /extractions'), 0);
    });
  });

  group('provas', () {
    testWidgets('anexar, ver e remover', (tester) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      await app.open(Routes.complaint(id));

      await app.tap('Anexar prova');
      await app.tapOn(find.widgetWithText(FilledButton, 'Anexar prova'));
      expect(find.text('Escolha um arquivo.'), findsOneWidget);

      await app.tap('Escolher arquivo');
      expect(find.text('fatura.pdf, 2 KB'), findsOneWidget);
      await app.tapOn(find.widgetWithText(FilledButton, 'Anexar prova'));
      expect(find.text('Prova anexada.'), findsOneWidget);
      expect(find.text('fatura.pdf'), findsOneWidget);

      await app.tap('Remover prova');
      await app.tap('Remover');
      expect(find.text('fatura.pdf'), findsNothing);
    });

    testWidgets('arquivo acima de 10 MB não sai do aparelho', (tester) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      app.picker.file = fileOfSize(10 * 1024 * 1024 + 1);
      await app.open(Routes.newEvidence(id));

      await app.tap('Escolher arquivo');

      expect(find.textContaining('O arquivo passa de 10 MB'), findsOneWidget);
      expect(app.api.countOf('POST /complaints/$id/evidences'), 0);
    });

    testWidgets('tipo recusado aponta o arquivo e mantém a descrição', (
      tester,
    ) async {
      final app = TestApp(tester);
      app.api
        ..complaints.add(complaintJson())
        ..refuseNext(
          'POST /complaints/$id/evidences',
          415,
          code: 'UNSUPPORTED_FILE_TYPE',
          errors: {'file': 'Tipo de arquivo não aceito.'},
        );
      await app.open(Routes.newEvidence(id));
      await app.tap('Escolher arquivo');
      await app.fill('Descrição (opcional)', 'Fatura de outubro');
      await app.tapOn(find.widgetWithText(FilledButton, 'Anexar prova'));

      expect(find.text('Tipo de arquivo não aceito.'), findsOneWidget);
      expect(find.text('Fatura de outubro'), findsOneWidget);
    });
  });

  group('agenda', () {
    testWidgets('separa vencidos, filtra o período e volta da reclamação', (
      tester,
    ) async {
      // Alto o bastante para a lista montar os dois grupos de uma vez.
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(400, 1600);
      addTearDown(tester.view.reset);
      final app = TestApp(tester);
      final now = DateTime.now();
      app.api.complaints.addAll([
        complaintJson(registeredAt: now.subtract(const Duration(days: 20))),
        complaintJson(
          id: 'complaint-2',
          companyName: 'Banco Verde',
          registeredAt: now.add(const Duration(days: 5)),
        ),
      ]);
      await app.open(Routes.deadlines);
      expect(find.text('Vencidos (1)'), findsOneWidget);
      expect(find.text('A vencer (1)'), findsOneWidget);

      await app.tap('7 dias');
      expect(find.text('A vencer (1)'), findsNothing);

      await app.tap('Operadora Azul: Cobrança em dobro');
      expect(app.location, Routes.complaint(id));
      await app.tapOn(find.byType(BackButton));
      expect(app.location, Routes.deadlines);
    });

    testWidgets('lembretes: ativar, abrir pelo toque e desligar', (
      tester,
    ) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      await app.open(Routes.deadlines);

      await app.tap('Ativar lembretes');
      expect(app.reminders.scheduled, hasLength(2));
      expect(find.text('Ativar lembretes'), findsNothing);

      await app.tap('Conta');
      await app.tapOn(find.byType(Switch));
      expect(app.reminders.scheduled, isEmpty);
    });

    testWidgets('permissão recusada explica onde liberar', (tester) async {
      final app = TestApp(tester);
      app.api.complaints.add(complaintJson());
      app.reminders.isPermissionGranted = false;
      await app.open(Routes.deadlines);

      await app.tap('Ativar lembretes');

      expect(find.textContaining('nos ajustes do aparelho'), findsOneWidget);
      expect(find.text('Ativar lembretes'), findsOneWidget);
    });
  });
}

Future<void> _fillComplaint(TestApp app) async {
  await app.fill('Empresa', 'Operadora Azul');
  await app.choose(
    'Setor',
    'Telefonia, internet, energia, plano de saúde ou aviação',
  );
  await app.choose('Tipo de reclamação', 'Cobrança indevida');
  await app.fill('Resumo', 'Cobrança em dobro');
  await app.fill('O que aconteceu', 'A fatura veio com duas mensalidades.');
  await app.pickNow('Quando você reclamou na empresa');
  await app.tapOn(find.widgetWithText(FilledButton, 'Registrar reclamação'));
}

Future<void> _pullToRefresh(WidgetTester tester) async {
  final scrollable = find.byType(SingleChildScrollView).first;
  await tester.fling(scrollable, const Offset(0, 3000), 5000);
  await tester.pumpAndSettle();
  await tester.fling(scrollable, const Offset(0, 500), 1500);
  await tester.pumpAndSettle();
}

List<String> _captureClipboard(WidgetTester tester) {
  final copied = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'Clipboard.setData') {
        final data = call.arguments as Map<Object?, Object?>;
        copied.add(data['text']! as String);
      }
      return null;
    },
  );
  return copied;
}
