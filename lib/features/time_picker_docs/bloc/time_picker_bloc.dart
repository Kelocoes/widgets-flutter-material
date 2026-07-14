import 'package:flutter_bloc/flutter_bloc.dart';
import 'time_picker_event.dart';
import 'time_picker_state.dart';

class TimePickerConfigBloc extends Bloc<TimePickerConfigEvent, TimePickerConfigState> {
  TimePickerConfigBloc() : super(const TimePickerConfigState()) {
    on<UpdateHour>((event, emit) => emit(state.copyWith(hour: event.value)));
    on<UpdateMinute>((event, emit) => emit(state.copyWith(minute: event.value)));
    on<UpdateEntryMode>((event, emit) => emit(state.copyWith(entryMode: event.value)));
    on<UpdateHelpText>((event, emit) => emit(state.copyWith(helpText: event.value)));
    on<UpdateCancelText>((event, emit) => emit(state.copyWith(cancelText: event.value)));
    on<UpdateConfirmText>((event, emit) => emit(state.copyWith(confirmText: event.value)));
    on<UpdateOrientation>((event, emit) => emit(state.copyWith(
          orientation: event.value,
          nullOrientation: event.value == null,
        )));
    on<ResetTimePickerConfig>((event, emit) => emit(const TimePickerConfigState()));
  }
}