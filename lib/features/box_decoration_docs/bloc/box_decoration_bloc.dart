import 'package:flutter_bloc/flutter_bloc.dart';
import 'box_decoration_event.dart';
import 'box_decoration_state.dart';

class BoxDecorationConfigBloc
    extends Bloc<BoxDecorationConfigEvent, BoxDecorationConfigState> {
  BoxDecorationConfigBloc() : super(const BoxDecorationConfigState()) {
    on<UpdateColor>((event, emit) => emit(state.copyWith(color: event.value)));
    on<UpdateShape>((event, emit) => emit(state.copyWith(shape: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<UpdateBorderWidth>((event, emit) => emit(state.copyWith(borderWidth: event.value)));
    on<UpdateBorderColor>((event, emit) => emit(state.copyWith(borderColor: event.value)));
    on<UpdateBorderStyle>((event, emit) => emit(state.copyWith(borderStyle: event.value)));
    on<UpdateBoxShadowEnabled>((event, emit) => emit(state.copyWith(boxShadowEnabled: event.value)));
    on<UpdateBoxShadowBlurRadius>((event, emit) => emit(state.copyWith(boxShadowBlurRadius: event.value)));
    on<UpdateBoxShadowSpreadRadius>((event, emit) => emit(state.copyWith(boxShadowSpreadRadius: event.value)));
    on<UpdateBoxShadowColor>((event, emit) => emit(state.copyWith(boxShadowColor: event.value)));
    on<UpdateBoxShadowOffsetX>((event, emit) => emit(state.copyWith(boxShadowOffsetX: event.value)));
    on<UpdateBoxShadowOffsetY>((event, emit) => emit(state.copyWith(boxShadowOffsetY: event.value)));
    on<ResetBoxDecorationConfig>((event, emit) => emit(const BoxDecorationConfigState()));
  }
}
