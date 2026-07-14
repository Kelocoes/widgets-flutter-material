import 'package:flutter_bloc/flutter_bloc.dart';
import 'popup_menu_button_event.dart';
import 'popup_menu_button_state.dart';

class PopupMenuButtonConfigBloc
    extends Bloc<PopupMenuButtonConfigEvent, PopupMenuButtonConfigState> {
  PopupMenuButtonConfigBloc() : super(const PopupMenuButtonConfigState()) {
    on<UpdateEnabled>((event, emit) => emit(state.copyWith(enabled: event.value)));
    on<UpdateTooltip>((event, emit) => emit(state.copyWith(tooltip: event.value)));
    on<UpdateElevation>((event, emit) => emit(state.copyWith(
          elevation: event.value,
          nullElevation: event.value == null,
        )));
    on<UpdatePosition>((event, emit) => emit(state.copyWith(position: event.value)));
    on<UpdateColor>((event, emit) => emit(state.copyWith(
          color: event.value,
          nullColor: event.value == null,
        )));
    on<UpdateIconType>((event, emit) => emit(state.copyWith(iconType: event.value)));
    on<ResetPopupMenuButtonConfig>((event, emit) => emit(const PopupMenuButtonConfigState()));
  }
}