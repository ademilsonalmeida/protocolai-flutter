import 'package:flutter/foundation.dart';

const _localHosts = {'localhost', '127.0.0.1', '10.0.2.2'};

/// Endereço da API, informado com `--dart-define=API_URL=https://...`.
///
/// Só um build de desenvolvimento tem endereço padrão: o emulador Android
/// enxerga o computador em `10.0.2.2`.
Uri resolveApiUrl(
  String configured, {
  required bool isRelease,
  required TargetPlatform platform,
}) {
  if (configured.isEmpty && !isRelease) {
    final host = platform == TargetPlatform.android ? '10.0.2.2' : 'localhost';
    return Uri(scheme: 'http', host: host, port: 8080);
  }

  final url = Uri.tryParse(configured);
  final isSecure = url?.scheme == 'https' && url!.host.isNotEmpty;
  final isLocal = url?.scheme == 'http' && _localHosts.contains(url!.host);
  if (url == null || !(isSecure || isLocal)) {
    throw ArgumentError.value(
      configured,
      'API_URL',
      'Informe um endereço https:// completo; http:// só é aceito em localhost',
    );
  }

  return url;
}
