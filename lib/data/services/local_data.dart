import 'app_database.dart';
import 'download_folder.dart';
import 'reminder_scheduler.dart';

/// Tudo o que o aparelho guarda de uma pessoa, fora os tokens.
class LocalData {
  const LocalData({
    required this._database,
    required this._downloads,
    required this._reminders,
  });

  static const _ownerKey = 'owner';

  final AppDatabase _database;
  final DownloadFolder _downloads;
  final ReminderScheduler _reminders;

  Future<String?> readOwner() => _database.readPreference(_ownerKey);

  /// Reserva o aparelho para [userId], apagando os dados de outra pessoa.
  Future<void> claimFor(String userId) async {
    if (await readOwner() != userId) {
      await clear();
      await _database.writePreference(_ownerKey, userId);
    }
  }

  Future<void> clear() async {
    await _reminders.cancelAll();
    await _downloads.clear();
    await _database.clear();
  }
}
