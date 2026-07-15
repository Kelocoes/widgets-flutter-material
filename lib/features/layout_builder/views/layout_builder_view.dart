import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/layout_config_bloc.dart';
import '../bloc/layout_config_state.dart';
import '../widgets/layout_palette.dart';
import '../widgets/layout_canvas.dart';
import '../widgets/layout_inspector.dart';

import '../../../../shared/widgets/three_panel_layout.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/bloc/language/language_bloc.dart';
import '../../../../core/bloc/language/language_event.dart';

class LayoutBuilderView extends StatefulWidget {
  const LayoutBuilderView({super.key});

  @override
  State<LayoutBuilderView> createState() => _LayoutBuilderViewState();
}

class _LayoutBuilderViewState extends State<LayoutBuilderView> {
  bool _showSidebar = true;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LayoutConfigBloc(),
      child: BlocBuilder<LayoutConfigBloc, LayoutConfigState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text('layout builder'.tr(context)),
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
              sidebar: const LayoutPalette(),
              navigationRail: _buildNavigationRail(context, 2),
              center: const LayoutCanvas(),
              rightPanel: const LayoutInspector(),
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
      tooltip: 'change language'.tr(context),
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
