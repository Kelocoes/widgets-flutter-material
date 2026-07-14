import 'package:flutter_bloc/flutter_bloc.dart';
import 'expanded_event.dart';
import 'expanded_state.dart';

class ExpandedConfigBloc extends Bloc<ExpandedConfigEvent, ExpandedConfigState> {
  ExpandedConfigBloc() : super(const ExpandedConfigState()) {
    on<UpdateIsFlexible>((event, emit) => emit(state.copyWith(isFlexible: event.value)));
    on<UpdateFlex>((event, emit) => emit(state.copyWith(flex: event.value)));
    on<UpdateFit>((event, emit) => emit(state.copyWith(fit: event.value)));
    on<UpdateChild3Flex>((event, emit) => emit(state.copyWith(child3Flex: event.value)));
    on<UpdateChildIntrinsicWidth>((event, emit) => emit(state.copyWith(childIntrinsicWidth: event.value)));
    on<UpdateShowDebugBorders>((event, emit) => emit(state.copyWith(showDebugBorders: event.value)));
    on<ResetExpandedConfig>((event, emit) => emit(const ExpandedConfigState()));
  }
}
