import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/deadline_repository.dart';
import '../../../utils/app_failure.dart';
import '../../../utils/command.dart';
import '../../../utils/result.dart';

/// Preferência de lembretes, usada pela agenda e pela conta.
class RemindersViewModel extends ChangeNotifier {
  RemindersViewModel(this._deadlines) {
    _subscription = _deadlines.watchRemindersEnabled().listen((isEnabled) {
      _isEnabled = isEnabled;
      notifyListeners();
    });
  }

  final DeadlineRepository _deadlines;
  late final StreamSubscription<bool> _subscription;
  bool? _isEnabled;

  late final enable = Command0<void>(_enable);
  late final disable = Command0<void>(() async {
    await _deadlines.disableReminders();
    return const Ok(null);
  });

  /// Nulo enquanto a preferência não foi lida.
  bool? get isEnabled => _isEnabled;

  Future<Result<void>> _enable() async => await _deadlines.enableReminders()
      ? const Ok(null)
      : const Failure(
          InvalidInputFailure(
            'Para receber lembretes, permita as notificações do Protocolaí nos '
            'ajustes do aparelho.',
          ),
        );

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    enable.dispose();
    disable.dispose();
    super.dispose();
  }
}
