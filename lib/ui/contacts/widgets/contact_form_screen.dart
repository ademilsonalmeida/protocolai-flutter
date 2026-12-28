import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/complaint.dart';
import '../../../domain/models/drafts.dart';
import '../../../utils/result.dart';
import '../../core/band.dart';
import '../../core/feedback.dart';
import '../../core/forms/command_form.dart';
import '../../core/forms/fields.dart';
import '../../core/labels.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';
import '../view_models/contact_form_view_model.dart';
import 'print_panel.dart';

class ContactFormScreen extends StatelessWidget {
  const ContactFormScreen({super.key, required this.viewModel});

  final ContactFormViewModel viewModel;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: BandAppBar(
      title: viewModel.isNew ? 'Registrar contato' : 'Corrigir contato',
    ),
    body: ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) => viewModel.isLoading
          ? const LoadingView()
          : PageBody(children: [_ContactForm(viewModel: viewModel)]),
    ),
  );
}

class _ContactForm extends StatefulWidget {
  const _ContactForm({required this.viewModel});

  final ContactFormViewModel viewModel;

  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  late final ContactDraft? _initial = widget.viewModel.initialDraft;
  late final _protocol = TextEditingController(text: _initial?.protocolNumber);
  late final _attendant = TextEditingController(text: _initial?.attendantName);
  late final _notes = TextEditingController(text: _initial?.notes);
  late ContactChannel? _channel = _initial?.channel;
  late DateTime _occurredAt = _initial?.occurredAt ?? widget.viewModel.now();
  PrintReading? _reading;

  @override
  void initState() {
    super.initState();
    widget.viewModel.readPrint.addListener(_onPrintRead);
  }

  @override
  void dispose() {
    widget.viewModel.readPrint.removeListener(_onPrintRead);
    _protocol.dispose();
    _attendant.dispose();
    _notes.dispose();
    super.dispose();
  }

  // Só o que foi encontrado na imagem substitui o que estava preenchido.
  void _onPrintRead() {
    if (widget.viewModel.readPrint.result case Ok(value: final reading?)) {
      setState(() {
        _reading = reading;
        _channel = reading.channel ?? _channel;
        _occurredAt = reading.occurredAt ?? _occurredAt;
        _protocol.text = reading.protocolNumber ?? _protocol.text;
        _notes.text = reading.summary ?? _notes.text;
      });
    }
  }

  // Só é chamado com o formulário válido, então o canal existe.
  void _save() => widget.viewModel.save.execute(
    ContactDraft(
      channel: _channel!,
      occurredAt: _occurredAt,
      protocolNumber: _textOrNull(_protocol),
      attendantName: _textOrNull(_attendant),
      notes: _textOrNull(_notes),
    ),
  );

  static String? _textOrNull(TextEditingController controller) {
    final text = controller.text.trim();
    return text.isEmpty ? null : text;
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (_reading case final reading?) ...[
        _ReadingNotice(companyName: reading.companyName),
        const SizedBox(height: 20),
      ],
      CommandForm<void>(
        command: widget.viewModel.save,
        onSubmit: _save,
        onDone: (_) => context.pop(),
        submitLabel: 'Registrar contato',
        fields: (context, _) => [
          ChoiceField(
            // Uma nova leitura refaz os campos que não têm controlador.
            key: ValueKey(('channel', _reading)),
            label: 'Canal',
            icon: Icons.chat_bubble_outline,
            options: channelLabels,
            initialValue: _channel,
            onChanged: (channel) => _channel = channel,
            missingMessage: 'Escolha o canal.',
          ),
          DateTimeField(
            key: ValueKey(('occurredAt', _reading)),
            label: 'Data do contato',
            initialValue: _occurredAt,
            onChanged: (occurredAt) => _occurredAt = occurredAt,
            now: widget.viewModel.now,
          ),
          AppTextField(
            label: 'Número do protocolo (opcional)',
            icon: Icons.tag,
            controller: _protocol,
            validator: optionalText(60),
            capitalization: TextCapitalization.none,
          ),
          AppTextField(
            label: 'Quem atendeu (opcional)',
            icon: Icons.person_outline,
            controller: _attendant,
            validator: optionalText(120),
            capitalization: TextCapitalization.words,
          ),
          AppTextField(
            label: 'Anotações (opcional)',
            icon: Icons.notes,
            hint: 'O que foi dito e prometido.',
            controller: _notes,
            validator: optionalText(4000),
            isMultiline: true,
          ),
        ],
      ),
      const SizedBox(height: 32),
      PrintPanel(viewModel: widget.viewModel),
    ],
  );
}

class _ReadingNotice extends StatelessWidget {
  const _ReadingNotice({required this.companyName});

  final String? companyName;

  @override
  Widget build(BuildContext context) {
    final company = companyName == null
        ? ''
        : ' Empresa citada na imagem: $companyName.';
    return Notice(
      'Confira os dados lidos do print antes de registrar.$company',
    );
  }
}
