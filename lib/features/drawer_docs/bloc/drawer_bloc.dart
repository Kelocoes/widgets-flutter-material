import 'package:flutter_bloc/flutter_bloc.dart';
import 'drawer_event.dart';
import 'drawer_state.dart';

class DrawerConfigBloc extends Bloc<DrawerConfigEvent, DrawerConfigState> {
  DrawerConfigBloc() : super(const DrawerConfigState()) {
    on<UpdateElevation>((event, emit) => emit(state.copyWith(elevation: event.value)));
    on<UpdateBackgroundColor>((event, emit) => emit(state.copyWith(backgroundColor: event.value)));
    on<UpdateShadowColor>((event, emit) => emit(state.copyWith(shadowColor: event.value)));
    on<UpdateSurfaceTintColor>((event, emit) => emit(state.copyWith(surfaceTintColor: event.value)));
    on<UpdateWidth>((event, emit) => emit(state.copyWith(width: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<UpdateClipBehavior>((event, emit) => emit(state.copyWith(clipBehavior: event.value)));
    on<ToggleDrawerOpen>((event, emit) => emit(state.copyWith(showDrawer: !state.showDrawer)));
    on<ResetDrawerConfig>((event, emit) => emit(const DrawerConfigState()));
  }
}
