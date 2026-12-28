import 'package:material_ui/material_ui.dart';

import '../../../domain/brasilia_time.dart';
import '../app_theme.dart';

/// O motivo da recusa é reavaliado durante a correção. Quem ainda não errou
/// digita sem interrupção.
const _revalidation = AutovalidateMode.onUserInteractionIfError;

/// Texto obrigatório com o mesmo limite da API.
FormFieldValidator<String> requiredText(int max, String message) =>
    (text) => (text ?? '').trim().isEmpty ? message : _tooLong(text, max);

FormFieldValidator<String> optionalText(int max) =>
    (text) => _tooLong(text, max);

String? _tooLong(String? text, int max) =>
    (text ?? '').trim().length > max ? 'Use até $max caracteres.' : null;

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
    required this.validator,
    this.hint,
    this.serverError,
    this.isMultiline = false,
    this.keyboardType,
    this.autofillHints,
    this.capitalization = TextCapitalization.sentences,
  });

  final String label;
  final IconData icon;
  final TextEditingController controller;
  final FormFieldValidator<String> validator;
  final String? hint;
  final String? serverError;
  final bool isMultiline;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final TextCapitalization capitalization;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    validator: validator,
    autovalidateMode: _revalidation,
    forceErrorText: serverError,
    keyboardType: isMultiline ? TextInputType.multiline : keyboardType,
    textInputAction: isMultiline ? null : TextInputAction.next,
    minLines: isMultiline ? 4 : 1,
    maxLines: isMultiline ? 10 : 1,
    autofillHints: autofillHints,
    textCapitalization: capitalization,
    decoration: InputDecoration(
      labelText: label,
      helperText: hint,
      prefixIcon: Icon(icon),
      alignLabelWithHint: isMultiline,
    ),
  );
}

class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.label,
    required this.controller,
    required this.validator,
    required this.autofillHint,
    this.hint,
    this.serverError,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String> validator;
  final String autofillHint;
  final String? hint;
  final String? serverError;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _isVisible = false;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: widget.controller,
    validator: widget.validator,
    autovalidateMode: _revalidation,
    forceErrorText: widget.serverError,
    obscureText: !_isVisible,
    enableSuggestions: false,
    autocorrect: false,
    autofillHints: [widget.autofillHint],
    decoration: InputDecoration(
      labelText: widget.label,
      helperText: widget.hint,
      prefixIcon: const Icon(Icons.lock_outline),
      suffixIcon: IconButton(
        tooltip: _isVisible ? 'Ocultar senha' : 'Mostrar senha',
        icon: Icon(_isVisible ? Icons.visibility_off : Icons.visibility),
        onPressed: () => setState(() => _isVisible = !_isVisible),
      ),
    ),
  );
}

/// Escolha única entre os valores de um enum.
class ChoiceField<T extends Object> extends StatelessWidget {
  const ChoiceField({
    super.key,
    required this.label,
    required this.icon,
    required this.options,
    required this.onChanged,
    required this.missingMessage,
    this.initialValue,
    this.hint,
    this.serverError,
  });

  final String label;
  final IconData icon;
  final Map<T, String> options;
  final ValueChanged<T?> onChanged;
  final String missingMessage;
  final T? initialValue;
  final String? hint;
  final String? serverError;

  @override
  Widget build(BuildContext context) => DropdownButtonFormField<T>(
    initialValue: initialValue,
    isExpanded: true,
    // Sem altura fixa, os itens crescem com o tamanho de texto do aparelho.
    itemHeight: null,
    forceErrorText: serverError,
    validator: (value) => value == null ? missingMessage : null,
    autovalidateMode: _revalidation,
    onChanged: onChanged,
    style: context.texts.bodyLarge,
    // Fechado, o campo tem uma linha só. O leitor de tela lê o texto inteiro.
    selectedItemBuilder: (_) => [
      for (final label in options.values)
        Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
    ],
    decoration: InputDecoration(
      labelText: label,
      helperText: hint,
      prefixIcon: Icon(icon),
    ),
    items: [
      for (final MapEntry(:key, :value) in options.entries)
        DropdownMenuItem(value: key, child: Text(value)),
    ],
  );
}

/// Data e hora no horário de Brasília, nunca no futuro.
class DateTimeField extends FormField<DateTime> {
  DateTimeField({
    super.key,
    required String label,
    required ValueChanged<DateTime> onChanged,
    required DateTime Function() now,
    super.initialValue,
    String? serverError,
    String hint = 'Horário de Brasília.',
  }) : super(
         forceErrorText: serverError,
         autovalidateMode: _revalidation,
         validator: (value) => switch (value) {
           null => 'Informe data e hora.',
           final value when value.isAfter(now()) =>
             'A data não pode estar no futuro.',
           _ => null,
         },
         builder: (field) => _DateTimeButton(
           label: label,
           hint: hint,
           value: field.value,
           errorText: field.errorText,
           now: now,
           onPicked: (value) {
             field.didChange(value);
             onChanged(value);
           },
         ),
       );
}

class _DateTimeButton extends StatelessWidget {
  const _DateTimeButton({
    required this.label,
    required this.hint,
    required this.value,
    required this.errorText,
    required this.now,
    required this.onPicked,
  });

  final String label;
  final String hint;
  final DateTime? value;
  final String? errorText;
  final DateTime Function() now;
  final ValueChanged<DateTime> onPicked;

  Future<void> _pick(BuildContext context) async {
    // Sem isso, fechar o seletor devolve o foco ao campo de texto anterior, e
    // o teclado reaparece sobre o formulário.
    FocusManager.instance.primaryFocus?.unfocus();
    final today = toBrasilia(now());
    final current = value == null ? today : toBrasilia(value!);
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(today.year, today.month, today.day),
      helpText: label,
    );
    if (date == null || !context.mounted) {
      return;
    }

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current.hour, minute: current.minute),
      helpText: 'Hora de Brasília',
    );
    if (time != null) {
      onPicked(
        brasiliaDateTime(
          date.year,
          date.month,
          date.day,
          time.hour,
          time.minute,
        ).toUtc(),
      );
    }
  }

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: InkWell(
      onTap: () => _pick(context),
      child: InputDecorator(
        isEmpty: value == null,
        decoration: InputDecoration(
          labelText: label,
          helperText: hint,
          errorText: errorText,
          prefixIcon: const Icon(Icons.calendar_today_outlined),
        ),
        child: value == null ? null : Text(formatDateTime(value!)),
      ),
    ),
  );
}
