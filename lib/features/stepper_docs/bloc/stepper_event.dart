import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

sealed class StepperConfigEvent extends Equatable {
  const StepperConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateType extends StepperConfigEvent {
  final StepperType value;
  const UpdateType(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateCurrentStep extends StepperConfigEvent {
  final int value;
  const UpdateCurrentStep(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateStepOneState extends StepperConfigEvent {
  final StepState value;
  const UpdateStepOneState(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateStepTwoState extends StepperConfigEvent {
  final StepState value;
  const UpdateStepTwoState(this.value);

  @override
  List<Object?> get props => [value];
}

class UpdateStepThreeState extends StepperConfigEvent {
  final StepState value;
  const UpdateStepThreeState(this.value);

  @override
  List<Object?> get props => [value];
}

class StepContinue extends StepperConfigEvent {
  const StepContinue();
}

class StepCancel extends StepperConfigEvent {
  const StepCancel();
}

class ResetStepperConfig extends StepperConfigEvent {
  const ResetStepperConfig();
}