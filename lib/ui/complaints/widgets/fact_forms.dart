import 'package:material_ui/material_ui.dart';

import '../../../domain/models/facts.dart';
import '../../core/feedback.dart';
import '../../core/forms/command_form.dart';
import '../../core/forms/fields.dart';
import '../view_models/complaint_view_model.dart';

/// Fato que só precisa de uma data.
class DatedFactForm extends StatefulWidget {
  const DatedFactForm({
    super.key,
    required this.viewModel,
    required this.dateLabel,
    required this.success,
    required this.factAt,
    this.note,
  });

  final ComplaintViewModel viewModel;
  final String dateLabel;
  final String success;
  final ComplaintFact Function(DateTime at) factAt;
  final String? note;

  @override
  State<DatedFactForm> createState() => _DatedFactFormState();
}

class _DatedFactFormState extends State<DatedFactForm> {
  late DateTime _at = widget.viewModel.now();

  @override
  Widget build(BuildContext context) => CommandForm<void>(
    command: widget.viewModel.report,
    onSubmit: () => widget.viewModel.report.execute(widget.factAt(_at)),
    onDone: (_) => _close(context, widget.success),
    submitLabel: 'Registrar',
    fieldNames: const {'occurredAt'},
    fields: (context, errorOf) => [
      if (widget.note case final note?) Text(note),
      DateTimeField(
        label: widget.dateLabel,
        initialValue: _at,
        onChanged: (at) => _at = at,
        now: widget.viewModel.now,
        serverError: errorOf('occurredAt'),
      ),
    ],
  );
}

class AnswerForm extends StatefulWidget {
  const AnswerForm({super.key, required this.viewModel});

  final ComplaintViewModel viewModel;

  @override
  State<AnswerForm> createState() => _AnswerFormState();
}

class _AnswerFormState extends State<AnswerForm> {
  final _summary = TextEditingController();
  late DateTime _answeredAt = widget.viewModel.now();

  @override
  void dispose() {
    _summary.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CommandForm<void>(
    command: widget.viewModel.report,
    onSubmit: () => widget.viewModel.report.execute(
      CompanyAnswered(answeredAt: _answeredAt, summary: _summary.text.trim()),
    ),
    onDone: (_) => _close(context, 'Resposta registrada.'),
    submitLabel: 'Registrar resposta',
    fieldNames: const {'answeredAt', 'summary'},
    fields: (context, errorOf) => [
      DateTimeField(
        label: 'Data da resposta',
        initialValue: _answeredAt,
        onChanged: (answeredAt) => _answeredAt = answeredAt,
        now: widget.viewModel.now,
        serverError: errorOf('answeredAt'),
      ),
      AppTextField(
        label: 'O que a empresa respondeu',
        icon: Icons.notes,
        controller: _summary,
        validator: requiredText(4000, 'Conte o que a empresa respondeu.'),
        serverError: errorOf('summary'),
        isMultiline: true,
      ),
    ],
  );
}

/// Data em que a gravação de um contato foi pedida.
class RecordingRequestForm extends StatefulWidget {
  const RecordingRequestForm({
    super.key,
    required this.viewModel,
    required this.contactId,
  });

  final ComplaintViewModel viewModel;
  final String contactId;

  @override
  State<RecordingRequestForm> createState() => _RecordingRequestFormState();
}

class _RecordingRequestFormState extends State<RecordingRequestForm> {
  late DateTime _requestedAt = widget.viewModel.now();

  @override
  Widget build(BuildContext context) => CommandForm<void>(
    command: widget.viewModel.requestRecording,
    onSubmit: () => widget.viewModel.requestRecording.execute((
      contactId: widget.contactId,
      requestedAt: _requestedAt,
    )),
    onDone: (_) => _close(context, 'Pedido registrado.'),
    submitLabel: 'Registrar pedido',
    fieldNames: const {'occurredAt'},
    fields: (context, errorOf) => [
      DateTimeField(
        label: 'Data do pedido',
        initialValue: _requestedAt,
        onChanged: (requestedAt) => _requestedAt = requestedAt,
        now: widget.viewModel.now,
        serverError: errorOf('occurredAt'),
      ),
    ],
  );
}

void _close(BuildContext context, String notice) {
  showNotice(context, notice);
  Navigator.pop(context);
}
