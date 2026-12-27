import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/repositories/auth_repository.dart';
import '../ui/accounts/view_models/account_forms_view_model.dart';
import '../ui/accounts/view_models/account_view_model.dart';
import '../ui/accounts/widgets/account_screen.dart';
import '../ui/accounts/widgets/login_screen.dart';
import '../ui/accounts/widgets/registration_screen.dart';
import '../ui/complaints/view_models/complaint_form_view_model.dart';
import '../ui/complaints/view_models/complaint_list_view_model.dart';
import '../ui/complaints/view_models/complaint_view_model.dart';
import '../ui/complaints/widgets/complaint_form_screen.dart';
import '../ui/complaints/widgets/complaint_list_screen.dart';
import '../ui/complaints/widgets/complaint_screen.dart';
import '../ui/contacts/view_models/contact_form_view_model.dart';
import '../ui/contacts/widgets/contact_form_screen.dart';
import '../ui/deadlines/view_models/agenda_view_model.dart';
import '../ui/deadlines/widgets/agenda_screen.dart';
import '../ui/evidences/view_models/new_evidence_view_model.dart';
import '../ui/evidences/widgets/new_evidence_screen.dart';
import '../ui/home/widgets/background_sync.dart';
import '../ui/home/widgets/home_shell.dart';
import '../ui/landing/widgets/landing_screen.dart';
import '../ui/reminders/view_models/reminders_view_model.dart';
import 'routes.dart';

const _publicPaths = {Routes.landing, Routes.login, Routes.registration};

/// Destino de quem não pode ver [path], ou nulo quando pode.
String? redirectFor(AuthRepository auth, String path) {
  final isPublic = _publicPaths.contains(path);
  if (auth.isSignedIn) {
    return isPublic ? Routes.deadlines : null;
  }

  if (isPublic) {
    return null;
  }

  return auth.hasExpired ? Routes.login : Routes.landing;
}

GoRouter createRouter(
  AuthRepository auth, {
  String initialLocation = Routes.landing,
}) {
  final rootKey = GlobalKey<NavigatorState>();
  return GoRouter(
    navigatorKey: rootKey,
    initialLocation: initialLocation,
    refreshListenable: auth,
    redirect: (_, state) => redirectFor(auth, state.uri.path),
    routes: [
      GoRoute(
        path: Routes.landing,
        builder: (_, _) => const LandingScreen(),
        routes: [
          GoRoute(
            path: 'entrar',
            builder: (_, _) => _Scope(
              create: (context) => LoginViewModel(context.read()),
              builder: (_, viewModel) => LoginScreen(viewModel: viewModel),
            ),
          ),
          GoRoute(
            path: 'cadastro',
            builder: (_, _) => _Scope(
              create: (context) => RegistrationViewModel(context.read()),
              builder: (_, viewModel) =>
                  RegistrationScreen(viewModel: viewModel),
            ),
          ),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, _, navigationShell) => BackgroundSync(
          outbox: context.read(),
          deadlines: context.read(),
          sync: context.read(),
          child: _Scope(
            create: (context) => RemindersViewModel(context.read()),
            builder: (_, _) => HomeShell(navigationShell: navigationShell),
          ),
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: Routes.deadlines, builder: (_, _) => _agenda()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.complaints,
                builder: (_, _) => _complaintList(),
                routes: _complaintRoutes(rootKey),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: Routes.account, builder: (_, _) => _account()),
            ],
          ),
        ],
      ),
    ],
  );
}

Widget _agenda() => _Scope(
  create: (context) =>
      AgendaViewModel(deadlines: context.read(), sync: context.read()),
  builder: (context, viewModel) =>
      AgendaScreen(viewModel: viewModel, reminders: context.read()),
);

Widget _complaintList() => _Scope(
  create: (context) =>
      ComplaintListViewModel(complaints: context.read(), sync: context.read()),
  builder: (_, viewModel) => ComplaintListScreen(viewModel: viewModel),
);

Widget _account() => _Scope(
  create: (context) =>
      AccountViewModel(auth: context.read(), outbox: context.read()),
  builder: (context, viewModel) =>
      AccountScreen(viewModel: viewModel, reminders: context.read()),
);

/// Telas que cobrem as abas.
List<RouteBase> _complaintRoutes(GlobalKey<NavigatorState> rootKey) => [
  GoRoute(
    path: 'nova',
    parentNavigatorKey: rootKey,
    builder: (_, _) => _complaintForm(null),
  ),
  GoRoute(
    path: ':id',
    parentNavigatorKey: rootKey,
    builder: (_, state) => _complaint(state.pathParameters['id']!),
    routes: [
      GoRoute(
        path: 'editar',
        parentNavigatorKey: rootKey,
        builder: (_, state) => _complaintForm(state.pathParameters['id']),
      ),
      GoRoute(
        path: 'contatos/novo',
        parentNavigatorKey: rootKey,
        builder: (_, state) => _contactForm(state),
      ),
      GoRoute(
        path: 'contatos/:contactId/corrigir',
        parentNavigatorKey: rootKey,
        builder: (_, state) => _contactForm(state),
      ),
      GoRoute(
        path: 'provas/nova',
        parentNavigatorKey: rootKey,
        builder: (_, state) => _newEvidence(state.pathParameters['id']!),
      ),
    ],
  ),
];

Widget _complaint(String id) => _Scope(
  key: ValueKey(id),
  create: (context) => ComplaintViewModel(
    id: id,
    complaints: context.read(),
    evidences: context.read(),
    outbox: context.read(),
    deadlines: context.read(),
  ),
  builder: (_, viewModel) => ComplaintScreen(viewModel: viewModel),
);

Widget _complaintForm(String? id) => _Scope(
  create: (context) => ComplaintFormViewModel(
    complaintId: id,
    complaints: context.read(),
    outbox: context.read(),
    deadlines: context.read(),
  ),
  builder: (_, viewModel) => ComplaintFormScreen(viewModel: viewModel),
);

Widget _contactForm(GoRouterState state) => _Scope(
  create: (context) => ContactFormViewModel(
    complaintId: state.pathParameters['id']!,
    contactId: state.pathParameters['contactId'],
    complaints: context.read(),
    outbox: context.read(),
    prints: context.read(),
    picker: context.read(),
  ),
  builder: (_, viewModel) => ContactFormScreen(viewModel: viewModel),
);

Widget _newEvidence(String complaintId) => _Scope(
  create: (context) => NewEvidenceViewModel(
    complaintId: complaintId,
    evidences: context.read(),
    picker: context.read(),
  ),
  builder: (_, viewModel) => NewEvidenceScreen(viewModel: viewModel),
);

/// Cria o view model junto com a tela e o descarta com ela.
class _Scope<T extends ChangeNotifier> extends StatelessWidget {
  const _Scope({super.key, required this.create, required this.builder});

  final T Function(BuildContext context) create;
  final Widget Function(BuildContext context, T viewModel) builder;

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider<T>(
    create: create,
    child: Builder(builder: (context) => builder(context, context.read<T>())),
  );
}
