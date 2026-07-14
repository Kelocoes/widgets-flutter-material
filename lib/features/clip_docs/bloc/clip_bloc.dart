import 'package:flutter_bloc/flutter_bloc.dart';
import 'clip_event.dart';
import 'clip_state.dart';

class ClipConfigBloc extends Bloc<ClipConfigEvent, ClipConfigState> {
  ClipConfigBloc() : super(const ClipConfigState()) {
    on<UpdateClipType>((event, emit) {
      emit(state.copyWith(clipType: event.value));
    });
    on<UpdateBorderRadius>((event, emit) {
      emit(state.copyWith(borderRadius: event.value));
    });
    on<UpdateClipBehavior>((event, emit) {
      emit(state.copyWith(clipBehavior: event.value));
    });
    on<ResetClipConfig>((event, emit) {
      emit(const ClipConfigState());
    });
  }
}
