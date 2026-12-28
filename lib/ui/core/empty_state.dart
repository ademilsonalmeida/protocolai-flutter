import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';
import 'sheet.dart';

/// Explica uma lista vazia e, quando faz sentido, oferece o próximo passo.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Sheet(
    padding: const EdgeInsets.all(24),
    children: [
      CircleAvatar(
        radius: 32,
        backgroundColor: context.colors.mint,
        foregroundColor: context.colors.pen,
        child: Icon(icon, size: 32),
      ),
      const SizedBox(height: 16),
      Text(
        message,
        textAlign: TextAlign.center,
        style: TextStyle(color: context.colors.muted),
      ),
      if (action case final action?) ...[const SizedBox(height: 20), action],
    ],
  );
}
