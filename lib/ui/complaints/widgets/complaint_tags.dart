import 'package:material_ui/material_ui.dart';

import '../../../domain/models/complaint.dart';
import '../../../utils/app_failure.dart';
import '../../core/labels.dart';
import '../../core/sheet.dart';

class ComplaintStatusTag extends StatelessWidget {
  const ComplaintStatusTag(this.status, {super.key});

  final ComplaintStatus status;

  @override
  Widget build(BuildContext context) => StatusTag(
    statusLabel(status),
    tone: switch (status) {
      ComplaintStatus.open => Tone.attention,
      ComplaintStatus.answered => Tone.neutral,
      ComplaintStatus.resolved => Tone.success,
    },
  );
}

/// Situação de um registro que ainda está só neste aparelho.
class PendingTag extends StatelessWidget {
  const PendingTag({super.key, required this.rejection});

  final ApiFailure? rejection;

  @override
  Widget build(BuildContext context) => rejection == null
      ? const StatusTag('Aguardando envio', tone: Tone.attention)
      : const StatusTag('Não foi enviada', tone: Tone.danger);
}

/// Motivo da recusa com as duas saídas possíveis.
class RejectionPanel extends StatelessWidget {
  const RejectionPanel({
    super.key,
    required this.rejection,
    required this.onCorrect,
    required this.onDiscard,
  });

  final ApiFailure rejection;
  final VoidCallback onCorrect;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Notice(rejection.details, tone: Tone.danger),
      const SizedBox(height: 8),
      Wrap(
        spacing: 12,
        runSpacing: 8,
        children: [
          OutlinedButton(onPressed: onCorrect, child: const Text('Corrigir')),
          TextButton(onPressed: onDiscard, child: const Text('Descartar')),
        ],
      ),
    ],
  );
}
