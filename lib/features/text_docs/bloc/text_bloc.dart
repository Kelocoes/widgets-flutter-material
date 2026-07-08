import 'package:flutter_bloc/flutter_bloc.dart';
import 'text_event.dart';
import 'text_state.dart';

class TextConfigBloc extends Bloc<TextConfigEvent, TextConfigState> {
  TextConfigBloc() : super(const TextConfigState()) {
    on<UpdateText>((event, emit) => emit(state.copyWith(text: event.value)));
    on<UpdateFontSize>((event, emit) => emit(state.copyWith(fontSize: event.value)));
    on<UpdateFontWeight>((event, emit) => emit(state.copyWith(fontWeight: event.value)));
    on<UpdateColor>((event, emit) => emit(state.copyWith(color: event.value)));
    on<ToggleItalic>((event, emit) => emit(state.copyWith(isItalic: !state.isItalic)));
    on<UpdateTextAlign>((event, emit) => emit(state.copyWith(textAlign: event.value)));
    on<UpdateOverflow>((event, emit) => emit(state.copyWith(overflow: event.value)));
    on<UpdateMaxLines>((event, emit) => emit(state.copyWith(maxLines: event.value)));
    on<ToggleHasMaxLines>((event, emit) => emit(state.copyWith(hasMaxLines: !state.hasMaxLines)));
    on<UpdateLetterSpacing>((event, emit) => emit(state.copyWith(letterSpacing: event.value)));
    on<UpdateDecoration>((event, emit) => emit(state.copyWith(decoration: event.value)));
    on<ResetTextConfig>((event, emit) => emit(const TextConfigState()));
  }
}
