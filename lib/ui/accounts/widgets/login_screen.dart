import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../routing/routes.dart';
import '../../core/band.dart';
import '../../core/forms/command_form.dart';
import '../../core/forms/fields.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';
import '../view_models/account_forms_view_model.dart';
import 'account_header.dart';
import 'account_validators.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.viewModel});

  final LoginViewModel viewModel;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const BandAppBar(title: ''),
    body: PageBody(
      children: [
        const AccountHeader(
          title: 'Entrar',
          description: 'Veja seus prazos e protocolos.',
        ),
        if (widget.viewModel.hasSessionExpired)
          const Padding(
            padding: EdgeInsets.only(bottom: 20),
            child: Notice('Sua sessão terminou. Entre de novo.'),
          ),
        AutofillGroup(
          child: CommandForm<void>(
            command: widget.viewModel.login,
            onSubmit: () => widget.viewModel.login.execute((
              email: _email.text.trim(),
              password: _password.text,
            )),
            // O roteador troca de tela quando a sessão começa.
            onDone: (_) {},
            onRefused: _password.clear,
            submitLabel: 'Entrar',
            fieldNames: const {'email', 'password'},
            fields: (context, errorOf) => [
              AppTextField(
                label: 'E-mail',
                icon: Icons.mail_outline,
                controller: _email,
                validator: validateEmail,
                serverError: errorOf('email'),
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                capitalization: TextCapitalization.none,
              ),
              PasswordField(
                label: 'Senha',
                controller: _password,
                validator: validateExistingPassword,
                serverError: errorOf('password'),
                autofillHint: AutofillHints.password,
              ),
            ],
          ),
        ),
        AccountAlternative(
          label: 'Ainda não tenho conta',
          onPressed: () => context.pushReplacement(Routes.registration),
        ),
      ],
    ),
  );
}
