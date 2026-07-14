import 'package:flutter_bloc/flutter_bloc.dart';
import 'alert_dialog_event.dart';
import 'alert_dialog_state.dart';

class AlertDialogConfigBloc
    extends Bloc<AlertDialogConfigEvent, AlertDialogConfigState> {
  AlertDialogConfigBloc() : super(const AlertDialogConfigState()) {
    on<UpdateTitle>((event, emit) {
      emit(state.copyWith(title: event.value));
    });

    on<UpdateContent>((event, emit) {
      emit(state.copyWith(content: event.value));
    });

    on<UpdateBackgroundColor>((event, emit) {
      if (event.value == null) {
        emit(state.copyWith(nullBackgroundColor: true));
      } else {
        emit(state.copyWith(backgroundColor: event.value));
      }
    });

    on<UpdateElevation>((event, emit) {
      emit(state.copyWith(elevation: event.value));
    });

    on<UpdateScrollable>((event, emit) {
      emit(state.copyWith(scrollable: event.value));
    });

    on<UpdateShowIcon>((event, emit) {
      emit(state.copyWith(showIcon: event.value));
    });

    on<UpdateIconColor>((event, emit) {
      if (event.value == null) {
        emit(state.copyWith(nullIconColor: true));
      } else {
        emit(state.copyWith(iconColor: event.value));
      }
    });

    on<ResetAlertDialogConfig>((event, emit) {
      emit(const AlertDialogConfigState());
    });
  }
}
