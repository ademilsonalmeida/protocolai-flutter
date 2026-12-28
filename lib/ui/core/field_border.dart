import 'package:material_ui/material_ui.dart';

/// Contorno arredondado com o rótulo dentro da caixa.
///
/// No Material, uma borda de contorno coloca o rótulo sobre a linha e abre um
/// vão nela. Com [isOutline] falso, o rótulo fica acima do valor, dentro da
/// caixa, e a linha é desenhada inteira.
class FieldBorder extends OutlineInputBorder {
  const FieldBorder({
    super.borderSide,
    super.borderRadius = const BorderRadius.all(Radius.circular(6)),
  });

  @override
  bool get isOutline => false;

  @override
  FieldBorder copyWith({
    BorderSide? borderSide,
    BorderRadius? borderRadius,
    double? gapPadding,
  }) => FieldBorder(
    borderSide: borderSide ?? this.borderSide,
    borderRadius: borderRadius ?? this.borderRadius,
  );

  @override
  FieldBorder scale(double t) => FieldBorder(
    borderSide: borderSide.scale(t),
    borderRadius: borderRadius * t,
  );

  @override
  ShapeBorder? lerpFrom(ShapeBorder? a, double t) =>
      a is FieldBorder ? _between(a, this, t) : super.lerpFrom(a, t);

  @override
  ShapeBorder? lerpTo(ShapeBorder? b, double t) =>
      b is FieldBorder ? _between(this, b, t) : super.lerpTo(b, t);

  static FieldBorder _between(FieldBorder a, FieldBorder b, double t) =>
      FieldBorder(
        borderSide: BorderSide.lerp(a.borderSide, b.borderSide, t),
        borderRadius: BorderRadius.lerp(a.borderRadius, b.borderRadius, t)!,
      );

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    double? gapStart,
    double gapExtent = 0,
    double gapPercentage = 0,
    TextDirection? textDirection,
  }) => super.paint(canvas, rect, textDirection: textDirection);
}
