import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../shared/widgets/three_panel_layout.dart';
import '../../shared/widgets/phone_mockup.dart';
import '../../shared/widgets/code_viewer.dart';
import '../../shared/widgets/sidebar/navigation_panel.dart';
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
      return Scaffold(
        body: Row(
          children: [
            SizedBox(
              width: 280,
              child: NavigationPanel(
                entries: widgetCatalog,
                selectedRouteName: '',
                onWidgetSelected: (route) {
                  context.go('/widget/$route');
                },
              ),
            ),
            const Expanded(
              child: Center(
                child: Text('Widget not found'),
              ),
            ),
          ],
        ),
      );
    }

    final entry = widgetCatalog[entryIndex];

    if (_currentRoute == null || _currentRoute != routeName) {
      _currentRoute = routeName;
      _activeBloc?.close();
      _activeBloc = entry.createBloc();
    }

    // Build the Right Panel dynamically listening to state changes on the active bloc
    // via a generic StreamBuilder, ensuring generated code and properties stay synced.
    Widget buildRightPanel() {
      final headerStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          );

      return StreamBuilder(
        stream: _activeBloc!.stream,
        builder: (context, snapshot) {
          return Column(
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  color: Theme.of(context).colorScheme.surfaceContainerLowest,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        color: Theme.of(context).colorScheme.surfaceContainerHigh,
                        child: Text('Properties', style: headerStyle),
                      ),
                      const Divider(height: 1),
                      Expanded(child: entry.buildProperties()),
                    ],
                  ),
                ),
              ),
              const Divider(height: 1),
              Expanded(
                flex: 1,
                child: Container(
                  color: Theme.of(context).colorScheme.surfaceContainerLowest,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        color: Theme.of(context).colorScheme.surfaceContainerHigh,
                        child: Text('Generated Code', style: headerStyle),
                      ),
                      const Divider(height: 1),
                      Expanded(child: CodeViewer(code: entry.generateCode(_activeBloc!))),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      );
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
        endDrawer: Drawer(
          width: 450,
          child: Container(
            color: Theme.of(context).colorScheme.surfaceContainerLow,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppBar(
                  title: const Text('Documentation'),
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const Divider(height: 1),
                Expanded(
                  child: entry.documentation.startsWith('assets/')
                      ? FutureBuilder<String>(
                          future: DefaultAssetBundle.of(context).loadString(entry.documentation),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }
                            if (snapshot.hasError) {
                              return Center(
                                child: Text(
                                  'Error loading documentation: ${snapshot.error}',
                                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                                ),
                              );
                            }
                            return Markdown(
                              data: snapshot.data ?? '',
                              styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
                                p: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4),
                              ),
                            );
                          },
                        )
                      : Markdown(
                          data: entry.documentation,
                          styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
                            p: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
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
          rightPanel: buildRightPanel(),
        ),
      ),
    );
  }
}

class WidgetDocPage extends StatelessWidget {
  final String widgetName;
  const WidgetDocPage({super.key, required this.widgetName});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
