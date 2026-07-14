import 'package:flutter_bloc/flutter_bloc.dart';
import 'refresh_indicator_event.dart';
import 'refresh_indicator_state.dart';

class RefreshIndicatorConfigBloc
    extends Bloc<RefreshIndicatorConfigEvent, RefreshIndicatorConfigState> {
  RefreshIndicatorConfigBloc() : super(const RefreshIndicatorConfigState()) {
    on<UpdateColor>((event, emit) {
      emit(state.copyWith(
        color: event.color,
        nullColor: event.color == null,
      ));
    });

    on<UpdateBackgroundColor>((event, emit) {
      emit(state.copyWith(
        backgroundColor: event.backgroundColor,
        nullBackgroundColor: event.backgroundColor == null,
      ));
    });

    on<UpdateStrokeWidth>((event, emit) {
      emit(state.copyWith(strokeWidth: event.strokeWidth));
    });

    on<UpdateDisplacement>((event, emit) {
      emit(state.copyWith(displacement: event.displacement));
    });

    on<UpdateEdgeOffset>((event, emit) {
      emit(state.copyWith(edgeOffset: event.edgeOffset));
    });

    on<UpdateTriggerMode>((event, emit) {
      emit(state.copyWith(triggerMode: event.triggerMode));
    });

    on<ResetRefreshIndicatorConfig>((event, emit) {
      emit(const RefreshIndicatorConfigState());
    });
  }
}
