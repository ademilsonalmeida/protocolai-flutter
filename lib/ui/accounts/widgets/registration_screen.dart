import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../routing/routes.dart';
import '../../core/band.dart';
import '../../core/forms/command_form.dart';
import '../../core/forms/fields.dart';
import '../../core/page_body.dart';
import '../view_models/account_forms_view_model.dart';
import 'account_header.dart';
import 'account_validators.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key, required this.viewModel});

  final RegistrationViewModel viewModel;

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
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
          title: 'Criar conta',
          description:
              'Guarde protocolos e acompanhe os prazos das suas reclamações.',
        ),
        AutofillGroup(
          child: CommandForm<void>(
            command: widget.viewModel.register,
            onSubmit: () => widget.viewModel.register.execute((
              name: _name.text.trim(),
              email: _email.text.trim(),
              password: _password.text,
            )),
            // O roteador troca de tela quando a sessão começa.
            onDone: (_) {},
            onRefused: _password.clear,
            submitLabel: 'Criar conta',
            fieldNames: const {'name', 'email', 'password'},
            fields: (context, errorOf) => [
              AppTextField(
                label: 'Nome',
                icon: Icons.person_outline,
                hint: 'Aparece no dossiê em PDF.',
                controller: _name,
                validator: requiredText(120, 'Informe seu nome.'),
                serverError: errorOf('name'),
                keyboardType: TextInputType.name,
                autofillHints: const [AutofillHints.name],
                capitalization: TextCapitalization.words,
              ),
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
                hint: 'Pelo menos 10 caracteres.',
                controller: _password,
                validator: validateNewPassword,
                serverError: errorOf('password'),
                autofillHint: AutofillHints.newPassword,
              ),
            ],
          ),
        ),
        AccountAlternative(
          label: 'Já tenho conta',
          onPressed: () => context.pushReplacement(Routes.login),
        ),
      ],
    ),
  );
}
