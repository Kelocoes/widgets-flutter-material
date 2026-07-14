import 'package:flutter_bloc/flutter_bloc.dart';
import 'selectable_text_event.dart';
import 'selectable_text_state.dart';

class SelectableTextConfigBloc
    extends Bloc<SelectableTextConfigEvent, SelectableTextConfigState> {
  SelectableTextConfigBloc() : super(const SelectableTextConfigState()) {
    on<UpdateText>((event, emit) => emit(state.copyWith(text: event.value)));
    on<UpdateShowCursor>((event, emit) => emit(state.copyWith(showCursor: event.value)));
    on<UpdateCursorWidth>((event, emit) => emit(state.copyWith(cursorWidth: event.value)));
    on<UpdateCursorHeight>((event, emit) => emit(state.copyWith(
          cursorHeight: event.value,
          nullCursorHeight: event.value == null,
        )));
    on<UpdateCursorColor>((event, emit) => emit(state.copyWith(
          cursorColor: event.value,
          nullCursorColor: event.value == null,
        )));
    on<UpdateFontSize>((event, emit) => emit(state.copyWith(fontSize: event.value)));
    on<UpdateFontWeight>((event, emit) => emit(state.copyWith(fontWeight: event.value)));
    on<UpdateFontStyle>((event, emit) => emit(state.copyWith(fontStyle: event.value)));
    on<UpdateTextColor>((event, emit) => emit(state.copyWith(
          textColor: event.value,
          nullTextColor: event.value == null,
        )));
    on<UpdateTextAlign>((event, emit) => emit(state.copyWith(textAlign: event.value)));
    on<UpdateMaxLines>((event, emit) => emit(state.copyWith(
          maxLines: event.value,
          nullMaxLines: event.value == null,
        )));
    on<ResetSelectableTextConfig>((event, emit) => emit(const SelectableTextConfigState()));
  }
}
