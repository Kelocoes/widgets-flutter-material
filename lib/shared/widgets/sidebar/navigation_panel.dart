import 'package:flutter/material.dart';
import '../../../core/constants/widget_categories.dart';
import '../../../core/models/widget_entry.dart';

class NavigationPanel extends StatefulWidget {
  final List<WidgetEntry> entries;
  final String selectedRouteName;
  final ValueChanged<String> onWidgetSelected;

  const NavigationPanel({
    super.key,
    required this.entries,
    required this.selectedRouteName,
    required this.onWidgetSelected,
  });

  @override
  State<NavigationPanel> createState() => _NavigationPanelState();
}

class _NavigationPanelState extends State<NavigationPanel> {
  WidgetCategory? _expandedCategory;

  @override
  void initState() {
    super.initState();
    _autoExpandCategoryForSelectedRoute();
  }

  @override
  void didUpdateWidget(covariant NavigationPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedRouteName != widget.selectedRouteName) {
      _autoExpandCategoryForSelectedRoute();
    }
  }

  void _autoExpandCategoryForSelectedRoute() {
    if (widget.selectedRouteName.isNotEmpty) {
      final selectedEntry = widget.entries.firstWhere(
        (e) => e.routeName == widget.selectedRouteName,
        orElse: () => widget.entries.first,
      );
      _expandedCategory = selectedEntry.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Group entries by category
    final Map<WidgetCategory, List<WidgetEntry>> grouped = {};
    for (var cat in WidgetCategory.values) {
      grouped[cat] = widget.entries.where((e) => e.category == cat).toList();
    }

    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Flutter Design',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Material Widget Explorer',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white38,
                      ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              key: const PageStorageKey<String>('navigation_panel_list'),
              children: WidgetCategory.values.map((category) {
                final categoryEntries = grouped[category] ?? [];
                if (categoryEntries.isEmpty) return const SizedBox.shrink();

                final isExpanded = _expandedCategory == category;

                return ExpansionTile(
                  // Dynamic key forces reconstruction to open/close accordion panels
                  key: ValueKey<String>('category_${category.name}_$isExpanded'),
                  leading: Icon(category.icon),
                  title: Text(category.label),
                  initiallyExpanded: isExpanded,
                  onExpansionChanged: (expanded) {
                    setState(() {
                      if (expanded) {
                        _expandedCategory = category;
                      } else {
                        if (_expandedCategory == category) {
                          _expandedCategory = null;
                        }
                      }
                    });
                  },
                  children: categoryEntries.map((entry) {
                    final isSelected = entry.routeName == widget.selectedRouteName;
                    return ListTile(
                      contentPadding: const EdgeInsets.only(left: 32, right: 16),
                      leading: Icon(entry.icon, size: 20),
                      title: Text(entry.name),
                      subtitle: Text(
                        entry.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11),
                      ),
                      selected: isSelected,
                      selectedTileColor: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.15),
                      onTap: () => widget.onWidgetSelected(entry.routeName),
                    );
                  }).toList(),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
