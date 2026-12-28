import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:protocolai/routing/routes.dart';
import 'package:protocolai/ui/core/app_theme.dart';
import 'package:protocolai/ui/core/band.dart';
import 'package:protocolai/ui/core/field_border.dart';
import 'package:protocolai/ui/core/forms/fields.dart';
import 'package:protocolai/ui/core/sheet.dart';

import '../../testing/test_app.dart';

void main() {
  for (final (brightness, colors) in const [
    (Brightness.light, AppColors.light),
    (Brightness.dark, AppColors.dark),
  ]) {
    testWidgets('a faixa superior é verde em ${brightness.name}', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearAllTestValues);

      await TestApp(tester).open(Routes.deadlines, isSignedIn: true);

      final bar = find.byType(BandAppBar);
      expect(
        find.descendant(of: bar, matching: find.byType(Band)),
        paints
          ..circle(color: colors.bubble)
          ..circle(color: colors.bubble)
          ..circle(color: colors.bubble),
      );
      final title = tester.renderObject<RenderParagraph>(
        find.descendant(of: bar, matching: find.text('Prazos')),
      );
      expect(title.text.style?.color, colors.onBand);
    });
  }

  testWidgets('o rótulo fica dentro da caixa, acima do valor', (tester) async {
    await TestApp(tester).open(Routes.login, isSignedIn: false);

    final field = find.widgetWithText(TextFormField, 'E-mail');
    final box = tester.getRect(field);
    final label = tester.getRect(
      find.descendant(of: field, matching: find.text('E-mail')),
    );
    final value = tester.getRect(
      find.descendant(of: field, matching: find.byType(EditableText)),
    );

    expect(label.top, greaterThan(box.top + 4));
    expect(label.bottom, lessThanOrEqualTo(value.top + 1));
    expect(value.bottom, lessThan(box.bottom));
  });

  testWidgets('a opção escolhida cabe em uma linha do campo', (tester) async {
    const longText = 'Telefonia, internet, energia, plano de saúde ou aviação';
    await tester.pumpWidget(
      MaterialApp(
        theme: buildTheme(Brightness.light),
        home: Scaffold(
          body: SizedBox(
            width: 320,
            child: ChoiceField(
              label: 'Setor',
              icon: Icons.account_balance_outlined,
              options: const {1: longText},
              initialValue: 1,
              onChanged: (_) {},
              missingMessage: 'Escolha o setor.',
            ),
          ),
        ),
      ),
    );

    final selected = tester.renderObject<RenderParagraph>(
      find.text(longText).hitTestable(),
    );
    expect(selected.didExceedMaxLines, isTrue);
    expect(selected.text.style?.fontWeight, isNot(FontWeight.w700));
  });

  test('o contorno do campo continua sem vão entre dois estados', () {
    const enabled = FieldBorder();
    const focused = FieldBorder(borderSide: BorderSide(width: 3));

    final between = ShapeBorder.lerp(enabled, focused, 0.5);

    expect(between, const FieldBorder(borderSide: BorderSide(width: 2)));
  });

  for (final (name, initial) in const [
    ('operadora', 'O'),
    (' água', 'Á'),
    ('👩‍⚖️ Advocacia', '👩‍⚖️'),
    ('', ''),
  ]) {
    testWidgets('a inicial de "$name" é "$initial"', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildTheme(Brightness.light),
          home: InitialTile(name),
        ),
      );

      expect(find.text(initial), findsOneWidget);
    });
  }
}
