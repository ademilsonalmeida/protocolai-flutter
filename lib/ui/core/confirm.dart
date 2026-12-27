import 'package:material_ui/material_ui.dart';

/// Pergunta antes de uma ação importante. Fechar a janela significa não.
Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
  bool isDestructive = true,
}) async {
  final isConfirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          style: isDestructive
              ? TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                )
              : null,
          child: Text(action),
        ),
      ],
    ),
  );
  return isConfirmed ?? false;
}
