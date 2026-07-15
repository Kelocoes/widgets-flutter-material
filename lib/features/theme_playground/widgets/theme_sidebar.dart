import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/theme_config_bloc.dart';
import '../bloc/theme_config_event.dart';
import '../bloc/theme_config_state.dart';
import '../../../../core/localization/app_localizations.dart';

class ThemeSidebar extends StatelessWidget {
  const ThemeSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Theme Explorer'.tr(context),
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Visualizer & Builder'.tr(context),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white38,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: BlocBuilder<ThemeConfigBloc, ThemeConfigState>(
              builder: (context, state) {
                final bloc = context.read<ThemeConfigBloc>();
                return ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _buildPageItem(
                      context,
                      icon: Icons.dashboard_outlined,
                      label: 'Dashboard',
                      active: state.activePage == 'dashboard',
                      onTap: () => bloc.add(const UpdateActivePage('dashboard')),
                    ),
                    _buildPageItem(
                      context,
                      icon: Icons.edit_note_outlined,
                      label: 'Form Inputs',
                      active: state.activePage == 'inputs',
                      onTap: () => bloc.add(const UpdateActivePage('inputs')),
                    ),
                    _buildPageItem(
                      context,
                      icon: Icons.list_alt_outlined,
                      label: 'Data List',
                      active: state.activePage == 'data',
                      onTap: () => bloc.add(const UpdateActivePage('data')),
                    ),
                    _buildPageItem(
                      context,
                      icon: Icons.grid_view_outlined,
                      label: 'Component Gallery',
                      active: state.activePage == 'components',
                      onTap: () => bloc.add(const UpdateActivePage('components')),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(
        icon,
        size: 20,
        color: active ? theme.colorScheme.primary : Colors.white60,
      ),
      title: Text(
        label.tr(context),
        style: TextStyle(
          fontWeight: active ? FontWeight.bold : FontWeight.normal,
          color: active ? theme.colorScheme.primary : Colors.white,
        ),
      ),
      selected: active,
      selectedTileColor: theme.colorScheme.primary.withAlpha(38),
      onTap: onTap,
    );
  }
}
