import 'package:flutter_bloc/flutter_bloc.dart';
import 'wrap_event.dart';
import 'wrap_state.dart';

class WrapConfigBloc extends Bloc<WrapConfigEvent, WrapConfigState> {
  WrapConfigBloc() : super(const WrapConfigState()) {
    on<UpdateDirection>((event, emit) => emit(state.copyWith(direction: event.value)));
    on<UpdateAlignment>((event, emit) => emit(state.copyWith(alignment: event.value)));
    on<UpdateSpacing>((event, emit) => emit(state.copyWith(spacing: event.value)));
    on<UpdateRunAlignment>((event, emit) => emit(state.copyWith(runAlignment: event.value)));
    on<UpdateRunSpacing>((event, emit) => emit(state.copyWith(runSpacing: event.value)));
    on<UpdateCrossAxisAlignment>((event, emit) => emit(state.copyWith(crossAxisAlignment: event.value)));
    on<UpdateChildCount>((event, emit) => emit(state.copyWith(childCount: event.value)));
    on<ResetWrapConfig>((event, emit) => emit(const WrapConfigState()));
  }
}