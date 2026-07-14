import 'package:flutter_bloc/flutter_bloc.dart';
import 'grid_view_event.dart';
import 'grid_view_state.dart';

class GridViewConfigBloc extends Bloc<GridViewConfigEvent, GridViewConfigState> {
  GridViewConfigBloc() : super(const GridViewConfigState()) {
    on<UpdateCrossAxisCount>((event, emit) {
      emit(state.copyWith(crossAxisCount: event.value));
    });

    on<UpdateMainAxisSpacing>((event, emit) {
      emit(state.copyWith(mainAxisSpacing: event.value));
    });

    on<UpdateCrossAxisSpacing>((event, emit) {
      emit(state.copyWith(crossAxisSpacing: event.value));
    });

    on<UpdateChildAspectRatio>((event, emit) {
      emit(state.copyWith(childAspectRatio: event.value));
    });

    on<UpdateScrollDirection>((event, emit) {
      emit(state.copyWith(scrollDirection: event.value));
    });

    on<UpdateReverse>((event, emit) {
      emit(state.copyWith(reverse: event.value));
    });

    on<UpdateShowDebugBorders>((event, emit) {
      emit(state.copyWith(showDebugBorders: event.value));
    });

    on<ResetGridViewConfig>((event, emit) {
      emit(const GridViewConfigState());
    });
  }
}
