import 'package:flutter_bloc/flutter_bloc.dart';
import 'dropdown_button_event.dart';
import 'dropdown_button_state.dart';

class DropdownButtonConfigBloc extends Bloc<DropdownButtonConfigEvent, DropdownButtonConfigState> {
  DropdownButtonConfigBloc() : super(const DropdownButtonConfigState()) {
    on<UpdateValue>((event, emit) => emit(state.copyWith(value: event.value)));
    on<UpdateIsEnabled>((event, emit) => emit(state.copyWith(isEnabled: event.value)));
    on<UpdateIsExpanded>((event, emit) => emit(state.copyWith(isExpanded: event.value)));
    on<UpdateIsDense>((event, emit) => emit(state.copyWith(isDense: event.value)));
    on<UpdateElevation>((event, emit) => emit(state.copyWith(elevation: event.value)));
    on<UpdateIconSize>((event, emit) => emit(state.copyWith(iconSize: event.value)));
    on<UpdateIconColor>((event, emit) => emit(state.copyWith(
          iconColor: event.value,
          nullIconColor: event.value == null,
        )));
    on<UpdateDropdownColor>((event, emit) => emit(state.copyWith(
          dropdownColor: event.value,
          nullDropdownColor: event.value == null,
        )));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(
          borderRadius: event.value,
          nullBorderRadius: event.value == null,
        )));
    on<ResetDropdownButtonConfig>((event, emit) => emit(const DropdownButtonConfigState()));
  }
}
