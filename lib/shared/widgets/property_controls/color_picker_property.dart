import 'package:flutter/material.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import '../../../core/localization/app_localizations.dart';

class ColorPickerProperty extends StatefulWidget {
  final String label;
  final Color value;
  final ValueChanged<Color> onChanged;

  const ColorPickerProperty({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  State<ColorPickerProperty> createState() => _ColorPickerPropertyState();
}

class _ColorPickerPropertyState extends State<ColorPickerProperty> {
  final _key = GlobalKey();

  void _openPopover() {
    final renderBox = _key.currentContext!.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;

    showMenu<void>(
      context: context,
      position: RelativeRect.fromLTRB(
        offset.dx,
        offset.dy + size.height + 4,
        offset.dx + size.width,
        0,
      ),
      items: [
        PopupMenuItem<void>(
          enabled: false,
          padding: const EdgeInsets.all(8),
          child: SizedBox(
            width: 260,
            child: ColorPicker(
              color: widget.value,
              onColorChanged: widget.onChanged,
              width: 40,
              height: 40,
              borderRadius: 20,
              spacing: 4,
              runSpacing: 4,
              wheelDiameter: 220,
              showColorName: false,
              showColorCode: false,
              // Wheel only — no predefined swatches
              pickersEnabled: const <ColorPickerType, bool>{
                ColorPickerType.both: false,
                ColorPickerType.primary: false,
                ColorPickerType.accent: false,
                ColorPickerType.bw: false,
                ColorPickerType.custom: false,
                ColorPickerType.wheel: true,
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(widget.label.tr(context), style: Theme.of(context).textTheme.bodyMedium),
        InkWell(
          key: _key,
          onTap: _openPopover,
          child: Container(
            width: 40,
            height: 24,
            decoration: BoxDecoration(
              color: widget.value,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.white24),
            ),
          ),
        ),
      ],
    );
  }
}
