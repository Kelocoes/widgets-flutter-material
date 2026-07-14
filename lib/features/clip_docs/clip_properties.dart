import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/clip_bloc.dart';
import 'bloc/clip_event.dart';
import 'bloc/clip_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class ClipProperties extends StatelessWidget {
  const ClipProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClipConfigBloc, ClipConfigState>(
      builder: (context, state) {
        final bloc = context.read<ClipConfigBloc>();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Clip Type'),
            DropdownProperty<ClipType>(
              label: 'Shape',
              value: state.clipType,
              items: const {
                'Rounded Rectangle (ClipRRect)': ClipType.rrect,
                'Oval (ClipOval)': ClipType.oval,
              },
              onChanged: (v) => bloc.add(UpdateClipType(v)),
            ),
            const SizedBox(height: 16),
            if (state.clipType == ClipType.rrect) ...[
              SliderProperty(
                label: 'Border Radius',
                value: state.borderRadius,
                min: 0.0,
                max: 100.0,
                onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
              ),
              const SizedBox(height: 16),
            ],
            const PropertySectionHeader('Behavior'),
            DropdownProperty<Clip>(
              label: 'Clip Behavior',
              value: state.clipBehavior,
              items: const {
                'Anti-Alias': Clip.antiAlias,
                'Anti-Alias with Save Layer': Clip.antiAliasWithSaveLayer,
                'Hard Edge': Clip.hardEdge,
                'None': Clip.none,
              },
              onChanged: (v) => bloc.add(UpdateClipBehavior(v)),
            ),
            const SizedBox(height: 24),
            ResetButton(onReset: () => bloc.add(const ResetClipConfig())),
          ],
        );
      },
    );
  }
}
