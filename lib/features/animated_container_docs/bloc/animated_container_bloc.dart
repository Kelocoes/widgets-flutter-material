import 'package:flutter_bloc/flutter_bloc.dart';
import 'animated_container_event.dart';
import 'animated_container_state.dart';

class AnimatedContainerConfigBloc
    extends Bloc<AnimatedContainerConfigEvent, AnimatedContainerConfigState> {
  AnimatedContainerConfigBloc() : super(const AnimatedContainerConfigState()) {
    on<UpdateDurationMs>((event, emit) => emit(state.copyWith(durationMs: event.value)));
    on<UpdateCurveName>((event, emit) => emit(state.copyWith(curveName: event.value)));
    on<UpdateWidth>((event, emit) => emit(state.copyWith(width: event.value)));
    on<UpdateHeight>((event, emit) => emit(state.copyWith(height: event.value)));
    on<UpdateColor>((event, emit) => emit(state.copyWith(color: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<UpdateBorderWidth>((event, emit) => emit(state.copyWith(borderWidth: event.value)));
    on<UpdateBorderColor>((event, emit) => emit(state.copyWith(borderColor: event.value)));
    on<UpdateAlignment>((event, emit) => emit(state.copyWith(alignment: event.value)));
    on<UpdatePadding>((event, emit) => emit(state.copyWith(padding: event.value)));
    on<ResetAnimatedContainerConfig>(
        (event, emit) => emit(const AnimatedContainerConfigState()));
  }
}
