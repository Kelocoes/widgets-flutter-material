import 'package:flutter/material.dart';
import '../bloc/theme_config_state.dart';
import 'preview_pages/components_preview.dart';

class ThemeAppPreview extends StatelessWidget {
  final ThemeConfigState state;

  const ThemeAppPreview({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    // Generate dynamic theme based on state values
    final dynamicTheme = ThemeData(
      useMaterial3: true,
      colorScheme: state.isDark
          ? ColorScheme.dark(
              primary: state.primaryColor,
              secondary: state.secondaryColor,
              surface: state.surfaceColor,
              error: state.errorColor,
            )
          : ColorScheme.light(
              primary: state.primaryColor,
              secondary: state.secondaryColor,
              surface: state.surfaceColor,
              error: state.errorColor,
            ),
      scaffoldBackgroundColor: state.backgroundColor,
      textTheme: state.getTextTheme().apply(
            bodyColor: state.textPrimaryColor,
            displayColor: state.textPrimaryColor,
          ),
      cardTheme: CardThemeData(
        color: state.surfaceColor,
        margin: EdgeInsets.all(state.cardMargin),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(state.borderRadius),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: state.primaryColor,
          foregroundColor: state.isDark ? Colors.black : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(state.borderRadius),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: state.primaryColor,
          foregroundColor: state.isDark ? Colors.black : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(state.borderRadius),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: state.primaryColor,
          side: BorderSide(color: state.primaryColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(state.borderRadius),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        labelStyle: TextStyle(color: state.textSecondaryColor),
        hintStyle: TextStyle(color: state.textSecondaryColor.withAlpha(120)),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: state.textSecondaryColor.withAlpha(80)),
          borderRadius: BorderRadius.circular(state.borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: state.primaryColor),
          borderRadius: BorderRadius.circular(state.borderRadius),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(state.borderRadius),
        ),
      ),
    );

    return Theme(
      data: dynamicTheme,
      child: Builder(
        builder: (context) {
          final theme = Theme.of(context);
          return Container(
            margin: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: state.backgroundColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: state.textSecondaryColor.withAlpha(40)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(100),
                  blurRadius: 32,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Column(
                children: [
                  // Mock Browser Title Bar
                  Container(
                    height: 40,
                    color: state.surfaceColor,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        // Window controls
                        Row(
                          children: [
                            _buildDot(Colors.redAccent),
                            const SizedBox(width: 6),
                            _buildDot(Colors.amberAccent),
                            const SizedBox(width: 6),
                            _buildDot(Colors.greenAccent),
                          ],
                        ),
                        const SizedBox(width: 24),
                        // Mock Address Bar
                        Expanded(
                          child: Container(
                            height: 24,
                            decoration: BoxDecoration(
                              color: state.backgroundColor,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'https://my-app.com/${state.activePage}',
                              style: TextStyle(
                                color: state.textSecondaryColor,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  // Mock App Body
                  Expanded(
                    child: Row(
                      children: [
                        // Mock Side Menu (Inside Desktop Canvas)
                        Container(
                          width: 200,
                          color: state.surfaceColor.withAlpha(220),
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'MOCK APPLICATION',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: state.primaryColor,
                                ),
                              ),
                              const SizedBox(height: 24),
                              _buildMockMenuItem(
                                context,
                                icon: Icons.dashboard_outlined,
                                label: 'Dashboard',
                                active: state.activePage == 'dashboard',
                              ),
                              _buildMockMenuItem(
                                context,
                                icon: Icons.edit_note_outlined,
                                label: 'Form Inputs',
                                active: state.activePage == 'inputs',
                              ),
                              _buildMockMenuItem(
                                context,
                                icon: Icons.list_alt_outlined,
                                label: 'Data List',
                                active: state.activePage == 'data',
                              ),
                              _buildMockMenuItem(
                                context,
                                icon: Icons.grid_view_outlined,
                                label: 'Components',
                                active: state.activePage == 'components',
                              ),
                            ],
                          ),
                        ),
                        const VerticalDivider(width: 1),
                        // Active Page Content
                        Expanded(
                          child: Container(
                            color: state.backgroundColor,
                            child: _buildActivePageContent(context),
                          ),
                        ),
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

  Widget _buildDot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildMockMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool active,
  }) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: active ? state.primaryColor.withAlpha(38) : Colors.transparent,
        borderRadius: BorderRadius.circular(state.borderRadius),
        border: active ? Border.all(color: state.primaryColor.withAlpha(80)) : null,
      ),
      child: ListTile(
        visualDensity: VisualDensity.compact,
        leading: Icon(
          icon,
          size: 18,
          color: active ? state.primaryColor : state.textSecondaryColor,
        ),
        title: Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
            color: active ? state.primaryColor : state.textPrimaryColor,
          ),
        ),
        dense: true,
      ),
    );
  }

  Widget _buildActivePageContent(BuildContext context) {
    switch (state.activePage) {
      case 'inputs':
        return _buildInputsView(context);
      case 'data':
        return _buildDataView(context);
      case 'components':
        return ComponentsPreview(state: state);
      case 'dashboard':
      default:
        return _buildDashboardView(context);
    }
  }

  Widget _buildDashboardView(BuildContext context) {
    final theme = Theme.of(context);
    final padding = state.defaultPadding;

    return SingleChildScrollView(
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'System Overview',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: state.textPrimaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Monitor real-time system activities and key performance indicators.',
            style: theme.textTheme.bodyMedium?.copyWith(color: state.textSecondaryColor),
          ),
          const SizedBox(height: 24),
          // Stats Row
          LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 450;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildStatCard(
                    context,
                    title: 'Total Users',
                    value: '12,480',
                    subtitle: '+12% this week',
                    icon: Icons.people_outline,
                    width: isNarrow ? double.infinity : 160,
                    statusColor: state.successColor,
                  ),
                  _buildStatCard(
                    context,
                    title: 'Revenue',
                    value: '\$48,250',
                    subtitle: '+8.4% last month',
                    icon: Icons.monetization_on_outlined,
                    width: isNarrow ? double.infinity : 160,
                    statusColor: state.successColor,
                  ),
                  _buildStatCard(
                    context,
                    title: 'Active Tasks',
                    value: '340',
                    subtitle: '24 pending review',
                    icon: Icons.task_alt_outlined,
                    width: isNarrow ? double.infinity : 160,
                    statusColor: state.warningColor,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          // Action Buttons Card
          Card(
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Actions',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: state.textPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('Primary Action'),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        child: const Text('Secondary Action'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required double width,
    required Color statusColor,
  }) {
    final padding = state.defaultPadding;

    return Container(
      width: width,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: state.surfaceColor,
        borderRadius: BorderRadius.circular(state.borderRadius),
        border: Border.all(color: state.textSecondaryColor.withAlpha(40)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(color: state.textSecondaryColor, fontSize: 12),
              ),
              Icon(icon, size: 16, color: state.primaryColor),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              color: state.textPrimaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: statusColor,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputsView(BuildContext context) {
    final theme = Theme.of(context);
    final padding = state.defaultPadding;

    return SingleChildScrollView(
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Form Controls',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: state.textPrimaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Configure text fields, sliders, switches and selection controls.',
            style: theme.textTheme.bodyMedium?.copyWith(color: state.textSecondaryColor),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Full Name',
                      hintText: 'Enter your name',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Switch(
                        value: true,
                        onChanged: (val) {},
                      ),
                      const SizedBox(width: 12),
                      Text('Receive notifications', style: TextStyle(color: state.textPrimaryColor)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Checkbox(
                        value: true,
                        activeColor: state.primaryColor,
                        onChanged: (val) {},
                      ),
                      const SizedBox(width: 12),
                      Text('I accept terms & conditions', style: TextStyle(color: state.textPrimaryColor)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: Text('Cancel', style: TextStyle(color: state.textSecondaryColor)),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('Submit Form'),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataView(BuildContext context) {
    final theme = Theme.of(context);
    final padding = state.defaultPadding;

    return SingleChildScrollView(
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Information Table',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: state.textPrimaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'View data lists, chip filters, status indicators and list elements.',
            style: theme.textTheme.bodyMedium?.copyWith(color: state.textSecondaryColor),
          ),
          const SizedBox(height: 24),
          // Chips Row
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilterChip(
                label: const Text('All Data'),
                selected: true,
                onSelected: (val) {},
              ),
              FilterChip(
                label: const Text('Pending'),
                selected: false,
                onSelected: (val) {},
              ),
              FilterChip(
                label: const Text('Completed'),
                selected: false,
                onSelected: (val) {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Data List Card
          Card(
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 3,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final names = ['Alice Johnson', 'Bob Smith', 'Charlie Brown'];
                final roles = ['Administrator', 'Moderator', 'Premium User'];
                final statuses = ['Active', 'Suspended', 'Active'];
                final isActive = statuses[index] == 'Active';
                
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: state.primaryColor.withAlpha(30),
                    child: Text(
                      names[index][0],
                      style: TextStyle(color: state.primaryColor, fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Text(
                    names[index],
                    style: TextStyle(fontWeight: FontWeight.bold, color: state.textPrimaryColor),
                  ),
                  subtitle: Text(roles[index], style: TextStyle(color: state.textSecondaryColor)),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: isActive 
                        ? state.successColor.withAlpha(30) 
                        : state.errorColor.withAlpha(30),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      statuses[index],
                      style: TextStyle(
                        color: isActive ? state.successColor : state.errorColor,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
