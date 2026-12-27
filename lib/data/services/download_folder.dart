import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Pasta temporária dos arquivos baixados para compartilhar.
class DownloadFolder {
  const DownloadFolder([this._parent = getTemporaryDirectory]);

  final Future<Directory> Function() _parent;

  /// Arquivo vazio, em pasta própria, com o nome que a pessoa vai ver.
  ///
  /// O nome veio de um envio, por isso só o último segmento é aproveitado.
  Future<File> create(String fileName) async {
    final folder = await _folder();
    await folder.create(recursive: true);
    final own = await folder.createTemp();
    return File(p.join(own.path, safeFileName(fileName)));
  }

  Future<void> clear() async {
    final folder = await _folder();
    if (folder.existsSync()) {
      await folder.delete(recursive: true);
    }
  }

  Future<Directory> _folder() async =>
      Directory(p.join((await _parent()).path, 'downloads'));
}

/// `../../x.pdf` vira `x.pdf`.
String safeFileName(String name) {
  final last = name.split(RegExp(r'[/\\]')).last;
  final clean = last.replaceAll(RegExp(r'[\x00-\x1f:]'), '').trim();
  return clean.isEmpty || clean == '.' || clean == '..' ? 'arquivo' : clean;
}
