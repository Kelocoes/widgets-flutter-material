import 'package:flutter_bloc/flutter_bloc.dart';
import 'slider_event.dart';
import 'slider_state.dart';

class SliderConfigBloc extends Bloc<SliderConfigEvent, SliderConfigState> {
  SliderConfigBloc() : super(const SliderConfigState()) {
    on<UpdateValue>((event, emit) => emit(state.copyWith(value: event.value)));
    on<UpdateMin>((event, emit) => emit(state.copyWith(min: event.value)));
    on<UpdateMax>((event, emit) => emit(state.copyWith(max: event.value)));
    on<UpdateDivisions>((event, emit) => emit(state.copyWith(
          divisions: event.value,
          nullDivisions: event.value == null,
        )));
    on<UpdateActiveColor>((event, emit) => emit(state.copyWith(
          activeColor: event.value,
          nullActiveColor: event.value == null,
        )));
    on<UpdateInactiveColor>((event, emit) => emit(state.copyWith(
          inactiveColor: event.value,
          nullInactiveColor: event.value == null,
        )));
    on<UpdateLabel>((event, emit) => emit(state.copyWith(
          label: event.value,
          nullLabel: event.value == null,
        )));
    on<UpdateIsEnabled>((event, emit) => emit(state.copyWith(isEnabled: event.value)));
    on<ResetSliderConfig>((event, emit) => emit(const SliderConfigState()));
  }
}
