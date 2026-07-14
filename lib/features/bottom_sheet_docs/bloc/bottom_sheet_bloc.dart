import 'package:flutter_bloc/flutter_bloc.dart';
import 'bottom_sheet_event.dart';
import 'bottom_sheet_state.dart';

class BottomSheetConfigBloc extends Bloc<BottomSheetConfigEvent, BottomSheetConfigState> {
  BottomSheetConfigBloc() : super(const BottomSheetConfigState()) {
    on<UpdateEnableDrag>((event, emit) {
      emit(state.copyWith(enableDrag: event.value));
    });

    on<UpdateIsDismissible>((event, emit) {
      emit(state.copyWith(isDismissible: event.value));
    });

    on<UpdateShowDragHandle>((event, emit) {
      emit(state.copyWith(showDragHandle: event.value));
    });

    on<UpdateUseSafeArea>((event, emit) {
      emit(state.copyWith(useSafeArea: event.value));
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

    on<ResetBottomSheetConfig>((event, emit) {
      emit(const BottomSheetConfigState());
    });
  }
}
