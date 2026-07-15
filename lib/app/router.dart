import 'package:go_router/go_router.dart';
import '../features/catalog/catalog_shell.dart';
import '../features/catalog/views/landing_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LandingPage(),
    ),
    GoRoute(
      path: '/all-components',
      builder: (context, state) => const CatalogShell(showAll: true),
    ),
    GoRoute(
      path: '/widget/:widgetName',
      builder: (context, state) => const CatalogShell(showAll: false),
    ),
    GoRoute(
      path: '/theme-playground',
      builder: (context, state) => const CatalogShell(activeToolIndex: 1),
    ),
    GoRoute(
      path: '/layout-builder',
      builder: (context, state) => const CatalogShell(activeToolIndex: 2),
    ),
    GoRoute(
      path: '/live-sandbox',
      builder: (context, state) => const CatalogShell(activeToolIndex: 3),
    ),
  ],
);
