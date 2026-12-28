import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/complaint.dart';
import '../../../domain/models/facts.dart';
import '../../../routing/routes.dart';
import '../../core/app_theme.dart';
import '../../core/confirm.dart';
import '../../core/feedback.dart';
import '../../core/form_sheet.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';
import '../view_models/complaint_view_model.dart';
import 'fact_forms.dart';

/// O que pode ser feito com a reclamação, conforme a situação dela.
class ComplaintActions extends StatelessWidget {
  const ComplaintActions({
    super.key,
    required this.viewModel,
    required this.complaint,
  });

  final ComplaintViewModel viewModel;
  final Complaint complaint;

  Future<void> _reopen(BuildContext context) => announce(
    context,
    viewModel.report,
    viewModel.report.execute(const ComplaintReopened()),
    success: 'Reclamação reaberta.',
  );

  Future<void> _resolve(BuildContext context) async {
    final isConfirmed = await confirm(
      context,
      title: 'O problema foi resolvido?',
      message: 'Os prazos saem da agenda. Você pode reabrir quando quiser.',
      action: 'Marcar como resolvida',
      isDestructive: false,
    );
    if (isConfirmed && context.mounted) {
      await announce(
        context,
        viewModel.report,
        viewModel.report.execute(const ProblemResolved()),
        success: 'Reclamação resolvida.',
      );
    }
  }

  Future<void> _delete(BuildContext context) async {
    final isConfirmed = await confirm(
      context,
      title: 'Excluir reclamação?',
      message: 'Apaga também os contatos e as provas. Não pode ser desfeito.',
      action: 'Excluir',
    );
    if (isConfirmed && context.mounted) {
      final router = GoRouter.of(context);
      await announce(
        context,
        viewModel.delete,
        viewModel.delete.execute(),
        success: 'Reclamação excluída.',
        onDone: (_) => router.go(Routes.complaints),
      );
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([viewModel.report, viewModel.delete]),
    builder: (context, _) {
      final isBusy = viewModel.report.isRunning || viewModel.delete.isRunning;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (complaint.isResolved)
            Sheet(
              children: [
                const Text('Reclamações resolvidas não podem ser alteradas.'),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: isBusy ? null : () => _reopen(context),
                  child: const Text('Reabrir'),
                ),
              ],
            )
          else ...[
            const SectionTitle('O que aconteceu depois?'),
            const SizedBox(height: 12),
            Sheet(
              padding: const EdgeInsets.symmetric(vertical: 4),
              children: _facts(context, isBusy: isBusy),
            ),
          ],
          const SizedBox(height: 20),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: context.colors.stampInk,
            ),
            onPressed: isBusy ? null : () => _delete(context),
            child: const Text('Excluir reclamação'),
          ),
        ],
      );
    },
  );

  List<Widget> _facts(BuildContext context, {required bool isBusy}) {
    Widget fact(IconData icon, String title, VoidCallback onTap) => ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      enabled: !isBusy,
      onTap: onTap,
    );
    Widget dated(
      IconData icon,
      String title, {
      required String dateLabel,
      required String success,
      required ComplaintFact Function(DateTime at) factAt,
      String? note,
    }) => fact(
      icon,
      title,
      () => showFormSheet(
        context,
        title: title,
        builder: (_) => DatedFactForm(
          viewModel: viewModel,
          dateLabel: dateLabel,
          success: success,
          factAt: factAt,
          note: note,
        ),
      ),
    );

    final hasOpenRequest =
        complaint.historyRequestedAt != null &&
        complaint.historyReceivedAt == null;
    return [
      fact(
        Icons.mark_chat_read_outlined,
        'A empresa respondeu',
        () => showFormSheet(
          context,
          title: 'A empresa respondeu',
          builder: (_) => AnswerForm(viewModel: viewModel),
        ),
      ),
      if (complaint.category.disputesCharge)
        dated(
          Icons.pause_circle_outline,
          'A cobrança foi suspensa',
          dateLabel: 'Data da suspensão',
          success: 'Suspensão registrada.',
          factAt: ChargeSuspended.new,
        ),
      dated(
        Icons.history,
        'Pedi o histórico do atendimento',
        dateLabel: 'Data do pedido',
        success: 'Pedido registrado.',
        factAt: HistoryRequested.new,
        note: complaint.historyRequestedAt == null
            ? null
            : 'Um novo pedido reinicia o prazo de envio.',
      ),
      if (hasOpenRequest)
        dated(
          Icons.inventory_2_outlined,
          'Recebi o histórico',
          dateLabel: 'Data do recebimento',
          success: 'Recebimento registrado.',
          factAt: HistoryReceived.new,
        ),
      fact(
        Icons.check_circle_outline,
        'O problema foi resolvido',
        () => _resolve(context),
      ),
    ];
  }
}
