import 'package:flutter_bloc/flutter_bloc.dart';
import 'range_slider_event.dart';
import 'range_slider_state.dart';

class RangeSliderConfigBloc extends Bloc<RangeSliderConfigEvent, RangeSliderConfigState> {
  RangeSliderConfigBloc() : super(const RangeSliderConfigState()) {
    on<UpdateStartValue>((event, emit) => emit(state.copyWith(startValue: event.value)));
    on<UpdateEndValue>((event, emit) => emit(state.copyWith(endValue: event.value)));
    on<UpdateMin>((event, emit) => emit(state.copyWith(min: event.value)));
    on<UpdateMax>((event, emit) => emit(state.copyWith(max: event.value)));
    on<UpdateDivisions>((event, emit) => emit(state.copyWith(divisions: () => event.value)));
    on<UpdateIsEnabled>((event, emit) => emit(state.copyWith(isEnabled: event.value)));
    on<UpdateUseLabels>((event, emit) => emit(state.copyWith(useLabels: event.value)));
    on<UpdateHasActiveColor>((event, emit) => emit(state.copyWith(hasActiveColor: event.value)));
    on<UpdateActiveColor>((event, emit) => emit(state.copyWith(activeColor: event.value)));
    on<UpdateHasInactiveColor>((event, emit) => emit(state.copyWith(hasInactiveColor: event.value)));
    on<UpdateInactiveColor>((event, emit) => emit(state.copyWith(inactiveColor: event.value)));
    on<ResetRangeSliderConfig>((event, emit) => emit(const RangeSliderConfigState()));
  }
}
