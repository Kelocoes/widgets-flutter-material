import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/stepper_bloc.dart';
import 'bloc/stepper_event.dart';
import 'bloc/stepper_state.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class StepperProperties extends StatelessWidget {
  const StepperProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StepperConfigBloc, StepperConfigState>(
      builder: (context, state) {
        final bloc = context.read<StepperConfigBloc>();

        final stepStates = const {
          'Indexed': StepState.indexed,
          'Editing': StepState.editing,
          'Complete': StepState.complete,
          'Disabled': StepState.disabled,
          'Error': StepState.error,
        };

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('General'),
            DropdownProperty<StepperType>(
              label: 'Orientation Type',
              value: state.type,
              items: const {
                'Vertical': StepperType.vertical,
                'Horizontal': StepperType.horizontal,
              },
              onChanged: (v) => bloc.add(UpdateType(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<int>(
              label: 'Current Step Index',
              value: state.currentStep,
              items: const {
                'Step 1': 0,
                'Step 2': 1,
                'Step 3': 2,
              },
              onChanged: (v) => bloc.add(UpdateCurrentStep(v)),
            ),
            const SizedBox(height: 24),

            const PropertySectionHeader('Step States'),
            DropdownProperty<StepState>(
              label: 'Step 1 State',
              value: state.stepOneState,
              items: stepStates,
              onChanged: (v) => bloc.add(UpdateStepOneState(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<StepState>(
              label: 'Step 2 State',
              value: state.stepTwoState,
              items: stepStates,
              onChanged: (v) => bloc.add(UpdateStepTwoState(v)),
            ),
            const SizedBox(height: 16),
            DropdownProperty<StepState>(
              label: 'Step 3 State',
              value: state.stepThreeState,
              items: stepStates,
              onChanged: (v) => bloc.add(UpdateStepThreeState(v)),
            ),
            const SizedBox(height: 24),
            ResetButton(onReset: () => bloc.add(const ResetStepperConfig())),
          ],
        );
      },
    );
  }
}