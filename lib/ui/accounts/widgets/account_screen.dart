import 'package:material_ui/material_ui.dart';

import '../../../domain/brasilia_time.dart';
import '../../core/app_theme.dart';
import '../../core/band.dart';
import '../../core/confirm.dart';
import '../../core/feedback.dart';
import '../../core/form_sheet.dart';
import '../../core/forms/command_form.dart';
import '../../core/forms/fields.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';
import '../../reminders/view_models/reminders_view_model.dart';
import '../../reminders/widgets/reminders_switch.dart';
import '../view_models/account_view_model.dart';
import 'account_validators.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({
    super.key,
    required this.viewModel,
    required this.reminders,
  });

  final AccountViewModel viewModel;
  final RemindersViewModel reminders;

  Future<void> _logout(BuildContext context) async {
    final unsent = viewModel.unsentCount;
    if (unsent > 0) {
      final isConfirmed = await confirm(
        context,
        title: 'Sair sem enviar?',
        message: unsent == 1
            ? '1 registro ainda não foi enviado e será perdido.'
            : '$unsent registros ainda não foram enviados e serão perdidos.',
        action: 'Sair e perder',
      );
      if (!isConfirmed) {
        return;
      }
    }

    await viewModel.logout.execute();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const BandAppBar(title: 'Conta'),
    body: PageBody(
      onRefresh: viewModel.loadProfile.execute,
      children: [
        _Profile(viewModel: viewModel),
        const SizedBox(height: 16),
        RemindersSwitch(viewModel: reminders),
        const SizedBox(height: 16),
        ListenableBuilder(
          listenable: viewModel.logout,
          builder: (context, _) => OutlinedButton(
            onPressed: viewModel.logout.isRunning
                ? null
                : () => _logout(context),
            child: const Text('Sair'),
          ),
        ),
        const SizedBox(height: 32),
        Sheet(
          children: [
            const SectionTitle('Excluir conta'),
            const SizedBox(height: 8),
            Text(
              'Apaga suas reclamações, contatos, provas e dados de acesso. Não '
              'pode ser desfeito. Compartilhe os dossiês antes, se precisar deles.',
              style: TextStyle(color: context.colors.muted),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: context.colors.stampInk,
                side: BorderSide(color: context.colors.stampInk),
              ),
              onPressed: () => showFormSheet(
                context,
                title: 'Excluir conta',
                builder: (_) => _DeletionForm(viewModel: viewModel),
              ),
              child: const Text('Excluir conta'),
            ),
          ],
        ),
      ],
    ),
  );
}

class _Profile extends StatelessWidget {
  const _Profile({required this.viewModel});

  final AccountViewModel viewModel;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: viewModel.loadProfile,
    builder: (context, _) {
      if (viewModel.profile case final profile?) {
        return Sheet(
          children: [
            SheetHeader(
              leading: InitialTile(profile.name),
              children: [
                FactList({
                  'Nome': profile.name,
                  'E-mail': profile.email,
                  'Conta criada em': formatDate(profile.createdAt),
                }),
              ],
            ),
          ],
        );
      }

      final failure = viewModel.loadProfile.failure;
      return failure == null ? const LoadingView() : Notice(failure.message);
    },
  );
}

class _DeletionForm extends StatefulWidget {
  const _DeletionForm({required this.viewModel});

  final AccountViewModel viewModel;

  @override
  State<_DeletionForm> createState() => _DeletionFormState();
}

class _DeletionFormState extends State<_DeletionForm> {
  final _password = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CommandForm<void>(
    command: widget.viewModel.deleteAccount,
    onSubmit: () => widget.viewModel.deleteAccount.execute(_password.text),
    onDone: (_) => showNotice(context, 'Conta e dados excluídos.'),
    onRefused: _password.clear,
    submitLabel: 'Excluir conta e dados',
    isDestructive: true,
    fieldNames: const {'password'},
    fields: (context, errorOf) => [
      PasswordField(
        label: 'Senha atual',
        controller: _password,
        validator: validateExistingPassword,
        serverError: errorOf('password'),
        autofillHint: AutofillHints.password,
      ),
    ],
  );
}
