import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';

/// Folha branca com borda, base dos cartões do aplicativo.
class Sheet extends StatelessWidget {
  const Sheet({
    super.key,
    required this.children,
    this.padding = const EdgeInsets.all(20),
    this.onTap,
  });

  final List<Widget> children;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: context.colors.sheet,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(6),
      side: BorderSide(color: context.colors.line),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    ),
  );
}

/// Picote entre o canhoto e a folha.
class Perforation extends StatelessWidget {
  const Perforation({super.key});

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _PerforationPainter(context.colors.edge),
    size: const Size.fromHeight(1),
  );
}

class _PerforationPainter extends CustomPainter {
  const _PerforationPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    for (var x = 0.0; x < size.width; x += 10) {
      canvas.drawRect(Rect.fromLTWH(x, 0, 5.5, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(_PerforationPainter oldDelegate) =>
      color != oldDelegate.color;
}

enum Tone { neutral, attention, danger, success }

/// Etiqueta curta de situação.
class StatusTag extends StatelessWidget {
  const StatusTag(this.label, {super.key, this.tone = Tone.neutral});

  final String label;
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = tone.colorsOf(context.colors);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(3),
        border: tone == Tone.neutral
            ? Border.all(color: context.colors.edge)
            : null,
      ),
      child: Text(
        label,
        style: context.texts.bodySmall?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Aviso dentro da tela, anunciado pelo leitor de tela quando aparece.
class Notice extends StatelessWidget {
  const Notice(this.message, {super.key, this.tone = Tone.attention});

  final String message;
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = tone.colorsOf(context.colors);
    return Semantics(
      liveRegion: true,
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Text(message, style: TextStyle(color: foreground)),
        ),
      ),
    );
  }
}

extension on Tone {
  (Color background, Color foreground) colorsOf(AppColors colors) =>
      switch (this) {
        Tone.neutral => (colors.sheet, colors.ink),
        Tone.attention => (colors.canary, colors.canaryInk),
        Tone.danger => (colors.stamp, colors.stampInk),
        Tone.success => (colors.leaf, colors.leafInk),
      };
}
