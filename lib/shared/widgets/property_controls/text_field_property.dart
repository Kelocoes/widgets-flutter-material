import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';

class TextFieldProperty extends StatefulWidget {
  final String label;
  final String value;
  final ValueChanged<String> onChanged;

  const TextFieldProperty({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  State<TextFieldProperty> createState() => _TextFieldPropertyState();
}

class _TextFieldPropertyState extends State<TextFieldProperty> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant TextFieldProperty oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label.tr(context), style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 6),
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
