import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/theme_config_bloc.dart';
import '../bloc/theme_config_state.dart';
import '../widgets/theme_sidebar.dart';
import '../widgets/theme_app_preview.dart';
import '../widgets/theme_properties_panel.dart';
import '../widgets/theme_code_generator.dart';
import '../../../../shared/widgets/three_panel_layout.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/bloc/language/language_bloc.dart';
import '../../../../core/bloc/language/language_event.dart';

class ThemePlaygroundView extends StatefulWidget {
  const ThemePlaygroundView({super.key});

  @override
  State<ThemePlaygroundView> createState() => _ThemePlaygroundViewState();
}

class _ThemePlaygroundViewState extends State<ThemePlaygroundView> with TickerProviderStateMixin {
  bool _showSidebar = true;
  late TabController _rightPanelTabController;

  @override
  void initState() {
    super.initState();
    _rightPanelTabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _rightPanelTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider(
      create: (context) => ThemeConfigBloc(),
      child: BlocBuilder<ThemeConfigBloc, ThemeConfigState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text('Theme Playground'.tr(context)),
              leading: IconButton(
                icon: Icon(_showSidebar ? Icons.menu_open : Icons.menu),
                tooltip: (_showSidebar ? 'Collapse Sidebar' : 'Expand Sidebar').tr(context),
                onPressed: () => setState(() => _showSidebar = !_showSidebar),
              ),
              actions: [
                _buildLanguageSelector(context),
                const SizedBox(width: 16),
              ],
            ),
            body: ThreePanelLayout(
              showSidebar: _showSidebar,
              sidebar: const ThemeSidebar(),
              navigationRail: _buildNavigationRail(context, 1),
              center: ThemeAppPreview(state: state),
              rightPanel: Column(
                children: [
                  Container(
                    color: theme.colorScheme.surfaceContainerHigh,
                    child: TabBar(
                      controller: _rightPanelTabController,
                      labelColor: theme.colorScheme.primary,
                      unselectedLabelColor: Colors.white60,
                      indicatorColor: theme.colorScheme.primary,
                      tabs: [
                        Tab(
                          icon: const Icon(Icons.palette_outlined, size: 18),
                          text: 'Theme Options'.tr(context),
                        ),
                        Tab(
                          icon: const Icon(Icons.code_outlined, size: 18),
                          text: 'Generated Code'.tr(context),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _rightPanelTabController,
                      children: [
                        const ThemePropertiesPanel(),
                        ThemeCodeGenerator(state: state),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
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
