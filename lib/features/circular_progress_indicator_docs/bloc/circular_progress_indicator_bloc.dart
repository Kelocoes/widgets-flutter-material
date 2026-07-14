import 'package:flutter_bloc/flutter_bloc.dart';
import 'circular_progress_indicator_event.dart';
import 'circular_progress_indicator_state.dart';

class CircularProgressIndicatorConfigBloc
    extends Bloc<CircularProgressIndicatorConfigEvent, CircularProgressIndicatorConfigState> {
  CircularProgressIndicatorConfigBloc() : super(const CircularProgressIndicatorConfigState()) {
    on<UpdateIsIndeterminate>((event, emit) => emit(state.copyWith(isIndeterminate: event.value)));
    on<UpdateValue>((event, emit) => emit(state.copyWith(value: event.value)));
    on<UpdateStrokeWidth>((event, emit) => emit(state.copyWith(strokeWidth: event.value)));
    on<UpdateStrokeAlign>((event, emit) => emit(state.copyWith(strokeAlign: event.value)));
    on<UpdateStrokeCap>((event, emit) => emit(state.copyWith(strokeCap: event.value)));
    on<UpdateValueColor>((event, emit) => emit(state.copyWith(
          valueColor: event.value,
          nullValueColor: event.value == null,
        )));
    on<UpdateBackgroundColor>((event, emit) => emit(state.copyWith(
          backgroundColor: event.value,
          nullBackgroundColor: event.value == null,
        )));
    on<ResetCircularProgressIndicatorConfig>((event, emit) => emit(const CircularProgressIndicatorConfigState()));
  }
}
