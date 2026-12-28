import 'package:material_ui/material_ui.dart';

import 'band.dart';
import 'field_border.dart';

const monospace = 'Atkinson Hyperlegible Mono';

/// Cores do Protocolaí. Os nomes e os valores são os mesmos dos clientes web e
/// MAUI.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.desk,
    required this.sheet,
    required this.ink,
    required this.muted,
    required this.line,
    required this.edge,
    required this.pen,
    required this.penStrong,
    required this.onPen,
    required this.band,
    required this.onBand,
    required this.bubble,
    required this.mint,
    required this.canary,
    required this.canaryInk,
    required this.stamp,
    required this.stampInk,
    required this.stampSolid,
    required this.leaf,
    required this.leafInk,
  });

  static const light = AppColors(
    desk: Color(0xFFF9FFFC),
    sheet: Color(0xFFFFFFFF),
    ink: Color(0xFF2B3330),
    muted: Color(0xFF5A6660),
    line: Color(0xFFCFE5DA),
    edge: Color(0xFF73897E),
    pen: Color(0xFF147D4C),
    penStrong: Color(0xFF005831),
    onPen: Color(0xFFFFFFFF),
    band: Color(0xFF147D4C),
    onBand: Color(0xFFFFFFFF),
    bubble: Color(0xFF0F6A40),
    mint: Color(0xFFEAFAF2),
    canary: Color(0xFFFFF1C2),
    canaryInk: Color(0xFF5A4200),
    stamp: Color(0xFFFDEAE7),
    stampInk: Color(0xFFA3211A),
    stampSolid: Color(0xFFC0392B),
    leaf: Color(0xFFD8F3E4),
    leafInk: Color(0xFF005831),
  );

  static const dark = AppColors(
    desk: Color(0xFF0B1712),
    sheet: Color(0xFF13231B),
    ink: Color(0xFFE6F2EC),
    muted: Color(0xFFA6BBB0),
    line: Color(0xFF2B4337),
    edge: Color(0xFF6F8F80),
    pen: Color(0xFF5FD39D),
    penStrong: Color(0xFFA5ECC8),
    onPen: Color(0xFF06251A),
    band: Color(0xFF0F3D29),
    onBand: Color(0xFFFFFFFF),
    bubble: Color(0xFF17593C),
    mint: Color(0xFF183126),
    canary: Color(0xFF453A10),
    canaryInk: Color(0xFFFFE28F),
    stamp: Color(0xFF4A1C1A),
    stampInk: Color(0xFFFFACA4),
    stampSolid: Color(0xFFFF9D94),
    leaf: Color(0xFF164330),
    leafInk: Color(0xFF8FE3BB),
  );

  final Color desk;
  final Color sheet;
  final Color ink;
  final Color muted;
  final Color line;
  final Color edge;
  final Color pen;
  final Color penStrong;
  final Color onPen;
  final Color band;
  final Color onBand;
  final Color bubble;
  final Color mint;
  final Color canary;
  final Color canaryInk;
  final Color stamp;
  final Color stampInk;
  final Color stampSolid;
  final Color leaf;
  final Color leafInk;

  @override
  AppColors copyWith() => this;

  // As duas paletas são fixas; a troca de tema não passa por cores
  // intermediárias.
  @override
  AppColors lerp(AppColors? other, double t) => t < 0.5 ? this : other ?? this;
}

extension AppThemeContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;

  TextTheme get texts => Theme.of(this).textTheme;
}

