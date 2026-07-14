import 'package:flutter_bloc/flutter_bloc.dart';
import 'snack_bar_event.dart';
import 'snack_bar_state.dart';

class SnackBarConfigBloc extends Bloc<SnackBarConfigEvent, SnackBarConfigState> {
  SnackBarConfigBloc() : super(const SnackBarConfigState()) {
    on<UpdateMessage>((event, emit) {
      emit(state.copyWith(message: event.value));
    });

    on<UpdateActionLabel>((event, emit) {
      emit(state.copyWith(actionLabel: event.value));
    });

    on<UpdateBehavior>((event, emit) {
      emit(state.copyWith(behavior: event.value));
    });

    on<UpdateBackgroundColor>((event, emit) {
      if (event.value == null) {
        emit(state.copyWith(nullBackgroundColor: true));
      } else {
        emit(state.copyWith(backgroundColor: event.value));
      }
    });

    on<UpdateShowCloseIcon>((event, emit) {
      emit(state.copyWith(showCloseIcon: event.value));
    });

    on<UpdateCloseIconColor>((event, emit) {
      if (event.value == null) {
        emit(state.copyWith(nullCloseIconColor: true));
      } else {
        emit(state.copyWith(closeIconColor: event.value));
      }
    });

    on<UpdateDurationSeconds>((event, emit) {
      emit(state.copyWith(durationSeconds: event.value));
    });

    on<ResetSnackBarConfig>((event, emit) {
      emit(const SnackBarConfigState());
    });
  }
}
