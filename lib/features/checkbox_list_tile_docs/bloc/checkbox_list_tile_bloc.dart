import 'package:flutter_bloc/flutter_bloc.dart';
import 'checkbox_list_tile_event.dart';
import 'checkbox_list_tile_state.dart';

class CheckboxListTileConfigBloc
    extends Bloc<CheckboxListTileConfigEvent, CheckboxListTileConfigState> {
  CheckboxListTileConfigBloc() : super(const CheckboxListTileConfigState()) {
    on<UpdateValue>((event, emit) => emit(state.copyWith(
          value: event.value,
          nullValue: event.value == null,
        )));
    on<UpdateTristate>((event, emit) => emit(state.copyWith(tristate: event.value)));
    on<UpdateTitle>((event, emit) => emit(state.copyWith(title: event.value)));
    on<UpdateSubtitle>((event, emit) => emit(state.copyWith(subtitle: event.value)));
    on<UpdateActiveColor>((event, emit) => emit(state.copyWith(
          activeColor: event.value,
          nullActiveColor: event.value == null,
        )));
    on<UpdateCheckColor>((event, emit) => emit(state.copyWith(
          checkColor: event.value,
          nullCheckColor: event.value == null,
        )));
    on<UpdateTileColor>((event, emit) => emit(state.copyWith(
          tileColor: event.value,
          nullTileColor: event.value == null,
        )));
    on<UpdateSelectedTileColor>((event, emit) => emit(state.copyWith(
          selectedTileColor: event.value,
          nullSelectedTileColor: event.value == null,
        )));
    on<UpdateSelected>((event, emit) => emit(state.copyWith(selected: event.value)));
    on<UpdateEnabled>((event, emit) => emit(state.copyWith(enabled: event.value)));
    on<UpdateControlAffinity>((event, emit) => emit(state.copyWith(controlAffinity: event.value)));
    on<UpdateAutofocus>((event, emit) => emit(state.copyWith(autofocus: event.value)));
    on<ResetCheckboxListTileConfig>((event, emit) => emit(const CheckboxListTileConfigState()));
  }
}
