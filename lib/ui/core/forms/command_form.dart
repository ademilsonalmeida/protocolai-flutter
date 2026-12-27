import 'package:material_ui/material_ui.dart';

import '../../../utils/app_failure.dart';
import '../../../utils/command.dart';
import '../../../utils/result.dart';
import '../sheet.dart';

/// Devolve a recusa da API para um campo, pelo nome usado no contrato.
typedef FieldErrorOf = String? Function(String field);

/// Formulário ligado a um [Command]: valida, mostra o andamento e coloca cada
/// recusa da API no campo correspondente.
class CommandForm<T> extends StatefulWidget {
  const CommandForm({
    super.key,
    required this.command,
    required this.onSubmit,
    required this.onDone,
    required this.submitLabel,
    required this.fields,
    this.fieldNames = const {},
    this.isDestructive = false,
    this.onRefused,
  });

  final Command<T> command;
  final VoidCallback onSubmit;
  final ValueChanged<T> onDone;
  final String submitLabel;
  final List<Widget> Function(BuildContext context, FieldErrorOf errorOf)
  fields;

  /// Campos da API que têm lugar próprio neste formulário. Recusas de outros
  /// campos aparecem no aviso geral.
  final Set<String> fieldNames;
  final bool isDestructive;

  /// Chamado antes de mostrar a recusa, por exemplo para apagar uma senha.
  final VoidCallback? onRefused;

  @override
  State<CommandForm<T>> createState() => _CommandFormState<T>();
}

class _CommandFormState<T> extends State<CommandForm<T>> {
  final _formKey = GlobalKey<FormState>();
  AppFailure? _failure;

  @override
  void initState() {
    super.initState();
    widget.command.addListener(_onCommandChanged);
  }

  @override
  void didUpdateWidget(CommandForm<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.command != widget.command) {
      oldWidget.command.removeListener(_onCommandChanged);
      widget.command.addListener(_onCommandChanged);
    }
  }

  @override
  void dispose() {
    widget.command.removeListener(_onCommandChanged);
    super.dispose();
  }

  void _onCommandChanged() {
    switch (widget.command.result) {
      case Ok(:final value):
        widget.onDone(value);
      case Failure(:final reason):
        widget.onRefused?.call();
        setState(() => _failure = reason);
      case null:
        setState(() => _failure = null);
    }
  }

  Future<void> _submit() async {
    // Uma recusa anterior ainda exibida contaria como campo inválido.
    if (_failure != null) {
      setState(() => _failure = null);
      await WidgetsBinding.instance.endOfFrame;
    }
    if (!mounted) {
      return;
    }

    final invalid = _formKey.currentState!.validateGranularly();
    if (invalid.isEmpty) {
      widget.onSubmit();
      return;
    }

    await Scrollable.ensureVisible(invalid.first.context, alignment: 0.2);
  }

  Map<String, String> get _fieldErrors => switch (_failure) {
    ApiFailure(:final fieldErrors) => fieldErrors,
    _ => const {},
  };

  String? get _generalMessage {
    final errors = _fieldErrors;
    if (errors.isEmpty) {
      return _failure?.message;
    }

    final homeless = errors.entries.where(
      (error) => !widget.fieldNames.contains(error.key),
    );
    return homeless.isEmpty ? null : homeless.first.value;
  }

  @override
  Widget build(BuildContext context) {
    final message = _generalMessage;
    return Form(
      key: _formKey,
      onChanged: () {
        if (_failure != null) {
          setState(() => _failure = null);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 20,
        children: [
          ...widget.fields(context, (field) => _fieldErrors[field]),
          if (message != null) Notice(message, tone: Tone.danger),
          _SubmitButton(
            label: widget.submitLabel,
            isRunning: widget.command.isRunning,
            isDestructive: widget.isDestructive,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}

class _SubmitButton extends StatelessWidget {
  const _SubmitButton({
    required this.label,
    required this.isRunning,
    required this.isDestructive,
    required this.onPressed,
  });

  final String label;
  final bool isRunning;
  final bool isDestructive;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return FilledButton(
      onPressed: isRunning ? null : onPressed,
      style: isDestructive
          ? FilledButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
            )
          : null,
      child: isRunning
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                semanticsLabel: 'Aguarde',
              ),
            )
          : Text(label),
    );
  }
}
