import 'package:flutter_bloc/flutter_bloc.dart';
import 'icon_event.dart';
import 'icon_state.dart';

class IconConfigBloc extends Bloc<IconConfigEvent, IconConfigState> {
  IconConfigBloc() : super(const IconConfigState()) {
    on<UpdateSize>((event, emit) => emit(state.copyWith(size: event.value)));
    on<UpdateColor>((event, emit) => emit(state.copyWith(color: event.value)));
    on<UpdateSelectedIcon>((event, emit) => emit(state.copyWith(selectedIcon: event.value)));
    on<ResetIconConfig>((event, emit) => emit(const IconConfigState()));
  }
}
