/// Arquivo escolhido no aparelho. No Android ele pode não ter um caminho em
/// disco, por isso o conteúdo só é acessível como fluxo.
class LocalFile {
  const LocalFile({
    required this.name,
    required this.length,
    required this.open,
  });

  final String name;
  final int length;
  final Stream<List<int>> Function() open;
}
