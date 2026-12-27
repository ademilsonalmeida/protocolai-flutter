import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocolai/domain/brasilia_time.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await initializeBrasiliaTime();
  // Com as fontes reais, os testes de estouro medem o texto de verdade.
  for (final (family, file) in const [
    ('Atkinson Hyperlegible Next', 'AtkinsonHyperlegibleNext'),
    ('Atkinson Hyperlegible Mono', 'AtkinsonHyperlegibleMono'),
  ]) {
    final font = rootBundle.load('assets/fonts/$file.ttf');
    await (FontLoader(family)..addFont(font)).load();
  }
  await testMain();
}
