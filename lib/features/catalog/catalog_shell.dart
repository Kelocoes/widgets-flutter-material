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
import 'views/all_components_grid.dart';
import 'views/tool_placeholder_page.dart';
import '../theme_playground/views/theme_playground_view.dart';
import '../layout_builder/views/layout_builder_view.dart';

class CatalogShell extends StatefulWidget {
  final bool showAll;
  final int activeToolIndex;

  const CatalogShell({
    super.key,
    this.showAll = false,
    this.activeToolIndex = 0,
  });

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
    final int selectedIndex = widget.activeToolIndex;

    // If we are showing one of the roadmap placeholder tools
    if (selectedIndex != 0) {
      _currentRoute = null;
      _activeBloc?.close();
      _activeBloc = null;

      if (selectedIndex == 1) {
        return const ThemePlaygroundView();
      }

      if (selectedIndex == 2) {
        return const LayoutBuilderView();
      }

      String pageTitle = '';
      if (selectedIndex == 3) pageTitle = 'Live Sandbox'.tr(context);

      return Scaffold(
        appBar: AppBar(
          title: Text(pageTitle),
          actions: [
            _buildLanguageSelector(context),
            const SizedBox(width: 16),
          ],
        ),
        body: ThreePanelLayout(
          showSidebar: false,
          sidebar: const SizedBox.shrink(),
          navigationRail: _buildNavigationRail(context, selectedIndex),
          center: ToolPlaceholderPage(toolIndex: selectedIndex),
          rightPanel: null,
        ),
      );
    }

    // If we are showing all components in a grid
    if (widget.showAll) {
      _currentRoute = null;
      _activeBloc?.close();
      _activeBloc = null;
      
      return Scaffold(
        appBar: AppBar(
          title: Text('All Components'.tr(context)),
          leading: IconButton(
            icon: Icon(_showSidebar ? Icons.menu_open : Icons.menu),
            tooltip: (_showSidebar ? 'Collapse Sidebar' : 'Expand Sidebar').tr(context),
            onPressed: () => setState(() => _showSidebar = !_showSidebar),
          ),
          actions: [
            _buildSearchBar(context),
            _buildLanguageSelector(context),
            const SizedBox(width: 16),
          ],
        ),
        body: ThreePanelLayout(
          showSidebar: _showSidebar,
          sidebar: NavigationPanel(
            entries: widgetCatalog,
            selectedRouteName: 'all-components', // Custom route identification
            onWidgetSelected: (route) => context.go('/widget/$route'),
          ),
          navigationRail: _buildNavigationRail(context, 0),
          center: AllComponentsGrid(entries: widgetCatalog),
          rightPanel: null, // Hide right panel
        ),
      );
    }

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
            _buildSearchBar(context),
            _buildLanguageSelector(context),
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
          navigationRail: _buildNavigationRail(context, 0),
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

  Widget _buildNavigationRail(BuildContext context, int selectedIndex) {
    return NavigationRail(
      selectedIndex: selectedIndex,
      onDestinationSelected: (int index) {
        switch (index) {
          case 0:
            context.go('/all-components');
            break;
          case 1:
            context.go('/theme-playground');
            break;
          case 2:
            context.go('/layout-builder');
            break;
          case 3:
            context.go('/live-sandbox');
            break;
        }
      },
      labelType: NavigationRailLabelType.all,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
      destinations: [
        NavigationRailDestination(
          icon: const Icon(Icons.widgets_outlined),
          selectedIcon: const Icon(Icons.widgets),
          label: Text('widgets_tab'.tr(context)),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.palette_outlined),
          selectedIcon: const Icon(Icons.palette),
          label: Text('theme_tab'.tr(context)),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.layers_outlined),
          selectedIcon: const Icon(Icons.layers),
          label: Text('layout_tab'.tr(context)),
        ),
        NavigationRailDestination(
          icon: const Icon(Icons.code_outlined),
          selectedIcon: const Icon(Icons.code),
          label: Text('sandbox_tab'.tr(context)),
        ),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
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
    );
  }

  Widget _buildLanguageSelector(BuildContext context) {
    return PopupMenuButton<String>(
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
    );
  }
}
