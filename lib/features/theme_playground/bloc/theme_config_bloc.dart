import 'package:flutter_bloc/flutter_bloc.dart';
import 'theme_config_event.dart';
import 'theme_config_state.dart';

class ThemeConfigBloc extends Bloc<ThemeConfigEvent, ThemeConfigState> {
  ThemeConfigBloc() : super(ThemeConfigState.initial()) {
    on<UpdateSeedColor>((event, emit) {
      emit(state.copyWith(seedColor: event.color));
    });

    on<ToggleBrightness>((event, emit) {
      emit(state.copyWith(isDark: !state.isDark));
    });

    on<UpdateFontFamily>((event, emit) {
      emit(state.copyWith(fontFamily: event.fontFamily));
    });

    on<UpdateBorderRadius>((event, emit) {
      emit(state.copyWith(borderRadius: event.borderRadius));
    });

    on<UpdateDefaultPadding>((event, emit) {
      emit(state.copyWith(defaultPadding: event.defaultPadding));
    });

    on<UpdateCardMargin>((event, emit) {
      emit(state.copyWith(cardMargin: event.cardMargin));
    });

    on<UpdateActivePage>((event, emit) {
      emit(state.copyWith(activePage: event.activePage));
    });

    on<ResetTheme>((event, emit) {
      emit(ThemeConfigState.initial());
    });
  }
}
