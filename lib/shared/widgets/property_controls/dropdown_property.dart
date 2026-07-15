import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';

class DropdownProperty<T> extends StatelessWidget {
  final String label;
  final T value;
  final Map<String, T> items;
  final ValueChanged<T> onChanged;

  const DropdownProperty({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label.tr(context), style: Theme.of(context).textTheme.bodyMedium),
        DropdownButton<T>(
          value: value,
          underline: const SizedBox(),
          items: items.entries.map((entry) {
            return DropdownMenuItem<T>(
              value: entry.value,
              child: Text(entry.key.tr(context)),
            );
          }).toList(),
          onChanged: (T? newValue) {
            if (newValue != null) {
              onChanged(newValue);
            }
          },
        ),
      ],
    );
  }
}
