import 'bloc/stepper_state.dart';
import 'package:flutter/material.dart';

class StepperCodeGenerator {
  static String generate(StepperConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Stepper(');
    if (state.type != StepperType.vertical) {
      buffer.writeln('  type: StepperType.,');
    }
    buffer.writeln('  currentStep: ,');
    buffer.writeln('  onStepTapped: (int step) {');
    buffer.writeln('    // Handle step tap');
    buffer.writeln('  },');
    buffer.writeln('  onStepContinue: () {');
    buffer.writeln('    // Handle continue');
    buffer.writeln('  },');
    buffer.writeln('  onStepCancel: () {');
    buffer.writeln('    // Handle cancel');
    buffer.writeln('  },');
    buffer.writeln('  steps: [');
    
    // Step 1
    buffer.writeln('    Step(');
    buffer.writeln("      title: const Text('Account Creation'),");
    buffer.writeln("      content: const Text('Configure your account credentials.'),");
    if (state.stepOneState != StepState.indexed) {
      buffer.writeln('      state: StepState.,');
    }
    buffer.writeln('      isActive: ,');
    buffer.writeln('    ),');
    
    // Step 2
    buffer.writeln('    Step(');
    buffer.writeln("      title: const Text('Profile Setup'),");
    buffer.writeln("      content: const Text('Fill in your profile details.'),");
    if (state.stepTwoState != StepState.indexed) {
      buffer.writeln('      state: StepState.,');
    }
    buffer.writeln('      isActive: ,');
    buffer.writeln('    ),');
    
    // Step 3
    buffer.writeln('    Step(');
    buffer.writeln("      title: const Text('Review'),");
    buffer.writeln("      content: const Text('Verify and submit.'),");
    if (state.stepThreeState != StepState.indexed) {
      buffer.writeln('      state: StepState.,');
    }
    buffer.writeln('      isActive: ,');
    buffer.writeln('    ),');
    
    buffer.writeln('  ],');
    buffer.write(')');
    return buffer.toString();
  }
}