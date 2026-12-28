import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../core/band.dart';
import '../../core/feedback.dart';
import '../../core/forms/command_form.dart';
import '../../core/forms/fields.dart';
import '../../core/labels.dart';
import '../../core/page_body.dart';
import '../view_models/new_evidence_view_model.dart';

const _sources = {
  EvidenceSource.camera: ('Tirar foto', Icons.photo_camera_outlined),
  EvidenceSource.gallery: ('Escolher da galeria', Icons.image_outlined),
  EvidenceSource.files: ('Escolher arquivo', Icons.attach_file),
};

class NewEvidenceScreen extends StatefulWidget {
  const NewEvidenceScreen({super.key, required this.viewModel});

  final NewEvidenceViewModel viewModel;

  @override
  State<NewEvidenceScreen> createState() => _NewEvidenceScreenState();
}

class _NewEvidenceScreenState extends State<NewEvidenceScreen> {
  final _description = TextEditingController();

  @override
  void dispose() {
    _description.dispose();
    super.dispose();
  }

  void _close() {
    showNotice(context, 'Prova anexada.');
    context.pop();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const BandAppBar(title: 'Anexar prova'),
    body: PageBody(
      children: [
        CommandForm<void>(
          command: widget.viewModel.attach,
          onSubmit: () =>
              widget.viewModel.attach.execute(_description.text.trim()),
          onDone: (_) => _close(),
          submitLabel: 'Anexar prova',
          fieldNames: const {'file', 'description'},
          fields: (context, errorOf) => [
            _FileField(
              viewModel: widget.viewModel,
              serverError: errorOf('file'),
            ),
            AppTextField(
              label: 'Descrição (opcional)',
              icon: Icons.short_text,
              hint: 'Exemplo: fatura de outubro com a cobrança repetida.',
              controller: _description,
              validator: optionalText(500),
              serverError: errorOf('description'),
            ),
          ],
        ),
      ],
    ),
  );
}

/// Arquivo escolhido e as três origens possíveis.
class _FileField extends StatelessWidget {
  const _FileField({required this.viewModel, required this.serverError});

  final NewEvidenceViewModel viewModel;
  final String? serverError;

  Future<void> _choose(
    FormFieldState<Object> field,
    EvidenceSource source,
  ) async {
    await viewModel.choose.execute(source);
    if (field.mounted) {
      field.didChange(viewModel.file);
    }
  }

  @override
  Widget build(BuildContext context) => FormField<Object>(
    forceErrorText: serverError,
    validator: (_) => viewModel.file == null ? 'Escolha um arquivo.' : null,
    builder: (field) => ListenableBuilder(
      listenable: viewModel.choose,
      builder: (context, _) {
        final file = viewModel.file;
        final error = viewModel.choose.failure?.message ?? field.errorText;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            Text(
              file == null
                  ? 'PNG, JPEG, WebP, PDF, MP3, M4A ou OGG de até '
                        '$maxEvidenceMegabytes MB.'
                  : '${file.name}, ${formatSize(file.length)}',
            ),
            for (final MapEntry(:key, value: (label, icon)) in _sources.entries)
              OutlinedButton.icon(
                onPressed: viewModel.choose.isRunning
                    ? null
                    : () => _choose(field, key),
                icon: Icon(icon),
                label: Text(label),
              ),
            if (error != null)
              Semantics(
                liveRegion: true,
                child: Text(
                  error,
                  style: TextStyle(color: context.colors.stampInk),
                ),
              ),
          ],
        );
      },
    ),
  );
}
