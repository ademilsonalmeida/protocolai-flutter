import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:protocolai/utils/app_failure.dart';
import 'package:protocolai/utils/command.dart';
import 'package:protocolai/utils/result.dart';

void main() {
  test('ignora uma segunda execução enquanto a primeira não termina', () async {
    final gate = Completer<Result<int>>();
    var runs = 0;
    final command = Command0<int>(() {
      runs++;
      return gate.future;
    });

    final first = command.execute();
    await command.execute();
    expect(command.isRunning, isTrue);
    gate.complete(const Ok(7));
    await first;

    expect(runs, 1);
    expect(command.isRunning, isFalse);
    expect((command.result! as Ok<int>).value, 7);
  });

  test('uma exceção vira falha inesperada', () async {
    final command = Command1<void, String>(
      (text) => throw FormatException(text),
    );

    await command.execute('x');

    expect(command.failure, isA<UnexpectedFailure>());
  });

  test('terminar depois do descarte não avisa ninguém', () async {
    final gate = Completer<Result<void>>();
    final command = Command0<void>(() => gate.future);

    final execution = command.execute();
    command.dispose();
    gate.complete(const Ok(null));

    await expectLater(execution, completes);
  });
}
