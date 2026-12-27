import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/complaint.dart';
import '../../../routing/routes.dart';
import '../../core/app_theme.dart';
import '../../core/choice_bar.dart';
import '../../core/deadline_card.dart';
import '../../core/feedback.dart';
import '../../core/page_body.dart';
import '../../reminders/view_models/reminders_view_model.dart';
import '../../reminders/widgets/reminders_switch.dart';
import '../view_models/agenda_view_model.dart';

class AgendaScreen extends StatelessWidget {
  const AgendaScreen({
    super.key,
    required this.viewModel,
    required this.reminders,
  });

  final AgendaViewModel viewModel;
  final RemindersViewModel reminders;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Prazos')),
    body: ListenableBuilder(
      listenable: Listenable.merge([viewModel, viewModel.refresh]),
      builder: (context, _) => PageBody.lazy(
        onRefresh: viewModel.refresh.execute,
        children: [
          ChoiceBar(
            label: 'Período',
            options: {
              for (final period in AgendaPeriod.values)
                period: '${period.days} dias',
            },
            selected: viewModel.period,
            onSelected: (period) => viewModel.period = period,
          ),
          const SizedBox(height: 16),
          RefreshNotice(viewModel.refresh.failure),
          if (viewModel.isLoading)
            const LoadingView()
          else if (viewModel.isEmpty)
            _EmptyAgenda(days: viewModel.period.days)
          else ...[
            RemindersOffer(viewModel: reminders),
            ..._group(context, 'Vencidos', viewModel.overdue),
            ..._group(context, 'A vencer', viewModel.upcoming),
          ],
        ],
      ),
    ),
  );

  List<Widget> _group(
    BuildContext context,
    String title,
    List<UpcomingDeadline> items,
  ) => [
    if (items.isNotEmpty) ...[
      SectionTitle('$title (${items.length})'),
      const SizedBox(height: 12),
      for (final item in items)
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: DeadlineCard(
            deadline: item.deadline,
            now: viewModel.now,
            subject: '${item.companyName}: ${item.subject}',
            onTap: () => context.push(Routes.complaint(item.complaintId)),
          ),
        ),
      const SizedBox(height: 16),
    ],
  ];
}

class _EmptyAgenda extends StatelessWidget {
  const _EmptyAgenda({required this.days});

  final int days;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        'Nenhum prazo vencido ou a vencer em $days dias. Eles aparecem aqui '
        'quando você registra uma reclamação coberta pelo decreto do SAC.',
        style: TextStyle(color: context.colors.muted),
      ),
      const SizedBox(height: 20),
      FilledButton(
        onPressed: () => context.push(Routes.newComplaint),
        child: const Text('Registrar reclamação'),
      ),
    ],
  );
}
