import 'package:flutter_bloc/flutter_bloc.dart';
import 'container_event.dart';
import 'container_state.dart';

class ContainerConfigBloc extends Bloc<ContainerConfigEvent, ContainerConfigState> {
  ContainerConfigBloc() : super(const ContainerConfigState()) {
    on<UpdateWidth>((event, emit) => emit(state.copyWith(width: event.value)));
    on<UpdateHeight>((event, emit) => emit(state.copyWith(height: event.value)));
    on<UpdateColor>((event, emit) => emit(state.copyWith(color: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<UpdatePaddingAll>((event, emit) => emit(state.copyWith(paddingAll: event.value)));
    on<UpdateMarginAll>((event, emit) => emit(state.copyWith(marginAll: event.value)));
    on<UpdateAlignment>((event, emit) => emit(state.copyWith(alignment: event.value)));
    on<ToggleShowChild>((event, emit) => emit(state.copyWith(showChild: !state.showChild)));
    on<ToggleDebugBorders>((event, emit) => emit(state.copyWith(showDebugBorders: !state.showDebugBorders)));
    on<ResetContainerConfig>((event, emit) => emit(const ContainerConfigState()));
  }
}
