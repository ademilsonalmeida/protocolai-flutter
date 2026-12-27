import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/app_theme.dart';

class ProtocolaiApp extends StatelessWidget {
  const ProtocolaiApp({super.key, required this.router});

  static const _locale = Locale('pt', 'BR');

  final GoRouter router;

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: 'Protocolaí',
    debugShowCheckedModeBanner: false,
    routerConfig: router,
    theme: buildTheme(Brightness.light),
    darkTheme: buildTheme(Brightness.dark),
    locale: _locale,
    supportedLocales: const [_locale],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
  );
}
