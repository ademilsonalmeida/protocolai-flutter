import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../domain/models/complaint.dart';
import 'app_theme.dart';
import 'labels.dart';
import 'sheet.dart';

/// Um prazo legal com situação, vencimento e base legal. O [subject] diz a que
/// ele se refere.
class DeadlineCard extends StatelessWidget {
  const DeadlineCard({
    super.key,
    required this.deadline,
    required this.now,
    this.subject,
    this.onTap,
  });

  final Deadline deadline;
  final DateTime now;
  final String? subject;
  final VoidCallback? onTap;

  // O fim da guarda de gravação não é um descumprimento da empresa.
  Tone get _tone => switch (deadline.status) {
    DeadlineStatus.overdue
        when deadline.kind == DeadlineKind.recordingRetention =>
      Tone.neutral,
    DeadlineStatus.onTrack => Tone.neutral,
    DeadlineStatus.dueSoon => Tone.attention,
    DeadlineStatus.overdue || DeadlineStatus.fulfilledLate => Tone.danger,
    DeadlineStatus.fulfilled => Tone.success,
  };

  @override
  Widget build(BuildContext context) => Sheet(
    onTap: onTap,
    children: [
      SheetHeader(
        leading: IconTile(deadlineIcon(deadline.kind)),
        children: [
          Text(deadlineLabel(deadline.kind), style: context.texts.titleMedium),
          if (subject case final subject?) Text(subject),
          const SizedBox(height: 8),
          StatusTag(deadlineStatusLabel(deadline), tone: _tone),
        ],
      ),
      if (deadline.status.isPending) ...[
        const SizedBox(height: 12),
        DeadlineRuler(deadline: deadline, now: now),
      ],
      const SheetDivider(),
      if (deadline.status.isPending) ...[
        _DueLine(describeDue(deadline, now)),
        const SizedBox(height: 4),
      ],
      Text(
        deadline.legalBasis,
        style: context.texts.bodySmall?.copyWith(color: context.colors.muted),
      ),
    ],
  );
}

class _DueLine extends StatelessWidget {
  const _DueLine(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      Icon(Icons.schedule, size: 20, color: context.colors.pen),
      Expanded(
        child: Text(
          text,
          style: context.texts.bodySmall?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
    ],
  );
}

/// Régua do início do prazo até hoje.
///
/// Até o vencimento ela termina no prazo; depois dele termina hoje, e o trecho
/// além do prazo mostra o atraso. Repete o que o texto diz, por isso não tem
/// descrição para o leitor de tela.
class DeadlineRuler extends StatelessWidget {
  const DeadlineRuler({super.key, required this.deadline, required this.now});

  final Deadline deadline;
  final DateTime now;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _RulerPainter(
      scale: RulerScale.of(deadline, now),
      colors: context.colors,
    ),
    size: const Size.fromHeight(16),
  );
}

/// Posições de hoje e do vencimento, de 0 a 1.
class RulerScale {
  const RulerScale({required this.today, required this.due});

  factory RulerScale.of(Deadline deadline, DateTime now) {
    final elapsed = now.difference(deadline.startsAt).inSeconds;
    final due = deadline.dueAt.difference(deadline.startsAt).inSeconds;
    final length = max(1, max(elapsed, due));
    return RulerScale(
      today: (elapsed / length).clamp(0, 1),
      due: (due / length).clamp(0, 1),
    );
  }

  final double today;
  final double due;

  bool get isLate => due < 1;
}

class _RulerPainter extends CustomPainter {
  const _RulerPainter({required this.scale, required this.colors});

  static const _thickness = 4.0;
  static const _markerRadius = 6.0;

  final RulerScale scale;
  final AppColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final middle = size.height / 2;
    final due = scale.due * size.width;
    final today = scale.today * size.width;
    void bar(double from, double to, Color color) => canvas.drawRect(
      Rect.fromLTRB(from, middle - _thickness / 2, to, middle + _thickness / 2),
      Paint()..color = color,
    );

    bar(0, size.width, colors.line);
    bar(0, min(today, due), colors.pen);
    if (scale.isLate) {
      bar(due, size.width, colors.stampSolid);
    }
    canvas.drawLine(
      Offset(due, 1),
      Offset(due, size.height - 1),
      Paint()
        ..color = colors.ink
        ..strokeWidth = 2,
    );
    canvas
      ..drawCircle(
        Offset(today, middle),
        _markerRadius + 2,
        Paint()..color = colors.sheet,
      )
      ..drawCircle(
        Offset(today, middle),
        _markerRadius,
        Paint()..color = scale.isLate ? colors.stampSolid : colors.pen,
      );
  }

  @override
  bool shouldRepaint(_RulerPainter oldDelegate) =>
      scale.today != oldDelegate.scale.today ||
      scale.due != oldDelegate.scale.due ||
      colors != oldDelegate.colors;
}
