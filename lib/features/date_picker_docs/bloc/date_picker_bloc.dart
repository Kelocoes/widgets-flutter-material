import 'package:flutter_bloc/flutter_bloc.dart';
import 'date_picker_event.dart';
import 'date_picker_state.dart';

class DatePickerConfigBloc extends Bloc<DatePickerConfigEvent, DatePickerConfigState> {
  DatePickerConfigBloc() : super(DatePickerConfigState()) {
    on<UpdateInitialCalendarMode>((event, emit) => emit(state.copyWith(initialCalendarMode: event.value)));
    on<UpdateSelectedDate>((event, emit) => emit(state.copyWith(selectedDate: event.value)));
    on<UpdateEntryMode>((event, emit) => emit(state.copyWith(entryMode: event.value)));
    on<ResetDatePickerConfig>((event, emit) => emit(DatePickerConfigState()));
  }
}
