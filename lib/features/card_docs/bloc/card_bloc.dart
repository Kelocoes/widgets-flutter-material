import 'package:flutter_bloc/flutter_bloc.dart';
import 'card_event.dart';
import 'card_state.dart';

class CardConfigBloc extends Bloc<CardConfigEvent, CardConfigState> {
  CardConfigBloc() : super(const CardConfigState()) {
    on<UpdateElevation>((event, emit) => emit(state.copyWith(elevation: event.value)));
    on<UpdateShadowColor>((event, emit) => emit(state.copyWith(shadowColor: event.value)));
    on<UpdateColor>((event, emit) => emit(state.copyWith(color: event.value)));
    on<UpdateClipBehavior>((event, emit) => emit(state.copyWith(clipBehavior: event.value)));
    on<UpdateMarginAll>((event, emit) => emit(state.copyWith(marginAll: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<ToggleShowActions>((event, emit) => emit(state.copyWith(showActions: !state.showActions)));
    on<UpdateAction1Label>((event, emit) => emit(state.copyWith(action1Label: event.value)));
    on<UpdateAction2Label>((event, emit) => emit(state.copyWith(action2Label: event.value)));
    on<ResetCardConfig>((event, emit) => emit(const CardConfigState()));
  }
}
