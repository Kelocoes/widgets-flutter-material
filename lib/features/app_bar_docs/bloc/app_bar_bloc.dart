import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_bar_event.dart';
import 'app_bar_state.dart';

class AppBarConfigBloc extends Bloc<AppBarConfigEvent, AppBarConfigState> {
  AppBarConfigBloc() : super(const AppBarConfigState()) {
    on<UpdateTitle>((event, emit) {
      emit(state.copyWith(title: event.value));
    });

    on<UpdateCenterTitle>((event, emit) {
      emit(state.copyWith(centerTitle: event.value));
    });

    on<UpdateElevation>((event, emit) {
      emit(state.copyWith(elevation: event.value));
    });

    on<UpdateToolbarHeight>((event, emit) {
      emit(state.copyWith(toolbarHeight: event.value));
    });

    on<UpdateTitleSpacing>((event, emit) {
      emit(state.copyWith(titleSpacing: event.value));
    });

    on<UpdateBackgroundColor>((event, emit) {
      emit(state.copyWith(backgroundColor: event.value));
    });

    on<UpdateForegroundColor>((event, emit) {
      emit(state.copyWith(foregroundColor: event.value));
    });

    on<UpdateShadowColor>((event, emit) {
      emit(state.copyWith(shadowColor: event.value));
    });

    on<UpdateShowLeading>((event, emit) {
      emit(state.copyWith(showLeading: event.value));
    });

    on<UpdateShowActions>((event, emit) {
      emit(state.copyWith(showActions: event.value));
    });

    on<ResetAppBarConfig>((event, emit) {
      emit(const AppBarConfigState());
    });
  }
}