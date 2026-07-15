import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';

/// A reusable reset button for the properties panel.
///
/// Replaces the repeated Divider + OutlinedButton.icon pattern at the bottom
/// of every `*_properties.dart` file:
/// ```dart
/// const Divider(height: 32),
/// OutlinedButton.icon(
///   onPressed: () => bloc.add(const ResetXxxConfig()),
///   icon: const Icon(Icons.refresh),
///   label: const Text('Reset to Defaults'),
/// ),
/// ```
///
/// Usage:
/// ```dart
/// ResetButton(onReset: () => bloc.add(const ResetContainerConfig())),
/// ```
class ResetButton extends StatelessWidget {
  /// Called when the user taps the reset button.
  final VoidCallback onReset;

  const ResetButton({super.key, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 32),
        OutlinedButton.icon(
          onPressed: onReset,
          icon: const Icon(Icons.refresh),
          label: Text('Reset to Defaults'.tr(context)),
        ),
      ],
    );
  }
}
