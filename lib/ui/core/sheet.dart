import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';

/// Folha com borda, base dos cartões do aplicativo.
class Sheet extends StatelessWidget {
  const Sheet({
    super.key,
    required this.children,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  final List<Widget> children;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: context.colors.sheet,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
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

/// Começo de um cartão: quadro com ícone ou inicial e, ao lado, o conteúdo.
class SheetHeader extends StatelessWidget {
  const SheetHeader({super.key, required this.leading, required this.children});

  final Widget leading;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 12,
    children: [
      leading,
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    ],
  );
}

/// Linha que separa o rodapé de um cartão.
class SheetDivider extends StatelessWidget {
  const SheetDivider({super.key});

  @override
  Widget build(BuildContext context) => const Divider(height: 25);
}

/// Ícone decorativo em um quadro menta.
class IconTile extends StatelessWidget {
  const IconTile(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) =>
      _Tile(child: Icon(icon, color: context.colors.pen));
}

/// Inicial de uma pessoa ou empresa, no lugar de uma foto ou logotipo.
class InitialTile extends StatelessWidget {
  const InitialTile(this.name, {super.key});

  final String name;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: _Tile(
      child: Text(
        // Por caractere visível: um emoji não é cortado ao meio.
        name.trim().characters.take(1).toUpperCase().string,
        textScaler: TextScaler.noScaling,
        style: context.texts.titleMedium?.copyWith(
          color: context.colors.penStrong,
        ),
      ),
    ),
  );
}

class _Tile extends StatelessWidget {
  const _Tile({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: 44,
    height: 44,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: context.colors.mint,
      borderRadius: BorderRadius.circular(8),
    ),
    child: child,
  );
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(6),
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: background,
            border: Border(left: BorderSide(color: foreground, width: 4)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Icon(tone.icon, color: foreground),
              Expanded(
                child: Text(message, style: TextStyle(color: foreground)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension on Tone {
  IconData get icon => switch (this) {
    Tone.neutral => Icons.info_outline,
    Tone.attention => Icons.warning_amber,
    Tone.danger => Icons.error_outline,
    Tone.success => Icons.check_circle_outline,
  };

  (Color background, Color foreground) colorsOf(AppColors colors) =>
      switch (this) {
        Tone.neutral => (colors.mint, colors.penStrong),
        Tone.attention => (colors.canary, colors.canaryInk),
        Tone.danger => (colors.stamp, colors.stampInk),
        Tone.success => (colors.leaf, colors.leafInk),
      };
}
