import 'package:flutter_bloc/flutter_bloc.dart';
import 'tooltip_event.dart';
import 'tooltip_state.dart';

class TooltipConfigBloc extends Bloc<TooltipConfigEvent, TooltipConfigState> {
  TooltipConfigBloc() : super(const TooltipConfigState()) {
    on<UpdateMessage>((event, emit) => emit(state.copyWith(message: event.value)));
    on<UpdatePreferBelow>((event, emit) => emit(state.copyWith(preferBelow: event.value)));
    on<UpdateVerticalOffset>((event, emit) => emit(state.copyWith(verticalOffset: event.value)));
    on<UpdateHeight>((event, emit) => emit(state.copyWith(height: event.value)));
    on<UpdateTriggerMode>((event, emit) => emit(state.copyWith(triggerMode: event.value)));
    on<UpdateBackgroundColor>((event, emit) => emit(state.copyWith(backgroundColor: event.value)));
    on<UpdateTextColor>((event, emit) => emit(state.copyWith(textColor: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<UpdateFontSize>((event, emit) => emit(state.copyWith(fontSize: event.value)));
    on<ResetTooltipConfig>((event, emit) => emit(const TooltipConfigState()));
  }
}
