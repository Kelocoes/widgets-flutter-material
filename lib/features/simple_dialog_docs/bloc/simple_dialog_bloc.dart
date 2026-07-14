import 'package:flutter_bloc/flutter_bloc.dart';
import 'simple_dialog_event.dart';
import 'simple_dialog_state.dart';

class SimpleDialogConfigBloc
    extends Bloc<SimpleDialogConfigEvent, SimpleDialogConfigState> {
  SimpleDialogConfigBloc() : super(const SimpleDialogConfigState()) {
    on<UpdateTitle>((event, emit) => emit(state.copyWith(title: event.value)));
    on<UpdateElevation>((event, emit) => emit(state.copyWith(elevation: event.value)));
    on<UpdateBackgroundColor>((event, emit) => emit(state.copyWith(backgroundColor: event.value, nullBackgroundColor: event.value == null)));
    on<UpdateShadowColor>((event, emit) => emit(state.copyWith(shadowColor: event.value, nullShadowColor: event.value == null)));
    on<UpdateSurfaceTintColor>((event, emit) => emit(state.copyWith(surfaceTintColor: event.value, nullSurfaceTintColor: event.value == null)));
    on<UpdateClipBehavior>((event, emit) => emit(state.copyWith(clipBehavior: event.value)));
    on<UpdateBarrierDismissible>((event, emit) => emit(state.copyWith(barrierDismissible: event.value)));
    on<UpdateSelectedOption>((event, emit) => emit(state.copyWith(selectedOption: event.value)));
    on<ResetSimpleDialogConfig>((event, emit) => emit(const SimpleDialogConfigState()));
  }
}
