import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../shared/widgets/three_panel_layout.dart';
import '../../shared/widgets/sidebar/navigation_panel.dart';
import '../../shared/widgets/right_panel.dart';
import '../../shared/widgets/docs_drawer.dart';
import '../../shared/widgets/widget_not_found.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/bloc/language/language_bloc.dart';
import '../../core/bloc/language/language_event.dart';
import '../../core/models/widget_entry.dart';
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
            tooltip: (_showSidebar ? 'Collapse Sidebar' : 'Expand Sidebar').tr(context),
            onPressed: () {
              setState(() {
                _showSidebar = !_showSidebar;
              });
            },
          ),
          actions: [
            // Elegant M3 Search Bar
            Container(
              width: 260,
              height: 40,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              child: SearchAnchor(
                builder: (BuildContext context, SearchController controller) {
                  return SearchBar(
                    controller: controller,
                    elevation: const WidgetStatePropertyAll(0),
                    backgroundColor: WidgetStatePropertyAll(
                      Theme.of(context).colorScheme.surfaceContainerHigh,
                    ),
                    padding: const WidgetStatePropertyAll<EdgeInsets>(
                      EdgeInsets.symmetric(horizontal: 12),
                    ),
                    onTap: () {
                      controller.openView();
                    },
                    onChanged: (_) {
                      controller.openView();
                    },
                    leading: const Icon(Icons.search, size: 20),
                    hintText: 'Search widgets...'.tr(context),
                  );
                },
                suggestionsBuilder: (BuildContext context, SearchController controller) {
                  final String query = controller.text.toLowerCase();
                  final List<WidgetEntry> matches = widgetCatalog.where((entry) {
                    final name = entry.name.toLowerCase();
                    final descEn = entry.description.toLowerCase();
                    final descEs = 'desc_${entry.routeName}'.tr(context, defaultValue: entry.description).toLowerCase();
                    final categoryEn = entry.category.label.toLowerCase();
                    final categoryEs = entry.category.label.tr(context).toLowerCase();

                    return name.contains(query) ||
                           descEn.contains(query) ||
                           descEs.contains(query) ||
                           categoryEn.contains(query) ||
                           categoryEs.contains(query);
                  }).toList();

                  if (matches.isEmpty) {
                    return [
                      ListTile(
                        title: Text('No widgets found'.tr(context)),
                      )
                    ];
                  }

                  return matches.map((entry) {
                    return ListTile(
                      leading: Icon(entry.icon),
                      title: Text(entry.name),
                      subtitle: Text(
                        'desc_${entry.routeName}'.tr(context, defaultValue: entry.description),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        controller.closeView(entry.name);
                        context.go('/widget/${entry.routeName}');
                      },
                    );
                  }).toList();
                },
              ),
            ),
            // Language Selection Dropdown
            PopupMenuButton<String>(
              icon: const Icon(Icons.language),
              tooltip: 'Change Language'.tr(context),
              onSelected: (String langCode) {
                context.read<LanguageBloc>().add(ChangeLanguage(langCode));
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                const PopupMenuItem<String>(
                  value: 'en',
                  child: Text('English'),
                ),
                const PopupMenuItem<String>(
                  value: 'es',
                  child: Text('Español'),
                ),
              ],
            ),
            const SizedBox(width: 8),
            Builder(
              builder: (context) {
                return IconButton(
                  icon: const Icon(Icons.description),
                  tooltip: 'View Documentation Sheet'.tr(context),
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
          center: MaterialApp(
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
          rightPanel: RightPanel(entry: entry, activeBloc: _activeBloc!),
        ),
      ),
    );
  }
}
