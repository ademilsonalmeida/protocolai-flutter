import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';
import '../view_models/contact_form_view_model.dart';

/// Leitura de um print, liberada só depois do consentimento.
class PrintPanel extends StatelessWidget {
  const PrintPanel({super.key, required this.viewModel});

  final ContactFormViewModel viewModel;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([viewModel, viewModel.readPrint]),
    builder: (context, _) {
      final command = viewModel.readPrint;
      return Sheet(
        children: [
          const SectionTitle('Preencher com um print'),
          const SizedBox(height: 6),
          Text(
            'Opcional. Uma inteligência artificial lê a imagem e sugere os '
            'dados. PNG, JPEG ou WebP de até $maxPrintMegabytes MB.',
            style: TextStyle(color: context.colors.muted),
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: const Text(
              'Autorizo enviar esta imagem à Anthropic, empresa dos Estados '
              'Unidos, para leitura. O Protocolaí não guarda a imagem.',
            ),
            value: viewModel.hasConsent,
            onChanged: command.isRunning
                ? null
                : (value) => viewModel.hasConsent = value ?? false,
          ),
          if (command.failure case final failure?) ...[
            Notice(failure.message, tone: Tone.danger),
            const SizedBox(height: 12),
          ],
          OutlinedButton(
            onPressed: viewModel.hasConsent && !command.isRunning
                ? command.execute
                : null,
            child: Text(command.isRunning ? 'Lendo…' : 'Escolher imagem'),
          ),
        ],
      );
    },
  );
}
