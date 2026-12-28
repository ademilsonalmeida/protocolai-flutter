import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';

/// Marca do aplicativo: o recibo conferido e o nome.
class Brand extends StatelessWidget {
  const Brand({super.key, this.color});

  /// Cor do nome. Sem ela, usa a do texto comum.
  final Color? color;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 10,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      const CustomPaint(painter: _MarkPainter(), size: Size.square(36)),
      Text(
        'Protocolaí',
        style: context.texts.titleLarge?.copyWith(color: color),
      ),
    ],
  );
}

/// O mesmo desenho do ícone do aplicativo, em uma grade de 32.
class _MarkPainter extends CustomPainter {
  const _MarkPainter();

  static const _background = Color(0xFF23A66B);
  static const _check = Color(0xFF147D4C);
  static const _receipt = [
    Offset(9, 6),
    Offset(23, 6),
    Offset(23, 26),
    Offset(20.7, 24.4),
    Offset(18.3, 26),
    Offset(16, 24.4),
    Offset(13.7, 26),
    Offset(11.3, 24.4),
    Offset(9, 26),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final check = Path()
      ..moveTo(12.5, 14.5)
      ..lineTo(15, 17)
      ..lineTo(19.8, 12);
    canvas
      ..scale(size.width / 32)
      ..drawRRect(
        RRect.fromRectAndRadius(
          Offset.zero & const Size.square(32),
          const Radius.circular(6),
        ),
        Paint()..color = _background,
      )
      ..drawPath(
        Path()..addPolygon(_receipt, true),
        Paint()..color = const Color(0xFFFFFFFF),
      )
      ..drawPath(
        check,
        Paint()
          ..color = _check
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) => false;
}
