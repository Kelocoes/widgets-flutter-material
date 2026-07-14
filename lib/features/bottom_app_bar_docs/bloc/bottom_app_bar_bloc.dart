import 'package:flutter_bloc/flutter_bloc.dart';
import 'bottom_app_bar_event.dart';
import 'bottom_app_bar_state.dart';

class BottomAppBarConfigBloc
    extends Bloc<BottomAppBarConfigEvent, BottomAppBarConfigState> {
  BottomAppBarConfigBloc() : super(const BottomAppBarConfigState()) {
    on<UpdateColor>((event, emit) => emit(state.copyWith(color: event.value, nullColor: event.value == null)));
    on<UpdateElevation>((event, emit) => emit(state.copyWith(elevation: event.value)));
    on<UpdateHeight>((event, emit) => emit(state.copyWith(height: event.value)));
    on<UpdateClipBehavior>((event, emit) => emit(state.copyWith(clipBehavior: event.value)));
    on<UpdateHasNotch>((event, emit) => emit(state.copyWith(hasNotch: event.value)));
    on<UpdateNotchMargin>((event, emit) => emit(state.copyWith(notchMargin: event.value)));
    on<UpdateShowFab>((event, emit) => emit(state.copyWith(showFab: event.value)));
    on<ResetBottomAppBarConfig>((event, emit) => emit(const BottomAppBarConfigState()));
  }
}
