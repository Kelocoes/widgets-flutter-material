import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/stepper_bloc.dart';
import 'bloc/stepper_state.dart';
import 'bloc/stepper_event.dart';

class StepperPreview extends StatelessWidget {
  const StepperPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StepperConfigBloc, StepperConfigState>(
      builder: (context, state) {
        final bloc = context.read<StepperConfigBloc>();
        return Center(
          child: SingleChildScrollView(
            child: Stepper(
              type: state.type,
              currentStep: state.currentStep,
              onStepTapped: (step) => bloc.add(UpdateCurrentStep(step)),
              onStepContinue: () => bloc.add(const StepContinue()),
              onStepCancel: () => bloc.add(const StepCancel()),
              steps: [
                Step(
                  title: const Text('Account Creation'),
                  subtitle: const Text('Step 1 details'),
                  content: const Text('Configure your account credentials and password.'),
                  isActive: state.currentStep >= 0,
                  state: state.stepOneState,
                ),
                Step(
                  title: const Text('Profile Setup'),
                  subtitle: const Text('Step 2 details'),
                  content: const Text('Fill in your profile details, name, and bio.'),
                  isActive: state.currentStep >= 1,
                  state: state.stepTwoState,
                ),
                Step(
                  title: const Text('Review'),
                  subtitle: const Text('Final check'),
                  content: const Text('Verify that all settings are correct before submitting.'),
                  isActive: state.currentStep >= 2,
                  state: state.stepThreeState,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}