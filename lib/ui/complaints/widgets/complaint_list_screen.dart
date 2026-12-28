import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/brasilia_time.dart';
import '../../../domain/models/complaint.dart';
import '../../../domain/models/local_records.dart';
import '../../../routing/routes.dart';
import '../../core/app_theme.dart';
import '../../core/band.dart';
import '../../core/choice_bar.dart';
import '../../core/empty_state.dart';
import '../../core/feedback.dart';
import '../../core/labels.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';
import '../view_models/complaint_list_view_model.dart';
import 'complaint_tags.dart';

const _filters = {
  null: 'Todas',
  ComplaintStatus.open: 'Sem resposta',
  ComplaintStatus.answered: 'Respondidas',
  ComplaintStatus.resolved: 'Resolvidas',
};

class ComplaintListScreen extends StatelessWidget {
  const ComplaintListScreen({super.key, required this.viewModel});

  final ComplaintListViewModel viewModel;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const BandAppBar(title: 'Reclamações'),
    body: ListenableBuilder(
      listenable: Listenable.merge([viewModel, viewModel.refresh]),
      builder: (context, _) => PageBody.lazy(
        onRefresh: viewModel.refresh.execute,
        children: [
          FilledButton(
            onPressed: () => context.push(Routes.newComplaint),
            child: const Text('Registrar reclamação'),
          ),
          const SizedBox(height: 16),
          ChoiceBar(
            label: 'Situação',
            options: _filters,
            selected: viewModel.filter,
            onSelected: (filter) => viewModel.filter = filter,
          ),
          const SizedBox(height: 16),
          RefreshNotice(viewModel.refresh.failure),
          ...switch (viewModel.list) {
            null => const [LoadingView()],
            ComplaintList(isEmpty: true) => [
              EmptyState(
                icon: Icons.receipt_long_outlined,
                message: viewModel.filter == null
                    ? 'Você ainda não registrou reclamações.'
                    : 'Nenhuma reclamação nesta situação.',
              ),
            ],
            final list => _items(list),
          },
        ],
      ),
    ),
  );

  List<Widget> _items(ComplaintList list) => [
    for (final item in list.pending)
      _ComplaintTile(
        id: item.id,
        companyName: item.draft.companyName,
        subject: item.draft.subject,
        tag: PendingTag(rejection: item.rejection),
        note: 'Registrada em ${formatDate(item.draft.registeredAt)}',
      ),
    for (final item in list.sent)
      _ComplaintTile(
        id: item.id,
        companyName: item.companyName,
        subject: item.subject,
        tag: ComplaintStatusTag(item.status),
        note: _noteOf(item),
      ),
  ];

  String _noteOf(ComplaintSummary item) {
    final registered = 'Registrada em ${formatDate(item.registeredAt)}';
    if (item.nextDeadline case final deadline?) {
      final due = describeDue(deadline, viewModel.now).toLowerCase();
      return '$registered. ${deadlineLabel(deadline.kind)}: $due';
    }

    return registered;
  }
}

class _ComplaintTile extends StatelessWidget {
  const _ComplaintTile({
    required this.id,
    required this.companyName,
    required this.subject,
    required this.tag,
    required this.note,
  });

  final String id;
  final String companyName;
  final String subject;
  final Widget tag;
  final String note;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Sheet(
      onTap: () => context.push(Routes.complaint(id)),
      children: [
        SheetHeader(
          leading: InitialTile(companyName),
          children: [
            Text(companyName, style: context.texts.titleMedium),
            Text(subject),
            const SizedBox(height: 8),
            tag,
          ],
        ),
        const SheetDivider(),
        Text(
          note,
          style: context.texts.bodySmall?.copyWith(color: context.colors.muted),
        ),
      ],
    ),
  );
}
