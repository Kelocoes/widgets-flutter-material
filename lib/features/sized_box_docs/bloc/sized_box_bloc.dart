import 'package:flutter_bloc/flutter_bloc.dart';
import 'sized_box_event.dart';
import 'sized_box_state.dart';

class SizedBoxConfigBloc extends Bloc<SizedBoxConfigEvent, SizedBoxConfigState> {
  SizedBoxConfigBloc() : super(const SizedBoxConfigState()) {
    on<UpdateWidth>((event, emit) => emit(state.copyWith(width: event.value)));
    on<UpdateHeight>((event, emit) => emit(state.copyWith(height: event.value)));
    on<UpdateHasWidth>((event, emit) => emit(state.copyWith(hasWidth: event.value)));
    on<UpdateHasHeight>((event, emit) => emit(state.copyWith(hasHeight: event.value)));
    on<UpdateShowDebugBorders>((event, emit) => emit(state.copyWith(showDebugBorders: event.value)));
    on<ResetSizedBoxConfig>((event, emit) => emit(const SizedBoxConfigState()));
  }
}
