import 'package:flutter_bloc/flutter_bloc.dart';
import 'radio_event.dart';
import 'radio_state.dart';

class RadioConfigBloc extends Bloc<RadioConfigEvent, RadioConfigState> {
  RadioConfigBloc() : super(const RadioConfigState()) {
    on<UpdateGroupValue>((event, emit) => emit(state.copyWith(groupValue: event.value)));
    on<UpdateIsEnabled>((event, emit) => emit(state.copyWith(isEnabled: event.value)));
    on<UpdateActiveColor>((event, emit) => emit(state.copyWith(
          activeColor: event.value,
          nullActiveColor: event.value == null,
        )));
    on<UpdateToggleable>((event, emit) => emit(state.copyWith(toggleable: event.value)));
    on<UpdateMaterialTapTargetSize>((event, emit) => emit(state.copyWith(materialTapTargetSize: event.value)));
    on<UpdateSplashRadius>((event, emit) => emit(state.copyWith(
          splashRadius: event.value,
          nullSplashRadius: event.value == null,
        )));
    on<UpdateFillColor>((event, emit) => emit(state.copyWith(
          fillColor: event.value,
          nullFillColor: event.value == null,
        )));
    on<ResetRadioConfig>((event, emit) => emit(const RadioConfigState()));
  }
}
