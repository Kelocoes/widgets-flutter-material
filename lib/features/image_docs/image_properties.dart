import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/image_bloc.dart';
import 'bloc/image_event.dart';
import 'bloc/image_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/text_field_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class ImageProperties extends StatelessWidget {
  const ImageProperties({super.key});

  static const Map<String, BoxFit> _fitOptions = {
    'fill': BoxFit.fill,
    'contain': BoxFit.contain,
    'cover': BoxFit.cover,
    'fitWidth': BoxFit.fitWidth,
    'fitHeight': BoxFit.fitHeight,
    'none': BoxFit.none,
    'scaleDown': BoxFit.scaleDown,
  };

  static const Map<String, Alignment> _alignmentOptions = {
    'topLeft': Alignment.topLeft,
    'topCenter': Alignment.topCenter,
    'topRight': Alignment.topRight,
    'centerLeft': Alignment.centerLeft,
    'center': Alignment.center,
    'centerRight': Alignment.centerRight,
    'bottomLeft': Alignment.bottomLeft,
    'bottomCenter': Alignment.bottomCenter,
    'bottomRight': Alignment.bottomRight,
  };

  static const Map<String, ImageRepeat> _repeatOptions = {
    'noRepeat': ImageRepeat.noRepeat,
    'repeat': ImageRepeat.repeat,
    'repeatX': ImageRepeat.repeatX,
    'repeatY': ImageRepeat.repeatY,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ImageConfigBloc, ImageConfigState>(
      builder: (context, state) {
        final bloc = context.read<ImageConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Source'),
            TextFieldProperty(
              label: 'Image URL',
              value: state.imageUrl,
              onChanged: (v) => bloc.add(UpdateImageUrl(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Layout'),
            SliderProperty(
              label: 'Width',
              value: state.width,
              min: 50,
              max: 350,
              onChanged: (v) => bloc.add(UpdateWidth(v)),
            ),
            const SizedBox(height: 16),
            SliderProperty(
              label: 'Height',
              value: state.height,
              min: 50,
              max: 350,
              onChanged: (v) => bloc.add(UpdateHeight(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Style & Alignment'),
            DropdownProperty<BoxFit>(
              label: 'Fit',
              value: state.fit,
              items: _fitOptions,
              onChanged: (v) => bloc.add(UpdateFit(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<Alignment>(
              label: 'Alignment',
              value: state.alignment,
              items: _alignmentOptions,
              onChanged: (v) => bloc.add(UpdateAlignment(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<ImageRepeat>(
              label: 'Repeat',
              value: state.repeat,
              items: _repeatOptions,
              onChanged: (v) => bloc.add(UpdateRepeat(v)),
            ),

            ResetButton(onReset: () => bloc.add(const ResetImageConfig())),
          ],
        );
      },
    );
  }
}
