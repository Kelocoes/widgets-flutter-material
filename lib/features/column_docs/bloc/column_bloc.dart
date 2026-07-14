import 'package:flutter_bloc/flutter_bloc.dart';
import 'column_event.dart';
import 'column_state.dart';

class ColumnConfigBloc extends Bloc<ColumnConfigEvent, ColumnConfigState> {
  ColumnConfigBloc() : super(const ColumnConfigState()) {
    on<UpdateMainAxisAlignment>((event, emit) => emit(state.copyWith(mainAxisAlignment: event.value)));
    on<UpdateCrossAxisAlignment>((event, emit) => emit(state.copyWith(crossAxisAlignment: event.value)));
    on<UpdateMainAxisSize>((event, emit) => emit(state.copyWith(mainAxisSize: event.value)));
    on<UpdateSpacing>((event, emit) => emit(state.copyWith(spacing: event.value)));
    on<UpdateItem1Width>((event, emit) => emit(state.copyWith(item1Width: event.value)));
    on<UpdateItem2Width>((event, emit) => emit(state.copyWith(item2Width: event.value)));
    on<UpdateItem3Width>((event, emit) => emit(state.copyWith(item3Width: event.value)));
    on<ToggleDebugBorders>((event, emit) => emit(state.copyWith(showDebugBorders: !state.showDebugBorders)));
    on<ResetColumnConfig>((event, emit) => emit(const ColumnConfigState()));
  }
}
