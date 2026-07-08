import 'package:flutter_bloc/flutter_bloc.dart';
import 'switch_event.dart';
import 'switch_state.dart';

class SwitchConfigBloc extends Bloc<SwitchConfigEvent, SwitchConfigState> {
  SwitchConfigBloc() : super(const SwitchConfigState()) {
    on<UpdateValue>((event, emit) => emit(state.copyWith(value: event.value)));
    on<UpdateIsEnabled>((event, emit) => emit(state.copyWith(isEnabled: event.value)));
    on<UpdateActiveColor>((event, emit) => emit(state.copyWith(
          activeColor: event.value,
          nullActiveColor: event.value == null,
        )));
    on<UpdateActiveTrackColor>((event, emit) => emit(state.copyWith(
          activeTrackColor: event.value,
          nullActiveTrackColor: event.value == null,
        )));
    on<UpdateInactiveThumbColor>((event, emit) => emit(state.copyWith(
          inactiveThumbColor: event.value,
          nullInactiveThumbColor: event.value == null,
        )));
    on<UpdateInactiveTrackColor>((event, emit) => emit(state.copyWith(
          inactiveTrackColor: event.value,
          nullInactiveTrackColor: event.value == null,
        )));
    on<ResetSwitchConfig>((event, emit) => emit(const SwitchConfigState()));
  }
}
