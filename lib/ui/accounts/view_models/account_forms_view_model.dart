import 'package:flutter/foundation.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../utils/command.dart';

typedef Credentials = ({String email, String password});
typedef NewAccount = ({String name, String email, String password});

class LoginViewModel extends ChangeNotifier {
  LoginViewModel(this._auth);

  final AuthRepository _auth;
  late final login = Command1<void, Credentials>(
    (credentials) =>
        _auth.login(email: credentials.email, password: credentials.password),
  );

  bool get hasSessionExpired => _auth.hasExpired;

  @override
  void dispose() {
    login.dispose();
    super.dispose();
  }
}

class RegistrationViewModel extends ChangeNotifier {
  RegistrationViewModel(this._auth);

  final AuthRepository _auth;
  late final register = Command1<void, NewAccount>(
    (account) => _auth.register(
      name: account.name,
      email: account.email,
      password: account.password,
    ),
  );

  @override
  void dispose() {
    register.dispose();
    super.dispose();
  }
}
