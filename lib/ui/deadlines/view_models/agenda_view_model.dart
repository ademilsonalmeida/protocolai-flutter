import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/deadline_repository.dart';
import '../../../domain/models/complaint.dart';
import '../../../domain/sync_records.dart';
import '../../../utils/clock.dart';
import '../../../utils/command.dart';

enum AgendaPeriod {
  week(7),
  month(30),
  quarter(90);

  const AgendaPeriod(this.days);

  final int days;
}

class AgendaViewModel extends ChangeNotifier {
  AgendaViewModel({
    required DeadlineRepository deadlines,
    required SyncRecords sync,
    this._now = systemClock,
  }) : refresh = Command0(sync.call) {
    _subscription = deadlines.watchAgenda().listen((agenda) {
      _agenda = agenda;
      notifyListeners();
    });
  }

  final Clock _now;
  final Command0<void> refresh;
  late final StreamSubscription<List<UpcomingDeadline>> _subscription;
  List<UpcomingDeadline>? _agenda;
  AgendaPeriod _period = AgendaPeriod.month;

  DateTime get now => _now();

  bool get isLoading => _agenda == null;

  bool get isEmpty => overdue.isEmpty && upcoming.isEmpty;

  AgendaPeriod get period => _period;

  set period(AgendaPeriod period) {
    _period = period;
    notifyListeners();
  }

  List<UpcomingDeadline> get overdue => [
    for (final item in _agenda ?? const <UpcomingDeadline>[])
      if (item.deadline.status == DeadlineStatus.overdue) item,
  ];

  List<UpcomingDeadline> get upcoming {
    final limit = now.add(Duration(days: _period.days));
    return [
      for (final item in _agenda ?? const <UpcomingDeadline>[])
        if (item.deadline.status != DeadlineStatus.overdue &&
            !item.deadline.dueAt.isAfter(limit))
          item,
    ];
  }

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    refresh.dispose();
    super.dispose();
  }
}
