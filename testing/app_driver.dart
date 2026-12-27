import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Gestos de uma pessoa usando o aplicativo, para testes de tela e de ponta a
/// ponta.
class AppDriver {
  AppDriver(this.tester);

  final WidgetTester tester;

  Future<void> tap(String text) => tapOn(find.text(text).last);

  /// Um aviso flutuante pode cobrir o alvo por alguns segundos. Espera ele sair,
  /// como uma pessoa faria.
  Future<void> tapOn(Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await waitFor(finder.hitTestable());
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> fill(String label, String text) async {
    final field = find.widgetWithText(TextFormField, label);
    await tester.ensureVisible(field);
    await tester.enterText(field, text);
    await tester.pumpAndSettle();
  }

  Future<void> choose(String label, String option) async {
    await tapOn(
      find.ancestor(
        of: find.text(label),
        matching: find.byWidgetPredicate((w) => w is DropdownButtonFormField),
      ),
    );
    await tester.tap(find.text(option).last);
    await tester.pumpAndSettle();
  }

  /// Aceita a data e a hora atuais nos seletores do sistema.
  Future<void> pickNow(String label) async {
    await tapOn(find.text(label));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
  }

  /// Espera algo que depende da rede ou do banco aparecer.
  ///
  /// `find.text` também encontra o que foi digitado em um campo. Depois de
  /// enviar um formulário, espere por algo que só exista na tela seguinte.
  Future<void> waitFor(Finder finder, {int count = 1}) => waitUntil(
    () => finder.evaluate().length >= count,
    'Não apareceu: $finder',
  );

  Future<void> waitUntil(bool Function() isDone, String failure) async {
    const timeout = Duration(seconds: 20);
    final elapsed = Stopwatch()..start();
    while (!isDone()) {
      if (elapsed.elapsed > timeout) {
        fail('$failure (${timeout.inSeconds} s)');
      }
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
  }
}
