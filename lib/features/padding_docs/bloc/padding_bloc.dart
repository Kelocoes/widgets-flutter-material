import 'package:flutter_bloc/flutter_bloc.dart';
import 'padding_event.dart';
import 'padding_state.dart';

class PaddingConfigBloc extends Bloc<PaddingConfigEvent, PaddingConfigState> {
  PaddingConfigBloc() : super(const PaddingConfigState()) {
    on<UpdatePaddingType>((event, emit) => emit(state.copyWith(paddingType: event.value)));
    on<UpdatePaddingAll>((event, emit) => emit(state.copyWith(paddingAll: event.value)));
    on<UpdatePaddingHorizontal>((event, emit) => emit(state.copyWith(paddingHorizontal: event.value)));
    on<UpdatePaddingVertical>((event, emit) => emit(state.copyWith(paddingVertical: event.value)));
    on<UpdatePaddingLeft>((event, emit) => emit(state.copyWith(paddingLeft: event.value)));
    on<UpdatePaddingTop>((event, emit) => emit(state.copyWith(paddingTop: event.value)));
    on<UpdatePaddingRight>((event, emit) => emit(state.copyWith(paddingRight: event.value)));
    on<UpdatePaddingBottom>((event, emit) => emit(state.copyWith(paddingBottom: event.value)));
    on<ToggleDebugBorders>((event, emit) => emit(state.copyWith(showDebugBorders: !state.showDebugBorders)));
    on<ResetPaddingConfig>((event, emit) => emit(const PaddingConfigState()));
  }
}
