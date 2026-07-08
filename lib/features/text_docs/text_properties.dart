import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/text_bloc.dart';
import 'bloc/text_event.dart';
import 'bloc/text_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';

class TextProperties extends StatelessWidget {
  const TextProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TextConfigBloc, TextConfigState>(
      builder: (context, state) {
        final bloc = context.read<TextConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Content', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            TextFieldProperty(
              label: 'Text Value',
              value: state.text,
              onChanged: (v) => bloc.add(UpdateText(v)),
            ),
            const SizedBox(height: 16),

            Text('Typography', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Font Size',
              value: state.fontSize,
              min: 8,
              max: 72,
              onChanged: (v) => bloc.add(UpdateFontSize(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<FontWeight>(
              label: 'Font Weight',
              value: state.fontWeight,
              items: const {
                'Thin (100)': FontWeight.w100,
                'Normal (400)': FontWeight.w400,
                'Medium (500)': FontWeight.w500,
                'Bold (700)': FontWeight.w700,
                'Black (900)': FontWeight.w900,
              },
              onChanged: (v) => bloc.add(UpdateFontWeight(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Italic',
              value: state.isItalic,
              onChanged: (v) => bloc.add(const ToggleItalic()),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Letter Spacing',
              value: state.letterSpacing,
              min: -2,
              max: 10,
              onChanged: (v) => bloc.add(UpdateLetterSpacing(v)),
            ),
            const SizedBox(height: 16),

            Text('Appearance', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ColorPickerProperty(
              label: 'Color',
              value: state.color,
              onChanged: (v) => bloc.add(UpdateColor(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<TextDecoration>(
              label: 'Decoration',
              value: state.decoration,
              items: const {
                'None': TextDecoration.none,
                'Underline': TextDecoration.underline,
                'Line Through': TextDecoration.lineThrough,
                'Overline': TextDecoration.overline,
              },
              onChanged: (v) => bloc.add(UpdateDecoration(v)),
            ),
            const SizedBox(height: 16),

            Text('Layout', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            DropdownProperty<TextAlign>(
              label: 'Text Align',
              value: state.textAlign,
              items: const {
                'Start': TextAlign.start,
                'Center': TextAlign.center,
                'End': TextAlign.end,
                'Justify': TextAlign.justify,
              },
              onChanged: (v) => bloc.add(UpdateTextAlign(v)),
            ),
            const SizedBox(height: 8),
            DropdownProperty<TextOverflow>(
              label: 'Text Overflow',
              value: state.overflow,
              items: const {
                'Clip': TextOverflow.clip,
                'Ellipsis': TextOverflow.ellipsis,
                'Fade': TextOverflow.fade,
              },
              onChanged: (v) => bloc.add(UpdateOverflow(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Limit Max Lines',
              value: state.hasMaxLines,
              onChanged: (v) => bloc.add(const ToggleHasMaxLines()),
            ),
            if (state.hasMaxLines) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Max Lines',
                value: state.maxLines.toDouble(),
                min: 1,
                max: 10,
                onChanged: (v) => bloc.add(UpdateMaxLines(v.toInt())),
              ),
            ],

            const Divider(height: 32),
            OutlinedButton.icon(
              onPressed: () => bloc.add(const ResetTextConfig()),
              icon: const Icon(Icons.refresh),
              label: const Text('Reset to Defaults'),
            ),
          ],
        );
      },
    );
  }
}
