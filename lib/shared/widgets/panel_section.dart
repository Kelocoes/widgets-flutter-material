import 'package:flutter/material.dart';

/// A reusable panel section widget that renders a titled header bar above an
/// [Expanded] content area.
///
/// Used in [RightPanel] to build the "Properties" and "Generated Code" sections
/// without repeating the same Container + Text + Divider + Expanded structure.
class PanelSection extends StatelessWidget {
  /// The label displayed in the section header bar.
  final String title;

  /// The content widget displayed below the header, wrapped in [Expanded].
  final Widget child;

  const PanelSection({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final headerStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
        );

    return Expanded(
      child: Container(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              child: Text(title, style: headerStyle),
            ),
            const Divider(height: 1),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
