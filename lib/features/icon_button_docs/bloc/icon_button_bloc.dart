import 'package:flutter_bloc/flutter_bloc.dart';
import 'icon_button_event.dart';
import 'icon_button_state.dart';

class IconButtonConfigBloc extends Bloc<IconButtonConfigEvent, IconButtonConfigState> {
  IconButtonConfigBloc() : super(const IconButtonConfigState()) {
    on<UpdateSelectedIcon>((event, emit) => emit(state.copyWith(selectedIcon: event.value)));
    on<UpdateIconSize>((event, emit) => emit(state.copyWith(iconSize: event.value)));
    on<UpdateHasCustomColor>((event, emit) => emit(state.copyWith(hasCustomColor: event.value)));
    on<UpdateIconColor>((event, emit) => emit(state.copyWith(iconColor: event.value)));
    on<UpdateIsEnabled>((event, emit) => emit(state.copyWith(isEnabled: event.value)));
    on<UpdateTooltip>((event, emit) => emit(state.copyWith(tooltip: event.value)));
    on<UpdateButtonType>((event, emit) => emit(state.copyWith(buttonType: event.value)));
    on<ResetIconButtonConfig>((event, emit) => emit(const IconButtonConfigState()));
  }
}
