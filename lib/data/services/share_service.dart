import 'dart:io';
import 'dart:ui';

import 'package:share_plus/share_plus.dart';

/// Folha de compartilhamento do sistema.
abstract interface class ShareService {
  /// [origin] posiciona a folha no iPad.
  Future<void> share(File file, Rect origin);
}

class SystemShareService implements ShareService {
  const SystemShareService();

  @override
  Future<void> share(File file, Rect origin) => SharePlus.instance.share(
    ShareParams(files: [XFile(file.path)], sharePositionOrigin: origin),
  );
}
