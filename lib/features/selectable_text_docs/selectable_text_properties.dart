import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/selectable_text_bloc.dart';
import 'bloc/selectable_text_event.dart';
import 'bloc/selectable_text_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class SelectableTextProperties extends StatelessWidget {
  const SelectableTextProperties({super.key});

  static const Map<String, FontWeight> _weightOptions = {
    'Light': FontWeight.w300,
    'Normal': FontWeight.normal,
    'Bold': FontWeight.bold,
    'Heavy': FontWeight.w900,
  };

  static const Map<String, FontStyle> _styleOptions = {
    'Normal': FontStyle.normal,
    'Italic': FontStyle.italic,
  };

  static const Map<String, TextAlign> _alignOptions = {
    'Start': TextAlign.start,
    'Center': TextAlign.center,
    'End': TextAlign.end,
    'Justify': TextAlign.justify,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectableTextConfigBloc, SelectableTextConfigState>(
      builder: (context, state) {
        final bloc = context.read<SelectableTextConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Content'),
            TextFieldProperty(
              label: 'Text content',
              value: state.text,
              onChanged: (v) => bloc.add(UpdateText(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Text Style'),
            SliderProperty(
              label: 'Font Size',
              value: state.fontSize,
              min: 10.0,
              max: 40.0,
              onChanged: (v) => bloc.add(UpdateFontSize(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<FontWeight>(
              label: 'Font Weight',
              value: state.fontWeight,
              items: _weightOptions,
              onChanged: (v) => bloc.add(UpdateFontWeight(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<FontStyle>(
              label: 'Font Style',
              value: state.fontStyle,
              items: _styleOptions,
              onChanged: (v) => bloc.add(UpdateFontStyle(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<TextAlign>(
              label: 'Alignment',
              value: state.textAlign,
              items: _alignOptions,
              onChanged: (v) => bloc.add(UpdateTextAlign(v)),
            ),
            const SizedBox(height: 16),

            ToggleProperty(
              label: 'Customize Text Color',
              value: state.textColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateTextColor(enabled ? Colors.blue : null));
              },
            ),
            if (state.textColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Text Color',
                value: state.textColor!,
                onChanged: (color) => bloc.add(UpdateTextColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Cursor & Selection'),
            ToggleProperty(
              label: 'Show Cursor',
              value: state.showCursor,
              onChanged: (v) => bloc.add(UpdateShowCursor(v)),
            ),
            if (state.showCursor) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Cursor Width',
                value: state.cursorWidth,
                min: 1.0,
                max: 10.0,
                onChanged: (v) => bloc.add(UpdateCursorWidth(v)),
              ),
              const SizedBox(height: 8),
              ToggleProperty(
                label: 'Customize Cursor Height',
                value: state.cursorHeight != null,
                onChanged: (enabled) {
                  bloc.add(UpdateCursorHeight(enabled ? 20.0 : null));
                },
              ),
              if (state.cursorHeight != null) ...[
                const SizedBox(height: 8),
                SliderProperty(
                  label: 'Cursor Height',
                  value: state.cursorHeight!,
                  min: 5.0,
                  max: 50.0,
                  onChanged: (v) => bloc.add(UpdateCursorHeight(v)),
                ),
              ],
              const SizedBox(height: 8),
              ToggleProperty(
                label: 'Customize Cursor Color',
                value: state.cursorColor != null,
                onChanged: (enabled) {
                  bloc.add(UpdateCursorColor(enabled ? Colors.blue : null));
                },
              ),
              if (state.cursorColor != null) ...[
                const SizedBox(height: 8),
                ColorPickerProperty(
                  label: 'Cursor Color',
                  value: state.cursorColor!,
                  onChanged: (color) => bloc.add(UpdateCursorColor(color)),
                ),
              ],
            ],

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetSelectableTextConfig()),
            ),
          ],
        );
      },
    );
  }
}
