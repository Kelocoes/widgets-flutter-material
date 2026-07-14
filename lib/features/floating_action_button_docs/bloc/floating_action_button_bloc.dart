import 'package:flutter_bloc/flutter_bloc.dart';
import 'floating_action_button_event.dart';
import 'floating_action_button_state.dart';

class FloatingActionButtonConfigBloc
    extends Bloc<FloatingActionButtonConfigEvent, FloatingActionButtonConfigState> {
  FloatingActionButtonConfigBloc() : super(const FloatingActionButtonConfigState()) {
    on<UpdateFabType>((event, emit) => emit(state.copyWith(fabType: event.value)));
    on<UpdateTooltip>((event, emit) => emit(state.copyWith(tooltip: event.value)));
    on<ToggleHasIcon>((event, emit) => emit(state.copyWith(hasIcon: !state.hasIcon)));
    on<UpdateSelectedIcon>((event, emit) => emit(state.copyWith(selectedIcon: event.value)));
    on<UpdateLabelText>((event, emit) => emit(state.copyWith(labelText: event.value)));
    on<UpdateBackgroundColor>((event, emit) => emit(state.copyWith(backgroundColor: event.value)));
    on<UpdateForegroundColor>((event, emit) => emit(state.copyWith(foregroundColor: event.value)));
    on<UpdateElevation>((event, emit) => emit(state.copyWith(elevation: event.value)));
    on<UpdateShapeType>((event, emit) => emit(state.copyWith(shapeType: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<ToggleIsEnabled>((event, emit) => emit(state.copyWith(isEnabled: !state.isEnabled)));
    on<ResetFloatingActionButtonConfig>((event, emit) => emit(const FloatingActionButtonConfigState()));
  }
}
