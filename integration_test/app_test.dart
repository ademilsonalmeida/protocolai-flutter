import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:protocolai/config/api_url.dart';
import 'package:protocolai/config/dependencies.dart';
import 'package:protocolai/data/services/app_database.dart';
import 'package:protocolai/data/services/download_folder.dart';
import 'package:protocolai/data/services/reminder_scheduler.dart';
import 'package:protocolai/data/services/session_store.dart';
import 'package:protocolai/domain/brasilia_time.dart';
import 'package:protocolai/domain/local_file.dart';
import 'package:protocolai/routing/router.dart';
import 'package:protocolai/ui/app.dart';
import 'package:provider/provider.dart';

import '../testing/app_driver.dart';
import '../testing/fake_device.dart';

/// Percorre o aplicativo em um aparelho, contra a API de verdade.
///
/// São simuladas só a queda da conexão, a escolha do arquivo, a folha de
/// compartilhamento e o teclado, que pertencem ao sistema.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  // Um toque que não chega ao alvo falha na hora, e não na espera seguinte.
  WidgetController.hitTestWarningShouldBeFatal = true;

  testWidgets('do cadastro à exclusão da conta', (tester) async {
    // O teclado do sistema abre e fecha por fora do Flutter e desloca a tela no
    // meio de um toque.
    tester.testTextInput.register();
    final app = AppDriver(tester);
    final connection = SwitchableClient(http.Client());
    final share = RecordingShareService();
    await _openApp(tester, connection, share);
    final email = 'e2e-${DateTime.now().millisecondsSinceEpoch}@example.com';
    const password = 'senha-de-teste-e2e';

    await app.tap('Criar conta');
    await app.fill('Nome', 'Pessoa de Teste');
    await app.fill('E-mail', email);
    await app.fill('Senha', password);
    await app.tapOn(find.widgetWithText(FilledButton, 'Criar conta'));
    await app.waitFor(find.textContaining('Nenhum prazo vencido'));

    // Durante a ligação, sem internet.
    connection.isOffline = true;
    await app.tap('Registrar reclamação');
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
    await app.waitFor(find.text('Os prazos aparecem depois do envio.'));

    await app.tap('Registrar contato');
    await app.choose('Canal', 'Telefone');
    await app.fill('Número do protocolo (opcional)', '2026 0847 1530');
    await app.tapOn(find.widgetWithText(FilledButton, 'Registrar contato'));
    await app.waitFor(find.text('Aguardando envio'), count: 2);
    expect(find.text('2026 0847 1530'), findsOneWidget);

    // Com a conexão de volta, a fila segue e os prazos aparecem.
    connection.isOffline = false;
    await _refresh(tester);
    await app.waitFor(find.text('Guarda mínima da gravação'));
    expect(find.text('Resposta da empresa'), findsOneWidget);
    expect(find.text('Aguardando envio'), findsNothing);

    await app.tapOn(find.byType(BackButton));
    await app.waitFor(find.textContaining('A vencer ('));
    await app.tap('Reclamações');
    await app.waitFor(find.text('Sem resposta da empresa'));
    await app.tap('Operadora Azul');

    await app.tap('Anexar prova');
    await app.tap('Escolher arquivo');
    await app.fill('Descrição (opcional)', 'Fatura de outubro');
    await app.tapOn(find.widgetWithText(FilledButton, 'Anexar prova'));
    await app.waitFor(find.textContaining('SHA-256'));
    expect(find.text('fatura.pdf'), findsOneWidget);

    await app.tap('Compartilhar dossiê');
    await app.waitUntil(
      () => share.shared.isNotEmpty,
      'O dossiê não foi compartilhado',
    );
    final dossier = await share.shared.single.readAsBytes();
    expect(String.fromCharCodes(dossier.take(4)), '%PDF');

    await app.tap('A empresa respondeu');
    await app.fill('O que a empresa respondeu', 'Vai estornar o valor.');
    await app.tap('Registrar resposta');
    await app.waitFor(find.text('Respondida pela empresa'));
    await app.tap('O problema foi resolvido');
    await app.tap('Marcar como resolvida');
    await app.waitFor(find.text('Reabrir'));

    await app.tapOn(find.byType(BackButton));
    await app.tap('Conta');
    await app.waitFor(find.text(email));
    await app.tap('Sair');
    await app.waitFor(find.widgetWithText(OutlinedButton, 'Entrar'));
    await app.tap('Entrar');
    await app.fill('E-mail', email);
    await app.fill('Senha', password);
    await app.tapOn(find.widgetWithText(FilledButton, 'Entrar'));
    await app.waitFor(find.byType(NavigationBar));
    await app.tap('Reclamações');
    await app.waitFor(find.text('Resolvida'));

    await app.tap('Conta');
    await app.tap('Excluir conta');
    await app.fill('Senha atual', password);
    await app.tap('Excluir conta e dados');
    await app.waitFor(find.text('A empresa tem prazo. Você tem o protocolo.'));
  });
}

Future<void> _openApp(
  WidgetTester tester,
  http.Client connection,
  RecordingShareService share,
) async {
  await initializeBrasiliaTime();
  final database = AppDatabase();
  const sessions = SecureSessionStore();
  // Uma execução interrompida pode ter deixado dados no aparelho.
  await database.clear();
  await sessions.clear();
  final reminders = LocalReminderScheduler(FlutterLocalNotificationsPlugin());
  await reminders.initialize((_) {});
  final dependencies = await createDependencies(
    resolveApiUrl(
      const String.fromEnvironment('API_URL'),
      isRelease: false,
      platform: defaultTargetPlatform,
    ),
    DeviceServices(
      httpClient: connection,
      sessions: sessions,
      database: database,
      downloads: const DownloadFolder(),
      reminders: reminders,
      picker: FixedFilePicker()..file = _pdf(),
      share: share,
    ),
  );
  await tester.pumpWidget(
    MultiProvider(
      providers: dependencies.providers,
      child: ProtocolaiApp(router: createRouter(dependencies.auth)),
    ),
  );
  await tester.pumpAndSettle();
}

/// O menor conteúdo que a API reconhece como PDF.
LocalFile _pdf() {
  final bytes = '%PDF-1.4\n%%EOF\n'.codeUnits;
  return LocalFile(
    name: 'fatura.pdf',
    length: bytes.length,
    open: () => Stream.value(bytes),
  );
}

Future<void> _refresh(WidgetTester tester) async {
  final page = find.byType(SingleChildScrollView).first;
  await tester.fling(page, const Offset(0, 3000), 5000);
  await tester.pumpAndSettle();
  await tester.fling(page, const Offset(0, 500), 1500);
  await tester.pumpAndSettle();
}

/// Conexão real que o teste derruba e restabelece.
class SwitchableClient extends http.BaseClient {
  SwitchableClient(this._inner);

  final http.Client _inner;
  bool isOffline = false;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) => isOffline
      ? throw http.ClientException('Conexão desligada pelo teste')
      : _inner.send(request);
}
