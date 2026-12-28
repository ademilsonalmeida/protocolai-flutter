import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';

/// Barra de status transparente com ícones claros, para ficar sobre a faixa.
const bandOverlayStyle = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarBrightness: Brightness.dark,
  statusBarIconBrightness: Brightness.light,
);

/// Barra superior verde das telas internas.
class BandAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BandAppBar({super.key, required this.title, this.actions});

  final String title;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) =>
      AppBar(title: Text(title), actions: actions, flexibleSpace: const Band());
}

/// Faixa verde com círculos decorativos.
class Band extends StatelessWidget {
  const Band({super.key, this.hasTopBubble = true});

  /// Falso quando a faixa começa abaixo da barra de status, que cortaria o
  /// círculo do alto.
  final bool hasTopBubble;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _BandPainter(
      band: context.colors.band,
      bubble: context.colors.bubble,
      hasTopBubble: hasTopBubble,
    ),
    size: Size.infinite,
  );
}

class _BandPainter extends CustomPainter {
  const _BandPainter({
    required this.band,
    required this.bubble,
    required this.hasTopBubble,
  });

  final Color band;
  final Color bubble;
  final bool hasTopBubble;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = bubble;
    canvas
      ..clipRect(Offset.zero & size)
      ..drawColor(band, BlendMode.src)
      ..drawCircle(Offset(size.width * 0.08, size.height + 16), 48, paint)
      ..drawCircle(Offset(size.width * 0.94, size.height + 8), 64, paint);
    if (hasTopBubble) {
      canvas.drawCircle(Offset(size.width * 0.46, -20), 40, paint);
    }
  }

  @override
  bool shouldRepaint(_BandPainter oldDelegate) =>
      band != oldDelegate.band ||
      bubble != oldDelegate.bubble ||
      hasTopBubble != oldDelegate.hasTopBubble;
}
