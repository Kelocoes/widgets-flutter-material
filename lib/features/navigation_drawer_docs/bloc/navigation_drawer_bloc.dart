import 'package:flutter_bloc/flutter_bloc.dart';
import 'navigation_drawer_event.dart';
import 'navigation_drawer_state.dart';

class NavigationDrawerConfigBloc
    extends Bloc<NavigationDrawerConfigEvent, NavigationDrawerConfigState> {
  NavigationDrawerConfigBloc() : super(const NavigationDrawerConfigState()) {
    on<UpdateSelectedIndex>((event, emit) => emit(state.copyWith(selectedIndex: event.value)));
    on<UpdateElevation>((event, emit) => emit(state.copyWith(elevation: event.value)));
    on<UpdateBackgroundColor>((event, emit) => emit(state.copyWith(backgroundColor: event.value, nullBackgroundColor: event.value == null)));
    on<UpdateShadowColor>((event, emit) => emit(state.copyWith(shadowColor: event.value, nullShadowColor: event.value == null)));
    on<UpdateSurfaceTintColor>((event, emit) => emit(state.copyWith(surfaceTintColor: event.value, nullSurfaceTintColor: event.value == null)));
    on<UpdateClipBehavior>((event, emit) => emit(state.copyWith(clipBehavior: event.value)));
    on<ToggleShowDrawer>((event, emit) => emit(state.copyWith(showDrawer: !state.showDrawer)));
    on<ResetNavigationDrawerConfig>((event, emit) => emit(const NavigationDrawerConfigState()));
  }
}
