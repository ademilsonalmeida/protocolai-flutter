import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';

/// Filtro de escolha única que quebra linha quando o texto cresce.
class ChoiceBar<T> extends StatelessWidget {
  const ChoiceBar({
    super.key,
    required this.label,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final Map<T, String> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    container: true,
    explicitChildNodes: true,
    child: Wrap(
      spacing: 8,
      children: [
        for (final MapEntry(:key, :value) in options.entries)
          _Choice(
            label: value,
            isSelected: key == selected,
            onSelected: () => onSelected(key),
          ),
      ],
    ),
  );
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => ChoiceChip(
    label: Text(label),
    selected: isSelected,
    onSelected: (_) => onSelected(),
    showCheckmark: false,
    backgroundColor: context.colors.mint,
    selectedColor: context.colors.pen,
    side: BorderSide.none,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
    labelStyle: context.texts.bodySmall?.copyWith(
      color: isSelected ? context.colors.onPen : context.colors.ink,
      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
    ),
  );
}
