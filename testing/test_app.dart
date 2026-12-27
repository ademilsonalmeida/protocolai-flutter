import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:protocolai/config/dependencies.dart';
import 'package:protocolai/data/services/app_database.dart';
import 'package:protocolai/data/services/download_folder.dart';
import 'package:protocolai/domain/models/account.dart';
import 'package:protocolai/routing/router.dart';
import 'package:protocolai/ui/app.dart';
import 'package:provider/provider.dart';

import 'app_driver.dart';
import 'fake_api.dart';
import 'fake_device.dart';

/// O aplicativo inteiro sobre a API em memória e um aparelho simulado.
class TestApp extends AppDriver {
  TestApp(super.tester);

  final api = FakeApi();
  final sessions = MemorySessionStore();
  final reminders = MemoryReminderScheduler();
  final picker = FixedFilePicker();
  final share = RecordingShareService();
  final AppDatabase database = createMemoryDatabase();
  late final Directory downloads;
  late final GoRouter router;

  /// Abre em [location]; com [isSignedIn], já com a sessão de Ana guardada.
  Future<void> open(String location, {bool isSignedIn = true}) async {
    downloads = Directory.systemTemp.createTempSync('protocolai');
    addTearDown(() => downloads.deleteSync(recursive: true));
    addTearDown(database.close);
    if (isSignedIn) {
      await _signIn();
    }

    final dependencies = await createDependencies(
      Uri.parse('http://localhost'),
      DeviceServices(
        httpClient: api.client,
        sessions: sessions,
        database: database,
        downloads: DownloadFolder(() async => downloads),
        reminders: reminders,
        picker: picker,
        share: share,
      ),
    );
    router = createRouter(dependencies.auth, initialLocation: location);
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: dependencies.providers,
        child: ProtocolaiApp(router: router),
      ),
    );
    await tester.pumpAndSettle();
    // Cancela os temporizadores das telas antes do fim do teste.
    addTearDown(() => tester.pumpWidget(const SizedBox()));
  }

  String get location =>
      router.routerDelegate.currentConfiguration.last.matchedLocation;

  Future<void> _signIn() async {
    final json = api.issueSession();
    final userId = 'user-${api.email}';
    sessions.session = Session(
      userId: userId,
      accessToken: json['accessToken']! as String,
      expiresAt: DateTime.now().toUtc().add(const Duration(minutes: 15)),
      refreshToken: json['refreshToken']! as String,
    );
    await database.writePreference('owner', userId);
  }
}
