import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/widget_categories.dart';
import '../../../core/models/widget_entry.dart';
import '../../../core/localization/app_localizations.dart';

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
  final Map<WidgetCategory, ExpansionTileController> _controllers = {};

  @override
  void initState() {
    super.initState();
    for (var category in WidgetCategory.values) {
      _controllers[category] = ExpansionTileController();
    }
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
    if (widget.selectedRouteName.isNotEmpty && widget.selectedRouteName != 'all-components') {
      final selectedEntry = widget.entries.firstWhere(
        (e) => e.routeName == widget.selectedRouteName,
        orElse: () => widget.entries.first,
      );
      _expandedCategory = selectedEntry.category;
      if (_expandedCategory != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _controllers[_expandedCategory]?.expand();
        });
      }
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
                  'Flutter Design'.tr(context),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Material Widget Explorer'.tr(context),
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
              children: [
                ListTile(
                  leading: const Icon(Icons.apps, size: 20),
                  title: Text(
                    'All Components'.tr(context),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  selected: widget.selectedRouteName == 'all-components',
                  selectedTileColor: Theme.of(context)
                      .colorScheme
                      .primary
                      .withAlpha(38),
                  onTap: () {
                    context.go('/all-components');
                  },
                ),
                const Divider(height: 1),
                ...WidgetCategory.values.map((category) {
                  final categoryEntries = grouped[category] ?? [];
                  if (categoryEntries.isEmpty) return const SizedBox.shrink();

                  final isExpanded = _expandedCategory == category;

                  return ExpansionTile(
                    key: PageStorageKey<String>('category_${category.name}'),
                    controller: _controllers[category],
                    leading: Icon(category.icon),
                    title: Text(category.label.tr(context)),
                    initiallyExpanded: isExpanded,
                    onExpansionChanged: (expanded) {
                      setState(() {
                        if (expanded) {
                          _expandedCategory = category;
                          // Collapse all other categories
                          for (var otherCategory in WidgetCategory.values) {
                            if (otherCategory != category) {
                              _controllers[otherCategory]?.collapse();
                            }
                          }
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
                        subtitle: Tooltip(
                          message: 'desc_${entry.routeName}'.tr(context, defaultValue: entry.description),
                          child: Text(
                            'desc_${entry.routeName}'.tr(context, defaultValue: entry.description),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                        selected: isSelected,
                        selectedTileColor: Theme.of(context)
                            .colorScheme
                            .primary
                            .withAlpha(38),
                        onTap: () => widget.onWidgetSelected(entry.routeName),
                      );
                    }).toList(),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
