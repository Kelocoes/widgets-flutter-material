import 'package:flutter_bloc/flutter_bloc.dart';
import 'button_event.dart';
import 'button_state.dart';

class ButtonConfigBloc extends Bloc<ButtonConfigEvent, ButtonConfigState> {
  ButtonConfigBloc() : super(const ButtonConfigState()) {
    on<UpdateButtonType>((event, emit) => emit(state.copyWith(buttonType: event.value)));
    on<UpdateLabelText>((event, emit) => emit(state.copyWith(labelText: event.value)));
    on<ToggleEnabled>((event, emit) => emit(state.copyWith(isEnabled: !state.isEnabled)));
    on<UpdateBackgroundColor>((event, emit) => emit(state.copyWith(backgroundColor: event.value)));
    on<UpdateForegroundColor>((event, emit) => emit(state.copyWith(foregroundColor: event.value)));
    on<UpdateElevation>((event, emit) => emit(state.copyWith(elevation: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<ToggleHasIcon>((event, emit) => emit(state.copyWith(hasIcon: !state.hasIcon)));
    on<UpdateSelectedIcon>((event, emit) => emit(state.copyWith(selectedIcon: event.value)));
    on<ResetButtonConfig>((event, emit) => emit(const ButtonConfigState()));
  }
}
