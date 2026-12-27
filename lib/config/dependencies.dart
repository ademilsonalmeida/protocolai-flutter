import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/auth_repository.dart';
import '../data/repositories/complaint_repository.dart';
import '../data/repositories/deadline_repository.dart';
import '../data/repositories/evidence_repository.dart';
import '../data/repositories/outbox_repository.dart';
import '../data/repositories/print_reading_repository.dart';
import '../data/services/api_client.dart';
import '../data/services/app_database.dart';
import '../data/services/authorized_api.dart';
import '../data/services/complaint_loader.dart';
import '../data/services/complaint_store.dart';
import '../data/services/download_folder.dart';
import '../data/services/file_picker_service.dart';
import '../data/services/local_data.dart';
import '../data/services/reminder_scheduler.dart';
import '../data/services/session_store.dart';
import '../data/services/share_service.dart';
import '../domain/sync_records.dart';

/// Partes do aplicativo que falam com o aparelho ou com a rede. O teste de
/// ponta a ponta troca só as que não consegue acionar.
class DeviceServices {
  const DeviceServices({
    required this.httpClient,
    required this.sessions,
    required this.database,
    required this.downloads,
    required this.reminders,
    required this.picker,
    required this.share,
  });

  final http.Client httpClient;
  final SessionStore sessions;
  final AppDatabase database;
  final DownloadFolder downloads;
  final ReminderScheduler reminders;
  final FilePickerService picker;
  final ShareService share;
}

/// Monta os repositórios, recupera a sessão e apaga downloads antigos.
Future<Dependencies> createDependencies(
  Uri apiUrl,
  DeviceServices device,
) async {
  final client = ApiClient(baseUrl: apiUrl, client: device.httpClient);
  final auth = AuthRepositoryRemote(
    client: client,
    store: device.sessions,
    localData: LocalData(
      database: device.database,
      downloads: device.downloads,
      reminders: device.reminders,
    ),
  );
  await device.downloads.clear();
  await auth.restore();

  final api = AuthorizedApi(client, auth);
  final store = ComplaintStore(device.database);
  final loader = ComplaintLoader(api, store);
  return Dependencies._(
    auth: auth,
    outbox: OutboxRepositoryRemote(api: api, store: store, loader: loader),
    complaints: ComplaintRepositoryRemote(
      api: api,
      store: store,
      loader: loader,
    ),
    deadlines: DeadlineRepositoryRemote(
      api: api,
      database: device.database,
      scheduler: device.reminders,
    ),
    evidences: EvidenceRepositoryRemote(
      api: api,
      loader: loader,
      downloads: device.downloads,
    ),
    prints: PrintReadingRepositoryRemote(api),
    picker: device.picker,
    share: device.share,
  );
}

/// O que as telas podem pedir pelo contexto.
class Dependencies {
  Dependencies._({
    required this.auth,
    required this._outbox,
    required this._complaints,
    required this._deadlines,
    required this._evidences,
    required this._prints,
    required this._picker,
    required this._share,
  });

  final AuthRepository auth;
  final OutboxRepository _outbox;
  final ComplaintRepository _complaints;
  final DeadlineRepository _deadlines;
  final EvidenceRepository _evidences;
  final PrintReadingRepository _prints;
  final FilePickerService _picker;
  final ShareService _share;

  late final List<SingleChildWidget> providers = [
    ChangeNotifierProvider.value(value: auth),
    Provider.value(value: _outbox),
    Provider.value(value: _complaints),
    Provider.value(value: _deadlines),
    Provider.value(value: _evidences),
    Provider.value(value: _prints),
    Provider.value(value: _picker),
    Provider.value(value: _share),
    Provider.value(
      value: SyncRecords(
        outbox: _outbox,
        complaints: _complaints,
        deadlines: _deadlines,
      ),
    ),
  ];
}
