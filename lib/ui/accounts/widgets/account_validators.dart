const _maxEmail = 254;
const _minPassword = 10;
const _maxPassword = 128;

// A API confere o endereço; aqui basta apontar um erro de digitação evidente.
final _email = RegExp(r'^[^\s@]+@[^\s@]+$');

String? validateEmail(String? text) {
  final email = (text ?? '').trim();
  return _email.hasMatch(email) && email.length <= _maxEmail
      ? null
      : 'Informe um e-mail válido.';
}

String? validateNewPassword(String? password) =>
    switch ((password ?? '').length) {
      < _minPassword => 'Use pelo menos $_minPassword caracteres.',
      > _maxPassword => 'Use até $_maxPassword caracteres.',
      _ => null,
    };

String? validateExistingPassword(String? password) =>
    (password ?? '').isEmpty ? 'Informe a senha.' : null;
