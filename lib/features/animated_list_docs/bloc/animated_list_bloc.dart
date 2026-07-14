import 'package:flutter_bloc/flutter_bloc.dart';
import 'animated_list_event.dart';
import 'animated_list_state.dart';

class AnimatedListConfigBloc
    extends Bloc<AnimatedListConfigEvent, AnimatedListConfigState> {
  AnimatedListConfigBloc() : super(const AnimatedListConfigState()) {
    on<UpdateScrollDirection>((event, emit) {
      emit(state.copyWith(scrollDirection: event.scrollDirection));
    });

    on<UpdateReverse>((event, emit) {
      emit(state.copyWith(reverse: event.reverse));
    });

    on<UpdateAnimationDuration>((event, emit) {
      emit(state.copyWith(animationDurationMs: event.animationDurationMs));
    });

    on<ResetAnimatedListConfig>((event, emit) {
      emit(const AnimatedListConfigState());
    });
  }
}
