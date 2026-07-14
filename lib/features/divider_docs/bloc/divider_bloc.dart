import 'package:flutter_bloc/flutter_bloc.dart';
import 'divider_event.dart';
import 'divider_state.dart';

class DividerConfigBloc extends Bloc<DividerConfigEvent, DividerConfigState> {
  DividerConfigBloc() : super(const DividerConfigState()) {
    on<UpdateHeight>((event, emit) => emit(state.copyWith(
          height: event.value,
          nullHeight: event.value == null,
        )));
    on<UpdateThickness>((event, emit) => emit(state.copyWith(
          thickness: event.value,
          nullThickness: event.value == null,
        )));
    on<UpdateIndent>((event, emit) => emit(state.copyWith(
          indent: event.value,
          nullIndent: event.value == null,
        )));
    on<UpdateEndIndent>((event, emit) => emit(state.copyWith(
          endIndent: event.value,
          nullEndIndent: event.value == null,
        )));
    on<UpdateColor>((event, emit) => emit(state.copyWith(
          color: event.value,
          nullColor: event.value == null,
        )));
    on<ResetDividerConfig>((event, emit) => emit(const DividerConfigState()));
  }
}
