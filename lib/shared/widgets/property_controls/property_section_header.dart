import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';

/// A reusable section header for the properties panel.
///
/// Replaces the repeated two-line pattern in every `*_properties.dart` file:
/// ```dart
/// Text('Section', style: Theme.of(context).textTheme.titleSmall),
/// const SizedBox(height: 8),
/// ```
///
/// Usage:
/// ```dart
/// const PropertySectionHeader('Dimensions'),
/// SliderProperty(...),
/// ```
class PropertySectionHeader extends StatelessWidget {
  /// The section title text.
  final String title;

  const PropertySectionHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title.tr(context),
        style: Theme.of(context).textTheme.titleSmall,
      ),
    );
  }
}
