import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/outbox_repository.dart';
import '../../../domain/models/account.dart';
import '../../../utils/command.dart';
import '../../../utils/result.dart';

class AccountViewModel extends ChangeNotifier {
  AccountViewModel({required this._auth, required OutboxRepository outbox}) {
    _subscription = outbox.watchSize().listen((size) => _unsentCount = size);
    unawaited(loadProfile.execute());
  }

  final AuthRepository _auth;
  late final StreamSubscription<int> _subscription;
  int _unsentCount = 0;

  late final loadProfile = Command0<UserProfile>(_auth.loadProfile);
  late final logout = Command0<void>(_auth.logout);
  late final deleteAccount = Command1<void, String>(_auth.deleteAccount);

  /// Registros que seriam perdidos ao sair agora.
  int get unsentCount => _unsentCount;

  UserProfile? get profile => switch (loadProfile.result) {
    Ok(:final value) => value,
    _ => null,
  };

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    loadProfile.dispose();
    logout.dispose();
    deleteAccount.dispose();
    super.dispose();
  }
}
