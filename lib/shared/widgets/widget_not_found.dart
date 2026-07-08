import 'package:flutter/material.dart';
import '../../core/models/widget_entry.dart';
import 'sidebar/navigation_panel.dart';

/// Displayed when a route name does not match any [WidgetEntry] in the catalog.
///
/// Shows the navigation sidebar so the user can select a valid widget.
class WidgetNotFoundPage extends StatelessWidget {
  final List<WidgetEntry> entries;
  final void Function(String route) onNavigate;

  const WidgetNotFoundPage({
    super.key,
    required this.entries,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SizedBox(
            width: 280,
            child: NavigationPanel(
              entries: entries,
              selectedRouteName: '',
              onWidgetSelected: onNavigate,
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
}
