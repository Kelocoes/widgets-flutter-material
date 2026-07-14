import 'package:flutter_bloc/flutter_bloc.dart';
import 'navigation_bar_event.dart';
import 'navigation_bar_state.dart';

class NavigationBarConfigBloc extends Bloc<NavigationBarConfigEvent, NavigationBarConfigState> {
  NavigationBarConfigBloc() : super(const NavigationBarConfigState()) {
    on<UpdateSelectedIndex>((event, emit) {
      emit(state.copyWith(selectedIndex: event.value));
    });
    on<UpdateLabelBehavior>((event, emit) {
      emit(state.copyWith(labelBehavior: event.value));
    });
    on<UpdateHeight>((event, emit) {
      emit(state.copyWith(
        height: event.value,
        nullHeight: event.value == null,
      ));
    });
    on<UpdateElevation>((event, emit) {
      emit(state.copyWith(
        elevation: event.value,
        nullElevation: event.value == null,
      ));
    });
    on<UpdateBackgroundColor>((event, emit) {
      emit(state.copyWith(
        backgroundColor: event.value,
        nullBackgroundColor: event.value == null,
      ));
    });
    on<UpdateIndicatorColor>((event, emit) {
      emit(state.copyWith(
        indicatorColor: event.value,
        nullIndicatorColor: event.value == null,
      ));
    });
    on<ResetNavigationBarConfig>((event, emit) {
      emit(const NavigationBarConfigState());
    });
  }
}
