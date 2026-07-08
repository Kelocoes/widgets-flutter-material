import 'package:go_router/go_router.dart';
import '../features/catalog/catalog_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/widget/container',
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) => '/widget/container',
    ),
    GoRoute(
      path: '/widget/:widgetName',
      builder: (context, state) {
        return const CatalogShell();
      },
    ),
  ],
);
