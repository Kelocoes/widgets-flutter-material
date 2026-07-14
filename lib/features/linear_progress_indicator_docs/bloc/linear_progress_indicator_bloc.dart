import 'package:flutter_bloc/flutter_bloc.dart';
import 'linear_progress_indicator_event.dart';
import 'linear_progress_indicator_state.dart';

class LinearProgressIndicatorConfigBloc
    extends Bloc<LinearProgressIndicatorConfigEvent, LinearProgressIndicatorConfigState> {
  LinearProgressIndicatorConfigBloc() : super(const LinearProgressIndicatorConfigState()) {
    on<UpdateIsIndeterminate>((event, emit) {
      emit(state.copyWith(isIndeterminate: event.value));
    });

    on<UpdateValue>((event, emit) {
      emit(state.copyWith(value: event.value));
    });

    on<UpdateMinHeight>((event, emit) {
      emit(state.copyWith(minHeight: event.value));
    });

    on<UpdateBorderRadius>((event, emit) {
      emit(state.copyWith(borderRadius: event.value));
    });

    on<UpdateValueColor>((event, emit) {
      if (event.value == null) {
        emit(state.copyWith(nullValueColor: true));
      } else {
        emit(state.copyWith(valueColor: event.value));
      }
    });

    on<UpdateBackgroundColor>((event, emit) {
      if (event.value == null) {
        emit(state.copyWith(nullBackgroundColor: true));
      } else {
        emit(state.copyWith(backgroundColor: event.value));
      }
    });

    on<ResetLinearProgressIndicatorConfig>((event, emit) {
      emit(const LinearProgressIndicatorConfigState());
    });
  }
}