import 'package:flutter_bloc/flutter_bloc.dart';
import 'draggable_event.dart';
import 'draggable_state.dart';

class DraggableConfigBloc extends Bloc<DraggableConfigEvent, DraggableConfigState> {
  DraggableConfigBloc() : super(const DraggableConfigState()) {
    on<UpdateAxis>((event, emit) {
      emit(state.copyWith(
        axis: event.axis,
        nullAxis: event.axis == null,
      ));
    });

    on<UpdateMaxSimultaneousDrags>((event, emit) {
      emit(state.copyWith(maxSimultaneousDrags: event.maxSimultaneousDrags));
    });

    on<UpdateFeedbackOpacity>((event, emit) {
      emit(state.copyWith(feedbackOpacity: event.feedbackOpacity));
    });

    on<UpdateDragAnchorStrategy>((event, emit) {
      emit(state.copyWith(dragAnchorStrategy: event.dragAnchorStrategy));
    });

    on<ResetDraggableConfig>((event, emit) {
      emit(const DraggableConfigState());
    });
  }
}
