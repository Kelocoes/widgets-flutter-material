import 'package:flutter_bloc/flutter_bloc.dart';
import 'stack_event.dart';
import 'stack_state.dart';

class StackConfigBloc extends Bloc<StackConfigEvent, StackConfigState> {
  StackConfigBloc() : super(const StackConfigState()) {
    on<UpdateAlignment>((event, emit) => emit(state.copyWith(alignment: event.value)));
    on<UpdateFit>((event, emit) => emit(state.copyWith(fit: event.value)));
    on<UpdateClipBehavior>((event, emit) => emit(state.copyWith(clipBehavior: event.value)));
    on<UpdatePositionedTop>((event, emit) => emit(state.copyWith(positionedTop: event.value)));
    on<UpdatePositionedLeft>((event, emit) => emit(state.copyWith(positionedLeft: event.value)));
    on<UpdatePositionedWidth>((event, emit) => emit(state.copyWith(positionedWidth: event.value)));
    on<UpdatePositionedHeight>((event, emit) => emit(state.copyWith(positionedHeight: event.value)));
    on<ToggleDebugBorders>((event, emit) => emit(state.copyWith(showDebugBorders: !state.showDebugBorders)));
    on<ResetStackConfig>((event, emit) => emit(const StackConfigState()));
  }
}
