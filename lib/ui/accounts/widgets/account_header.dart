import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../core/brand.dart';

/// Marca, título e apoio das telas de entrada e cadastro.
class AccountHeader extends StatelessWidget {
  const AccountHeader({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 28),
    child: Column(
      children: [
        const Brand(),
        const SizedBox(height: 28),
        Semantics(
          header: true,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: context.texts.headlineSmall?.copyWith(
              color: context.colors.penStrong,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          textAlign: TextAlign.center,
          style: TextStyle(color: context.colors.muted),
        ),
      ],
    ),
  );
}

/// Caminho para a outra tela de conta, separado por "ou".
class AccountAlternative extends StatelessWidget {
  const AccountAlternative({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Row(
          spacing: 16,
          children: [
            Expanded(child: Divider(color: context.colors.edge)),
            Text('ou', style: TextStyle(color: context.colors.muted)),
            Expanded(child: Divider(color: context.colors.edge)),
          ],
        ),
      ),
      OutlinedButton(onPressed: onPressed, child: Text(label)),
    ],
  );
}
