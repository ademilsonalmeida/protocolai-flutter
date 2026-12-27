import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../core/feedback.dart';
import '../../core/sheet.dart';
import '../view_models/reminders_view_model.dart';

Future<void> _enable(BuildContext context, RemindersViewModel viewModel) =>
    announce(
      context,
      viewModel.enable,
      viewModel.enable.execute(),
      success: 'Lembretes ativados.',
    );

/// Liga e desliga os lembretes.
class RemindersSwitch extends StatelessWidget {
  const RemindersSwitch({super.key, required this.viewModel});

  final RemindersViewModel viewModel;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: viewModel,
    builder: (context, _) => Sheet(
      padding: EdgeInsets.zero,
      children: [
        SwitchListTile(
          title: const Text('Lembretes de prazos'),
          subtitle: const Text(
            'Às 9h, na véspera e no dia seguinte ao vencimento.',
          ),
          value: viewModel.isEnabled ?? false,
          onChanged: switch (viewModel.isEnabled) {
            null => null,
            true => (_) => viewModel.disable.execute(),
            false => (_) => _enable(context, viewModel),
          },
        ),
      ],
    ),
  );
}

/// Convite exibido na agenda enquanto os lembretes estão desligados.
class RemindersOffer extends StatelessWidget {
  const RemindersOffer({super.key, required this.viewModel});

  final RemindersViewModel viewModel;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: viewModel,
    builder: (context, _) => viewModel.isEnabled ?? true
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Sheet(
              children: [
                Text(
                  'Receba um aviso na véspera e no dia seguinte ao vencimento.',
                  style: TextStyle(color: context.colors.muted),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => _enable(context, viewModel),
                  child: const Text('Ativar lembretes'),
                ),
              ],
            ),
          ),
  );
}
