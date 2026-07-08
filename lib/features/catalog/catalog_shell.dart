import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../shared/widgets/three_panel_layout.dart';
import '../../shared/widgets/phone_mockup.dart';
import '../../shared/widgets/code_viewer.dart';
import '../../shared/widgets/sidebar/navigation_panel.dart';
import '../container_docs/bloc/container_bloc.dart';
import '../container_docs/bloc/container_state.dart';
import '../button_docs/bloc/button_bloc.dart';
import '../button_docs/bloc/button_state.dart';
import '../text_docs/bloc/text_bloc.dart';
import '../text_docs/bloc/text_state.dart';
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
  void initState() {
    super.initState();
  }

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

    Widget buildWithTypedProvider(Widget child) {
      if (entry.name == 'Container') {
        return BlocProvider<ContainerConfigBloc>.value(
          value: _activeBloc as ContainerConfigBloc,
          child: child,
        );
      } else if (entry.name == 'Button') {
        return BlocProvider<ButtonConfigBloc>.value(
          value: _activeBloc as ButtonConfigBloc,
          child: child,
        );
      } else if (entry.name == 'Text') {
        return BlocProvider<TextConfigBloc>.value(
          value: _activeBloc as TextConfigBloc,
          child: child,
        );
      }
      return child;
    }

    // Build the Right Panel dynamically subscribing to the concrete state of each bloc
    // so it forces re-generation of CodeViewer string outputs in real-time when sliders or toggles move!
    Widget buildRightPanel() {
      final headerStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          );

      Widget content;
      if (entry.name == 'Container') {
        content = BlocBuilder<ContainerConfigBloc, ContainerConfigState>(
          builder: (context, state) {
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
      } else if (entry.name == 'Button') {
        content = BlocBuilder<ButtonConfigBloc, ButtonConfigState>(
          builder: (context, state) {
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
      } else if (entry.name == 'Text') {
        content = BlocBuilder<TextConfigBloc, TextConfigState>(
          builder: (context, state) {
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
      } else {
        content = const SizedBox.shrink();
      }

      return buildWithTypedProvider(content);
    }

    return buildWithTypedProvider(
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
        // Use EndDrawer to show documentation superimposed without interrupting mockup rendering dimensions!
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
                  body: buildWithTypedProvider(entry.buildPreview()),
                ),
              ),
            ),
          ),
          // Concurrently updated split panel rows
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