ThemeData buildTheme(Brightness brightness) {
  final colors = brightness == Brightness.light
      ? AppColors.light
      : AppColors.dark;
  final scheme = ColorScheme(
    brightness: brightness,
    primary: colors.pen,
    onPrimary: colors.onPen,
    secondary: colors.pen,
    onSecondary: colors.onPen,
    secondaryContainer: colors.mint,
    onSecondaryContainer: colors.penStrong,
    error: colors.stampInk,
    onError: colors.sheet,
    surface: colors.sheet,
    onSurface: colors.ink,
    onSurfaceVariant: colors.muted,
    outline: colors.edge,
    outlineVariant: colors.line,
    surfaceContainer: colors.sheet,
    surfaceContainerHigh: colors.sheet,
    surfaceContainerHighest: colors.line,
    inverseSurface: colors.ink,
    onInverseSurface: colors.sheet,
  );
  final base = ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: colors.desk,
    fontFamily: 'Inter',
  );
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(6));
  const buttonSize = Size(64, 48);
  // Parte do tema para manter a família: o botão não a herda do ambiente.
  final buttonText = base.textTheme.labelLarge?.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  return base.copyWith(
    extensions: [colors],
    textTheme: _textTheme(base.textTheme),
    appBarTheme: AppBarTheme(
      backgroundColor: colors.band,
      foregroundColor: colors.onBand,
      scrolledUnderElevation: 0,
      systemOverlayStyle: bandOverlayStyle,
    ),
    dividerTheme: DividerThemeData(color: colors.line, space: 1),
    navigationBarTheme: _navigationBarTheme(colors, base.textTheme),
    listTileTheme: ListTileThemeData(iconColor: colors.pen),
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.sheet,
      prefixIconColor: colors.muted,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      border: FieldBorder(borderSide: BorderSide(color: colors.edge)),
      enabledBorder: FieldBorder(borderSide: BorderSide(color: colors.edge)),
      focusedBorder: FieldBorder(
        borderSide: BorderSide(color: colors.pen, width: 2),
      ),
      errorBorder: FieldBorder(borderSide: BorderSide(color: colors.stampInk)),
      focusedErrorBorder: FieldBorder(
        borderSide: BorderSide(color: colors.stampInk, width: 2),
      ),
      errorMaxLines: 4,
      helperMaxLines: 4,
      hintMaxLines: 2,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: buttonSize,
        shape: shape,
        textStyle: buttonText,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: buttonSize,
        shape: shape,
        side: BorderSide(color: colors.pen),
        textStyle: buttonText,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: buttonSize,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        shape: shape,
        textStyle: buttonText,
      ),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}

/// A aba ativa se destaca pela cor e pelo peso, sem indicador preenchido.
NavigationBarThemeData _navigationBarTheme(AppColors colors, TextTheme texts) {
  Color colorOf(Set<WidgetState> states) =>
      states.contains(WidgetState.selected) ? colors.pen : colors.muted;
  return NavigationBarThemeData(
    backgroundColor: colors.sheet,
    indicatorColor: Colors.transparent,
    iconTheme: WidgetStateProperty.resolveWith(
      (states) => IconThemeData(color: colorOf(states)),
    ),
    labelTextStyle: WidgetStateProperty.resolveWith(
      (states) => texts.labelMedium?.copyWith(
        color: colorOf(states),
        fontWeight: states.contains(WidgetState.selected)
            ? FontWeight.w700
            : FontWeight.w500,
      ),
    ),
  );
}

// O espaçamento padrão do Material foi pensado para a Roboto; a Inter já é mais
// aberta.
TextTheme _textTheme(TextTheme base) => base.copyWith(
  displaySmall: base.displaySmall?.copyWith(
    fontWeight: FontWeight.w700,
    height: 1.15,
  ),
  headlineSmall: base.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
  titleLarge: base.titleLarge?.copyWith(fontWeight: FontWeight.w700),
  titleMedium: base.titleMedium?.copyWith(
    fontWeight: FontWeight.w700,
    fontSize: 18,
  ),
  bodyLarge: base.bodyLarge?.copyWith(
    fontSize: 17,
    height: 1.4,
    letterSpacing: 0,
  ),
  bodyMedium: base.bodyMedium?.copyWith(
    fontSize: 16,
    height: 1.4,
    letterSpacing: 0,
  ),
  bodySmall: base.bodySmall?.copyWith(
    fontSize: 14,
    height: 1.4,
    letterSpacing: 0,
  ),
);
