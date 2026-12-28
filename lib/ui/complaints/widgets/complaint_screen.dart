import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/brasilia_time.dart';
import '../../../domain/models/complaint.dart';
import '../../../domain/models/local_records.dart';
import '../../../routing/routes.dart';
import '../../contacts/widgets/contact_section.dart';
import '../../core/app_theme.dart';
import '../../core/band.dart';
import '../../core/confirm.dart';
import '../../core/deadline_card.dart';
import '../../core/feedback.dart';
import '../../core/labels.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';
import '../../evidences/widgets/evidence_section.dart';
import '../view_models/complaint_view_model.dart';
import 'complaint_actions.dart';
import 'complaint_tags.dart';

class ComplaintScreen extends StatelessWidget {
  const ComplaintScreen({super.key, required this.viewModel});

  final ComplaintViewModel viewModel;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([viewModel, viewModel.refresh]),
    builder: (context, _) {
      final details = viewModel.details;
      return Scaffold(
        appBar: BandAppBar(
          title: 'Reclamação',
          actions: [
            if (details?.sent case final sent? when !sent.isResolved)
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: context.colors.onBand,
                ),
                onPressed: () => context.push(Routes.editComplaint(sent.id)),
                child: const Text('Editar'),
              ),
          ],
        ),
        body: PageBody(
          onRefresh: viewModel.refresh.execute,
          children: [
            RefreshNotice(viewModel.refresh.failure),
            ...switch (details) {
              ComplaintDetails(:final sent?) => _sent(sent, details),
              ComplaintDetails(:final pending?) => _pending(
                context,
                pending,
                details,
              ),
              _ when viewModel.refresh.isRunning => const [LoadingView()],
              _ => const [Text('Esta reclamação não está neste aparelho.')],
            },
          ],
        ),
      );
    },
  );

  List<Widget> _sent(Complaint complaint, ComplaintDetails details) => [
    _Subject(complaint.subject),
    _Summary(
      tag: ComplaintStatusTag(complaint.status),
      description: complaint.description,
      facts: _factsOf(complaint),
    ),
    const SizedBox(height: 28),
    _DeadlineSection(complaint: complaint, now: viewModel.now()),
    const SizedBox(height: 28),
    ContactSection(viewModel: viewModel, details: details),
    const SizedBox(height: 28),
    EvidenceSection(viewModel: viewModel, complaint: complaint),
    const SizedBox(height: 28),
    ComplaintActions(viewModel: viewModel, complaint: complaint),
  ];

  List<Widget> _pending(
    BuildContext context,
    PendingComplaint pending,
    ComplaintDetails details,
  ) => [
    _Subject(pending.draft.subject),
    if (pending.rejection case final rejection?)
      RejectionPanel(
        rejection: rejection,
        onCorrect: () => context.push(Routes.editComplaint(pending.id)),
        onDiscard: () => _discard(context, pending.id),
      )
    else
      const Text('Os prazos aparecem depois do envio.'),
    const SizedBox(height: 20),
    _Summary(
      tag: PendingTag(rejection: pending.rejection),
      description: pending.draft.description,
      facts: {
        'Empresa': pending.draft.companyName,
        'Setor': sectorLabels[pending.draft.sector],
        'Tipo': categoryLabels[pending.draft.category],
        'Reclamação feita em': formatDateTime(pending.draft.registeredAt),
      },
    ),
    const SizedBox(height: 28),
    ContactSection(viewModel: viewModel, details: details),
  ];

  Future<void> _discard(BuildContext context, String id) async {
    final isConfirmed = await confirm(
      context,
      title: 'Descartar reclamação?',
      message: 'Ela e os contatos dela serão apagados deste aparelho.',
      action: 'Descartar',
    );
    if (isConfirmed && context.mounted) {
      await announce(
        context,
        viewModel.discard,
        viewModel.discard.execute(id),
        success: 'Reclamação descartada.',
        onDone: (_) => context.pop(),
      );
    }
  }

  static Map<String, String?> _factsOf(Complaint complaint) {
    String? date(DateTime? instant) =>
        instant == null ? null : formatDateTime(instant);

    return {
      'Empresa': complaint.companyName,
      'Setor': sectorLabels[complaint.sector],
      'Tipo': categoryLabels[complaint.category],
      'Reclamação feita em': date(complaint.registeredAt),
      'Resposta em': date(complaint.answeredAt),
      'Resposta da empresa': complaint.answerSummary,
      'Cobrança suspensa em': date(complaint.chargeSuspendedAt),
      'Histórico pedido em': date(complaint.historyRequestedAt),
      'Histórico recebido em': date(complaint.historyReceivedAt),
      'Resolvida em': date(complaint.resolvedAt),
    };
  }
}

class _Subject extends StatelessWidget {
  const _Subject(this.subject);

  final String subject;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Semantics(
      header: true,
      child: Text(
        subject,
        style: context.texts.headlineSmall?.copyWith(
          color: context.colors.penStrong,
        ),
      ),
    ),
  );
}

class _Summary extends StatelessWidget {
  const _Summary({
    required this.tag,
    required this.description,
    required this.facts,
  });

  final Widget tag;
  final String description;
  final Map<String, String?> facts;

  @override
  Widget build(BuildContext context) => Sheet(
    children: [
      Align(alignment: Alignment.centerLeft, child: tag),
      const SizedBox(height: 12),
      Text(description),
      const SheetDivider(),
      FactList(facts),
    ],
  );
}

class _DeadlineSection extends StatelessWidget {
  const _DeadlineSection({required this.complaint, required this.now});

  final Complaint complaint;
  final DateTime now;

  String? _contactOf(Deadline deadline) {
    final contact = complaint.contacts
        .where((contact) => contact.id == deadline.contactId)
        .firstOrNull;
    return contact == null
        ? null
        : 'Contato de ${formatDateTime(contact.occurredAt)}';
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SectionTitle('Prazos'),
      const SizedBox(height: 12),
      if (complaint.isCoveredByDecree)
        for (final deadline in complaint.deadlines)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: DeadlineCard(
              deadline: deadline,
              now: now,
              subject: _contactOf(deadline),
            ),
          )
      else
        Text(
          'O decreto do SAC não cobre o setor ou a data desta reclamação, por '
          'isso não há prazo legal calculado. O registro e o dossiê funcionam '
          'normalmente.',
          style: TextStyle(color: context.colors.muted),
        ),
    ],
  );
}
