import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/complaint.dart';
import '../../../domain/models/drafts.dart';
import '../../../routing/routes.dart';
import '../../core/band.dart';
import '../../core/feedback.dart';
import '../../core/forms/command_form.dart';
import '../../core/forms/fields.dart';
import '../../core/labels.dart';
import '../../core/page_body.dart';
import '../view_models/complaint_form_view_model.dart';

class ComplaintFormScreen extends StatelessWidget {
  const ComplaintFormScreen({super.key, required this.viewModel});

  final ComplaintFormViewModel viewModel;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: BandAppBar(
      title: viewModel.isNew ? 'Registrar reclamação' : 'Editar',
    ),
    body: ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) => viewModel.isLoading
          ? const LoadingView()
          : PageBody(children: [_ComplaintForm(viewModel: viewModel)]),
    ),
  );
}

class _ComplaintForm extends StatefulWidget {
  const _ComplaintForm({required this.viewModel});

  final ComplaintFormViewModel viewModel;

  @override
  State<_ComplaintForm> createState() => _ComplaintFormState();
}

class _ComplaintFormState extends State<_ComplaintForm> {
  late final ComplaintDraft? _initial = widget.viewModel.initialDraft;
  late final _companyName = TextEditingController(text: _initial?.companyName);
  late final _subject = TextEditingController(text: _initial?.subject);
  late final _description = TextEditingController(text: _initial?.description);
  late CompanySector? _sector = _initial?.sector;
  late ComplaintCategory? _category = _initial?.category;
  late DateTime? _registeredAt = _initial?.registeredAt;

  @override
  void dispose() {
    _companyName.dispose();
    _subject.dispose();
    _description.dispose();
    super.dispose();
  }

  // Só é chamado com o formulário válido, então as escolhas existem.
  void _save() => widget.viewModel.save.execute(
    ComplaintDraft(
      companyName: _companyName.text.trim(),
      sector: _sector!,
      category: _category!,
      subject: _subject.text.trim(),
      description: _description.text.trim(),
      registeredAt: _registeredAt!,
    ),
  );

  // Ao corrigir ou editar, a tela da reclamação está logo abaixo desta.
  void _showComplaint(String id) => id == widget.viewModel.complaintId
      ? context.pop()
      : context.pushReplacement(Routes.complaint(id));

  @override
  Widget build(BuildContext context) => CommandForm<String>(
    command: widget.viewModel.save,
    onSubmit: _save,
    onDone: _showComplaint,
    submitLabel: widget.viewModel.isNew
        ? 'Registrar reclamação'
        : 'Salvar alterações',
    fieldNames: const {
      'companyName',
      'sector',
      'category',
      'subject',
      'description',
      'registeredAt',
    },
    fields: (context, errorOf) => [
      AppTextField(
        label: 'Empresa',
        icon: Icons.apartment,
        controller: _companyName,
        validator: requiredText(160, 'Informe a empresa.'),
        serverError: errorOf('companyName'),
        capitalization: TextCapitalization.words,
      ),
      ChoiceField(
        label: 'Setor',
        icon: Icons.account_balance_outlined,
        hint: 'Define se o decreto do SAC se aplica.',
        options: sectorLabels,
        initialValue: _sector,
        onChanged: (sector) => _sector = sector,
        missingMessage: 'Escolha o setor.',
        serverError: errorOf('sector'),
      ),
      ChoiceField(
        label: 'Tipo de reclamação',
        icon: Icons.sell_outlined,
        options: categoryLabels,
        initialValue: _category,
        onChanged: (category) => _category = category,
        missingMessage: 'Escolha o tipo de reclamação.',
        serverError: errorOf('category'),
      ),
      AppTextField(
        label: 'Resumo',
        icon: Icons.short_text,
        hint: 'Exemplo: cobrança em dobro na fatura de outubro.',
        controller: _subject,
        validator: requiredText(160, 'Resuma o problema.'),
        serverError: errorOf('subject'),
      ),
      AppTextField(
        label: 'O que aconteceu',
        icon: Icons.notes,
        controller: _description,
        validator: requiredText(8000, 'Conte o que aconteceu.'),
        serverError: errorOf('description'),
        isMultiline: true,
      ),
      DateTimeField(
        label: 'Quando você reclamou na empresa',
        hint: 'O prazo de resposta conta a partir daqui. Horário de Brasília.',
        initialValue: _registeredAt,
        onChanged: (registeredAt) => _registeredAt = registeredAt,
        now: widget.viewModel.now,
        serverError: errorOf('registeredAt'),
      ),
    ],
  );
}
