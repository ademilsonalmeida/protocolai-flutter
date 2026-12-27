import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/complaint_repository.dart';
import '../../../domain/models/complaint.dart';
import '../../../domain/models/local_records.dart';
import '../../../domain/sync_records.dart';
import '../../../utils/clock.dart';
import '../../../utils/command.dart';

class ComplaintListViewModel extends ChangeNotifier {
  ComplaintListViewModel({
    required this._complaints,
    required SyncRecords sync,
    this._now = systemClock,
  }) : refresh = Command0(sync.call) {
    _watch();
  }

  final ComplaintRepository _complaints;
  final Clock _now;
  final Command0<void> refresh;
  StreamSubscription<ComplaintList>? _subscription;
  ComplaintList? _list;
  ComplaintStatus? _filter;

  DateTime get now => _now();

  /// Nulo enquanto a cópia local não foi lida.
  ComplaintList? get list => _list;

  /// Nulo mostra todas.
  ComplaintStatus? get filter => _filter;

  set filter(ComplaintStatus? filter) {
    _filter = filter;
    _watch();
    notifyListeners();
  }

  void _watch() {
    unawaited(_subscription?.cancel());
    _subscription = _complaints.watchList(_filter).listen((list) {
      _list = list;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    refresh.dispose();
    super.dispose();
  }
}
