import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:protocolai/routing/routes.dart';

import '../../testing/fake_api.dart';
import '../../testing/test_app.dart';

/// Toda tela, nos dois temas, em um aparelho estreito e com letra grande.
void main() {
  const id = 'complaint-1';
  final screens = <String, ({String path, bool isSignedIn})>{
    'apresentação': (path: Routes.landing, isSignedIn: false),
    'entrada': (path: Routes.login, isSignedIn: false),
    'cadastro': (path: Routes.registration, isSignedIn: false),
    'agenda': (path: Routes.deadlines, isSignedIn: true),
    'lista': (path: Routes.complaints, isSignedIn: true),
    'reclamação': (path: Routes.complaint(id), isSignedIn: true),
    'nova reclamação': (path: Routes.newComplaint, isSignedIn: true),
    'edição': (path: Routes.editComplaint(id), isSignedIn: true),
    'novo contato': (path: Routes.newContact(id), isSignedIn: true),
    'nova prova': (path: Routes.newEvidence(id), isSignedIn: true),
    'conta': (path: Routes.account, isSignedIn: true),
  };

  for (final MapEntry(key: name, value: screen) in screens.entries) {
    for (final brightness in Brightness.values) {
      testWidgets('$name em ${brightness.name}', (tester) async {
        final semantics = tester.ensureSemantics();
        _useNarrowDevice(tester, brightness, textScale: 1);
        final app = TestApp(tester);
        app.api.complaints.addAll(_complaints());

        await app.open(screen.path, isSignedIn: screen.isSignedIn);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        // A 1 pixel por ponto, a borda suavizada das letras pode pesar mais que
        // a cor do texto. Ampliar tudo por igual mede a cor de verdade.
        tester.view.physicalSize = _narrowDevice * 3;
        tester.platformDispatcher.textScaleFactorTestValue = 3;
        await tester.pumpAndSettle();
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }

    testWidgets('$name com letra a 200%', (tester) async {
      _useNarrowDevice(tester, Brightness.light, textScale: 2);
      final app = TestApp(tester);
      app.api.complaints.addAll(_complaints());

      await app.open(screen.path, isSignedIn: screen.isSignedIn);

      // Rolar monta o que está abaixo; um estouro falharia o teste.
      final scrollable = find.byType(Scrollable).hitTestable().first;
      await tester.fling(scrollable, const Offset(0, -6000), 6000);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}

const _narrowDevice = Size(360, 740);

void _useNarrowDevice(
  WidgetTester tester,
  Brightness brightness, {
  required double textScale,
}) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = _narrowDevice;
  tester.platformDispatcher
    ..platformBrightnessTestValue = brightness
    ..textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
}

List<Json> _complaints() {
  final overdue = DateTime.now().subtract(const Duration(days: 20));
  final full = complaintJson(registeredAt: overdue);
  (full['contacts']! as List<Json>).add(contactJson('contact-1'));
  (full['evidences']! as List<Json>).add(evidenceJson('evidence-1'));
  return [
    full,
    complaintJson(id: 'complaint-2', companyName: 'Banco Verde'),
    complaintJson(id: 'complaint-3', status: 'Resolved'),
  ];
}
