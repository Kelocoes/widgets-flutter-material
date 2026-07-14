import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/future_builder_bloc.dart';
import 'bloc/future_builder_event.dart';
import 'bloc/future_builder_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class FutureBuilderProperties extends StatelessWidget {
  const FutureBuilderProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FutureBuilderConfigBloc, FutureBuilderConfigState>(
      builder: (context, state) {
        final bloc = context.read<FutureBuilderConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Asynchronous Configuration'),
            SliderProperty(
              label: 'Simulated Delay (seconds)',
              value: state.delaySeconds.toDouble(),
              min: 1.0,
              max: 5.0,
              onChanged: (v) => bloc.add(UpdateDelaySeconds(v.toInt())),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Simulate Error/Failure',
              value: state.shouldFail,
              onChanged: (v) => bloc.add(UpdateShouldFail(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Provide Initial Data',
              value: state.useInitialData,
              onChanged: (v) => bloc.add(UpdateUseInitialData(v)),
            ),

            const Divider(height: 32),
            ResetButton(
              onReset: () => bloc.add(const ResetFutureBuilderConfig()),
            ),
          ],
        );
      },
    );
  }
}
