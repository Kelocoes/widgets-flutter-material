import 'package:flutter_bloc/flutter_bloc.dart';
import 'checkbox_event.dart';
import 'checkbox_state.dart';

class CheckboxConfigBloc extends Bloc<CheckboxConfigEvent, CheckboxConfigState> {
  CheckboxConfigBloc() : super(const CheckboxConfigState()) {
    on<UpdateValue>((event, emit) => emit(state.copyWith(
          value: event.value,
          nullValue: event.value == null,
        )));
    on<UpdateActiveColor>((event, emit) => emit(state.copyWith(
          activeColor: event.value,
          nullActiveColor: event.value == null,
        )));
    on<UpdateCheckColor>((event, emit) => emit(state.copyWith(
          checkColor: event.value,
          nullCheckColor: event.value == null,
        )));
    on<UpdateTristate>((event, emit) => emit(state.copyWith(tristate: event.value)));
    on<UpdateAutofocus>((event, emit) => emit(state.copyWith(autofocus: event.value)));
    on<ResetCheckboxConfig>((event, emit) => emit(const CheckboxConfigState()));
  }
}
