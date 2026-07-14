import 'package:flutter_bloc/flutter_bloc.dart';
import 'expansion_tile_event.dart';
import 'expansion_tile_state.dart';

class ExpansionTileConfigBloc
    extends Bloc<ExpansionTileConfigEvent, ExpansionTileConfigState> {
  ExpansionTileConfigBloc() : super(const ExpansionTileConfigState()) {
    on<UpdateTitle>((event, emit) {
      emit(state.copyWith(title: event.value));
    });

    on<UpdateSubtitle>((event, emit) {
      emit(state.copyWith(subtitle: event.value));
    });

    on<UpdateInitiallyExpanded>((event, emit) {
      emit(state.copyWith(initiallyExpanded: event.value));
    });

    on<UpdateChildrenPadding>((event, emit) {
      emit(state.copyWith(childrenPadding: event.value));
    });

    on<UpdateTilePadding>((event, emit) {
      emit(state.copyWith(tilePadding: event.value));
    });

    on<UpdateControlAffinity>((event, emit) {
      emit(state.copyWith(controlAffinity: event.value));
    });

    on<UpdateBackgroundColor>((event, emit) {
      emit(state.copyWith(backgroundColor: event.value));
    });

    on<UpdateCollapsedBackgroundColor>((event, emit) {
      emit(state.copyWith(collapsedBackgroundColor: event.value));
    });

    on<UpdateTextColor>((event, emit) {
      emit(state.copyWith(textColor: event.value));
    });

    on<UpdateCollapsedTextColor>((event, emit) {
      emit(state.copyWith(collapsedTextColor: event.value));
    });

    on<UpdateIconColor>((event, emit) {
      emit(state.copyWith(iconColor: event.value));
    });

    on<UpdateCollapsedIconColor>((event, emit) {
      emit(state.copyWith(collapsedIconColor: event.value));
    });

    on<UpdateShowDebugBorders>((event, emit) {
      emit(state.copyWith(showDebugBorders: event.value));
    });

    on<ResetExpansionTileConfig>((event, emit) {
      emit(const ExpansionTileConfigState());
    });
  }
}