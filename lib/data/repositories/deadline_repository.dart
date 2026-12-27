import 'dart:convert';

import 'package:drift/drift.dart';

import '../../domain/models/complaint.dart';
import '../../domain/models/reminder.dart';
import '../../utils/clock.dart';
import '../../utils/result.dart';
import '../services/api_client.dart';
import '../services/app_database.dart';
import '../services/authorized_api.dart';
import '../services/reminder_scheduler.dart';

/// Agenda de prazos e os lembretes que ela alimenta.
abstract interface class DeadlineRepository {
  /// Prazos vencidos e os que vencem em até 90 dias.
  Stream<List<UpcomingDeadline>> watchAgenda();

  Future<Result<void>> refresh();

  Stream<bool> watchRemindersEnabled();

  /// Falso quando a pessoa recusa a permissão de notificar.
  Future<bool> enableReminders();

  Future<void> disableReminders();
}

class DeadlineRepositoryRemote implements DeadlineRepository {
  const DeadlineRepositoryRemote({
    required this._api,
    required this._database,
    required this._scheduler,
    this._now = systemClock,
  });

  static const _remindersKey = 'reminders';
  static const _enabled = 'on';

  final AuthorizedApi _api;
  final AppDatabase _database;
  final ReminderScheduler _scheduler;
  final Clock _now;

  @override
  Stream<List<UpcomingDeadline>> watchAgenda() =>
      _database.watchTables({_database.cachedDeadlines}, _readAgenda);

  @override
  Future<Result<void>> refresh() async {
    final result = await _api.send(
      const ApiRequest('GET', '/deadlines?withinDays=90'),
      (json) => [
        for (final item in json! as List<Object?>)
          UpcomingDeadline.fromJson(item! as Map<String, Object?>),
      ],
    );
    if (result case Ok(value: final agenda)) {
      await _saveAgenda(agenda);
      await _schedule(agenda);
    }
    return result;
  }

  @override
  Stream<bool> watchRemindersEnabled() =>
      _database.watchTables({_database.preferences}, _areRemindersEnabled);

  @override
  Future<bool> enableReminders() async {
    if (!await _scheduler.requestPermission()) {
      return false;
    }

    await _database.writePreference(_remindersKey, _enabled);
    await _schedule(await _readAgenda());
    return true;
  }

  @override
  Future<void> disableReminders() async {
    await _database.writePreference(_remindersKey, 'off');
    await _scheduler.cancelAll();
  }

  Future<void> _schedule(List<UpcomingDeadline> agenda) async {
    if (await _areRemindersEnabled()) {
      await _scheduler.replaceAll(planReminders(agenda, _now()));
    }
  }

  Future<bool> _areRemindersEnabled() async =>
      await _database.readPreference(_remindersKey) == _enabled;

  Future<List<UpcomingDeadline>> _readAgenda() async {
    final query = _database.select(_database.cachedDeadlines)
      ..orderBy([(row) => OrderingTerm.asc(row.position)]);
    return [
      for (final row in await query.get())
        UpcomingDeadline.fromJson(jsonDecode(row.body) as Map<String, Object?>),
    ];
  }

  Future<void> _saveAgenda(List<UpcomingDeadline> agenda) =>
      _database.transaction(() async {
        await _database.delete(_database.cachedDeadlines).go();
        await _database.batch(
          (batch) => batch.insertAll(_database.cachedDeadlines, [
            for (final (position, item) in agenda.indexed)
              CachedDeadlinesCompanion.insert(
                position: Value(position),
                body: jsonEncode(item.toJson()),
              ),
          ]),
        );
      });
}
