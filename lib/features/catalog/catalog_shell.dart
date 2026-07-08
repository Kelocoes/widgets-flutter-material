import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../shared/widgets/three_panel_layout.dart';
import '../../shared/widgets/phone_mockup.dart';
import '../../shared/widgets/sidebar/navigation_panel.dart';
import '../../shared/widgets/right_panel.dart';
import '../../shared/widgets/docs_drawer.dart';
import '../../shared/widgets/widget_not_found.dart';
import 'widget_catalog.dart';

class CatalogShell extends StatefulWidget {
  final Widget? child;
  const CatalogShell({super.key, this.child});

  @override
  State<CatalogShell> createState() => _CatalogShellState();
}

class _CatalogShellState extends State<CatalogShell> {
  bool _showSidebar = true;
  Bloc? _activeBloc;
  String? _currentRoute;

  @override
  void dispose() {
    _activeBloc?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = GoRouterState.of(context);
    final routeName = state.pathParameters['widgetName'] ?? 'container';

    // Find entry
    final entryIndex = widgetCatalog.indexWhere((e) => e.routeName == routeName);
    if (entryIndex == -1) {
      return WidgetNotFoundPage(
        entries: widgetCatalog,
        onNavigate: (route) => context.go('/widget/$route'),
      );
    }

    final entry = widgetCatalog[entryIndex];

    if (_currentRoute == null || _currentRoute != routeName) {
      _currentRoute = routeName;
      _activeBloc?.close();
      _activeBloc = entry.createBloc();
    }

    // Return layout context with BlocProvider nested inside center panel mockup's MaterialApp
    // AND at root scaffold context, resolving dialog context lookup exceptions safely!
    return entry.buildProvider(
      _activeBloc!,
      Scaffold(
        appBar: AppBar(
          title: Text(entry.name),
          leading: IconButton(
            icon: Icon(_showSidebar ? Icons.menu_open : Icons.menu),
            tooltip: _showSidebar ? 'Collapse Sidebar' : 'Expand Sidebar',
            onPressed: () {
              setState(() {
                _showSidebar = !_showSidebar;
              });
            },
          ),
          actions: [
            Builder(
              builder: (context) {
                return IconButton(
                  icon: const Icon(Icons.description),
                  tooltip: 'View Documentation Sheet',
                  onPressed: () {
                    Scaffold.of(context).openEndDrawer();
                  },
                );
              },
            ),
          ],
        ),
        endDrawer: DocsDrawer(documentation: entry.documentation),
        body: ThreePanelLayout(
          showSidebar: _showSidebar,
          sidebar: NavigationPanel(
            entries: widgetCatalog,
            selectedRouteName: routeName,
            onWidgetSelected: (route) {
              context.go('/widget/$route');
            },
          ),
          center: Center(
            child: PhoneMockup(
              child: MaterialApp(
                debugShowCheckedModeBanner: false,
                theme: ThemeData.light(),
                home: Scaffold(
                  backgroundColor: Colors.white,
                  body: entry.buildProvider(
                    _activeBloc!,
                    entry.buildPreview(),
                  ),
                ),
              ),
            ),
          ),
          rightPanel: RightPanel(entry: entry, activeBloc: _activeBloc!),
        ),
      ),
    );
  }
}
