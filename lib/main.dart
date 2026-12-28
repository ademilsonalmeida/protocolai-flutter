import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'config/api_url.dart';
import 'config/dependencies.dart';
import 'data/services/app_database.dart';
import 'data/services/download_folder.dart';
import 'data/services/file_picker_service.dart';
import 'data/services/reminder_scheduler.dart';
import 'data/services/session_store.dart';
import 'data/services/share_service.dart';
import 'domain/brasilia_time.dart';
import 'routing/router.dart';
import 'routing/routes.dart';
import 'ui/app.dart';
import 'utils/app_log.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  _logUnhandledErrors();
  _registerFontLicenses();
  final apiUrl = resolveApiUrl(
    const String.fromEnvironment('API_URL'),
    isRelease: kReleaseMode,
    platform: defaultTargetPlatform,
  );
  await initializeBrasiliaTime();

  // O toque em um lembrete só acontece com o roteador pronto; o que abriu o
  // aplicativo vira a tela inicial.
  late final GoRouter router;
  final reminders = LocalReminderScheduler(FlutterLocalNotificationsPlugin());
  final openedComplaint = await reminders.initialize(
    (complaintId) => router.go(Routes.complaint(complaintId)),
  );
  final dependencies = await createDependencies(
    apiUrl,
    DeviceServices(
      httpClient: http.Client(),
      sessions: const SecureSessionStore(),
      database: AppDatabase(),
      downloads: const DownloadFolder(),
      reminders: reminders,
      picker: DeviceFilePicker(ImagePicker()),
      share: const SystemShareService(),
    ),
  );
  router = createRouter(
    dependencies.auth,
    initialLocation: openedComplaint == null
        ? Routes.landing
        : Routes.complaint(openedComplaint),
  );
  runApp(
    MultiProvider(
      providers: dependencies.providers,
      child: ProtocolaiApp(router: router),
    ),
  );
}

void _logUnhandledErrors() {
  final presentError = FlutterError.onError;
  FlutterError.onError = (details) {
    presentError?.call(details);
    _logUnhandled(details.exception);
  };
  PlatformDispatcher.instance.onError = (error, _) {
    _logUnhandled(error);
    // Em desenvolvimento, o erro também segue para o console.
    return kReleaseMode;
  };
}

void _logUnhandled(Object error) => logEvent(
  LogLevel.error,
  'unhandled_error',
  {'error': error.runtimeType.toString()},
);

void _registerFontLicenses() => LicenseRegistry.addLicense(() async* {
  for (final (font, file) in const [
    ('Inter', 'Inter'),
    ('Atkinson Hyperlegible Mono', 'Mono'),
  ]) {
    final license = await rootBundle.loadString('assets/fonts/OFL-$file.txt');
    yield LicenseEntryWithLineBreaks([font], license);
  }
});
