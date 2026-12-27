import 'package:material_ui/material_ui.dart';

const monospace = 'Atkinson Hyperlegible Mono';

/// Cores do bloco de atendimento em vias: folha branca, via amarela e carimbo
/// vermelho. São as mesmas do cliente web.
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
    required this.onPen,
    required this.canary,
    required this.canaryInk,
    required this.stamp,
    required this.stampInk,
    required this.stampSolid,
    required this.leaf,
    required this.leafInk,
  });

  static const light = AppColors(
    desk: Color(0xFFEEF1F7),
    sheet: Color(0xFFFFFFFF),
    ink: Color(0xFF17203D),
    muted: Color(0xFF4F5A79),
    line: Color(0xFFCCD4E6),
    edge: Color(0xFF7482A6),
    pen: Color(0xFF1F47B4),
    onPen: Color(0xFFFFFFFF),
    canary: Color(0xFFFFEFAD),
    canaryInk: Color(0xFF5A4200),
    stamp: Color(0xFFFDE3E0),
    stampInk: Color(0xFFA3211A),
    stampSolid: Color(0xFFB3261E),
    leaf: Color(0xFFDBF2E5),
    leafInk: Color(0xFF125A3E),
  );

  static const dark = AppColors(
    desk: Color(0xFF0F1424),
    sheet: Color(0xFF182036),
    ink: Color(0xFFE8ECF8),
    muted: Color(0xFFA8B2CF),
    line: Color(0xFF35415F),
    edge: Color(0xFF7C8CB8),
    pen: Color(0xFFA3BBFF),
    onPen: Color(0xFF0F1424),
    canary: Color(0xFF453A10),
    canaryInk: Color(0xFFFFE28F),
    stamp: Color(0xFF4A1C1A),
    stampInk: Color(0xFFFFACA4),
    stampSolid: Color(0xFFFF9D94),
    leaf: Color(0xFF143B2B),
    leafInk: Color(0xFF8FE3BB),
  );

  final Color desk;
  final Color sheet;
  final Color ink;
  final Color muted;
  final Color line;
  final Color edge;
  final Color pen;
  final Color onPen;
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
    secondaryContainer: colors.canary,
    onSecondaryContainer: colors.canaryInk,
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
    fontFamily: 'Atkinson Hyperlegible Next',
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
      backgroundColor: colors.desk,
      foregroundColor: colors.ink,
      scrolledUnderElevation: 0,
    ),
    dividerTheme: DividerThemeData(color: colors.line, space: 1),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colors.sheet,
      indicatorColor: colors.canary,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.sheet,
      border: const OutlineInputBorder(),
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
        side: BorderSide(color: colors.edge),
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
  bodyLarge: base.bodyLarge?.copyWith(fontSize: 17, height: 1.4),
  bodyMedium: base.bodyMedium?.copyWith(fontSize: 16, height: 1.4),
  bodySmall: base.bodySmall?.copyWith(fontSize: 14, height: 1.4),
);
