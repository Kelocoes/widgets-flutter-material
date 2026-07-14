import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class StepperConfigState extends Equatable {
  final StepperType type;
  final int currentStep;
  final StepState stepOneState;
  final StepState stepTwoState;
  final StepState stepThreeState;

  const StepperConfigState({
    this.type = StepperType.vertical,
    this.currentStep = 0,
    this.stepOneState = StepState.indexed,
    this.stepTwoState = StepState.indexed,
    this.stepThreeState = StepState.indexed,
  });

  StepperConfigState copyWith({
    StepperType? type,
    int? currentStep,
    StepState? stepOneState,
    StepState? stepTwoState,
    StepState? stepThreeState,
  }) {
    return StepperConfigState(
      type: type ?? this.type,
      currentStep: currentStep ?? this.currentStep,
      stepOneState: stepOneState ?? this.stepOneState,
      stepTwoState: stepTwoState ?? this.stepTwoState,
      stepThreeState: stepThreeState ?? this.stepThreeState,
    );
  }

  @override
  List<Object?> get props => [
        type,
        currentStep,
        stepOneState,
        stepTwoState,
        stepThreeState,
      ];
}