import 'package:flutter_bloc/flutter_bloc.dart';
import 'stepper_event.dart';
import 'stepper_state.dart';

class StepperConfigBloc extends Bloc<StepperConfigEvent, StepperConfigState> {
  StepperConfigBloc() : super(const StepperConfigState()) {
    on<UpdateType>((event, emit) => emit(state.copyWith(type: event.value)));
    on<UpdateCurrentStep>((event, emit) => emit(state.copyWith(currentStep: event.value)));
    on<UpdateStepOneState>((event, emit) => emit(state.copyWith(stepOneState: event.value)));
    on<UpdateStepTwoState>((event, emit) => emit(state.copyWith(stepTwoState: event.value)));
    on<UpdateStepThreeState>((event, emit) => emit(state.copyWith(stepThreeState: event.value)));
    on<StepContinue>((event, emit) {
      if (state.currentStep < 2) {
        emit(state.copyWith(currentStep: state.currentStep + 1));
      }
    });
    on<StepCancel>((event, emit) {
      if (state.currentStep > 0) {
        emit(state.copyWith(currentStep: state.currentStep - 1));
      }
    });
    on<ResetStepperConfig>((event, emit) => emit(const StepperConfigState()));
  }
}