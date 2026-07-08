import 'package:flutter_bloc/flutter_bloc.dart';
import 'row_event.dart';
import 'row_state.dart';

class RowConfigBloc extends Bloc<RowConfigEvent, RowConfigState> {
  RowConfigBloc() : super(const RowConfigState()) {
    on<UpdateMainAxisAlignment>((event, emit) => emit(state.copyWith(mainAxisAlignment: event.value)));
    on<UpdateCrossAxisAlignment>((event, emit) => emit(state.copyWith(crossAxisAlignment: event.value)));
    on<UpdateMainAxisSize>((event, emit) => emit(state.copyWith(mainAxisSize: event.value)));
    on<UpdateSpacing>((event, emit) => emit(state.copyWith(spacing: event.value)));
    on<UpdateItem1Height>((event, emit) => emit(state.copyWith(item1Height: event.value)));
    on<UpdateItem2Height>((event, emit) => emit(state.copyWith(item2Height: event.value)));
    on<UpdateItem3Height>((event, emit) => emit(state.copyWith(item3Height: event.value)));
    on<ToggleDebugBorders>((event, emit) => emit(state.copyWith(showDebugBorders: !state.showDebugBorders)));
    on<ResetRowConfig>((event, emit) => emit(const RowConfigState()));
  }
}
