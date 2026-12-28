import 'package:material_ui/material_ui.dart';

/// Conteúdo rolável com margens e largura de leitura confortável.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.children, this.onRefresh})
    : _isLazy = false;

  /// Para listas longas: monta só o que está visível. Não serve para
  /// formulários, porque um campo fora da tela perderia o conteúdo.
  const PageBody.lazy({super.key, required this.children, this.onRefresh})
    : _isLazy = true;

  static const _maxWidth = 640.0;

  final List<Widget> children;

  /// Quando informado, puxar para baixo atualiza a tela.
  final Future<void> Function()? onRefresh;

  final bool _isLazy;

  @override
  Widget build(BuildContext context) {
    final body = SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final spare = constraints.maxWidth - _maxWidth;
          final side = spare > 32 ? spare / 2 : 16.0;
          return _buildScrollable(EdgeInsets.fromLTRB(side, 16, side, 32));
        },
      ),
    );
    return switch (onRefresh) {
      null => body,
      final onRefresh => RefreshIndicator(onRefresh: onRefresh, child: body),
    };
  }

  Widget _buildScrollable(EdgeInsets padding) => _isLazy
      ? ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: padding,
          children: children,
        )
      : SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        );
}

/// Título de seção, reconhecido como cabeçalho pelo leitor de tela.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(text, style: Theme.of(context).textTheme.titleLarge),
  );
}

/// Pares de rótulo e valor; valores nulos não aparecem.
class FactList extends StatelessWidget {
  const FactList(this.facts, {super.key});

  final Map<String, String?> facts;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final MapEntry(:key, :value) in facts.entries)
          if (value != null)
            MergeSemantics(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      key,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(value),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}
