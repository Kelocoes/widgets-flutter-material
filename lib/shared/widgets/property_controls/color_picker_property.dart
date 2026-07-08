import 'package:flutter/material.dart';
import 'package:flex_color_picker/flex_color_picker.dart';

class ColorPickerProperty extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        InkWell(
          onTap: () async {
            Color? pickedColor = await showDialog<Color>(
              context: context,
              builder: (BuildContext context) {
                Color selectedColor = value;
                return AlertDialog(
                  title: const Text('Pick a color'),
                  content: SingleChildScrollView(
                    child: ColorPicker(
                      color: value,
                      onColorChanged: (Color color) {
                        selectedColor = color;
                      },
                      width: 44,
                      height: 44,
                      borderRadius: 22,
                      spacing: 5,
                      runSpacing: 5,
                      wheelDiameter: 220,
                      heading: Text(
                        'Select color',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      wheelSubheading: Text(
                        'Selected color custom hue wheel (drag color marker)',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      showColorName: true,
                      showColorCode: true,
                      // Disable predefined list palette buttons, force wheel canvas selector
                      pickersEnabled: const <ColorPickerType, bool>{
                        ColorPickerType.both: false,
                        ColorPickerType.primary: false,
                        ColorPickerType.accent: false,
                        ColorPickerType.bw: false,
                        ColorPickerType.custom: false,
                        ColorPickerType.wheel: true,
                      },
                      copyPasteBehavior: const ColorPickerCopyPasteBehavior(
                        longPressMenu: true,
                      ),
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: const Text('OK'),
                      onPressed: () {
                        Navigator.of(context).pop(selectedColor);
                      },
                    ),
                  ],
                );
              },
            );

            if (pickedColor != null) {
              onChanged(pickedColor);
            }
          },
          child: Container(
            width: 40,
            height: 24,
            decoration: BoxDecoration(
              color: value,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.white24),
            ),
          ),
        ),
      ],
    );
  }
}
