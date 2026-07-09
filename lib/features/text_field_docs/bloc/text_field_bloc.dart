import 'package:flutter_bloc/flutter_bloc.dart';
import 'text_field_event.dart';
import 'text_field_state.dart';

class TextFieldConfigBloc extends Bloc<TextFieldConfigEvent, TextFieldConfigState> {
  TextFieldConfigBloc() : super(const TextFieldConfigState()) {
    on<UpdateLabelText>((event, emit) => emit(state.copyWith(labelText: event.value)));
    on<UpdateHelperText>((event, emit) => emit(state.copyWith(helperText: event.value)));
    on<UpdateHintText>((event, emit) => emit(state.copyWith(hintText: event.value)));
    on<UpdateBorderType>((event, emit) => emit(state.copyWith(borderType: event.value)));
    on<UpdateObscureText>((event, emit) => emit(state.copyWith(obscureText: event.value)));
    on<UpdateKeyboardType>((event, emit) => emit(state.copyWith(keyboardType: event.value)));
    on<UpdateMaxLines>((event, emit) => emit(state.copyWith(maxLines: event.value)));
    on<UpdateEnabled>((event, emit) => emit(state.copyWith(enabled: event.value)));
    on<UpdateFilled>((event, emit) => emit(state.copyWith(filled: event.value)));
    on<UpdateFillColor>((event, emit) => emit(state.copyWith(
          fillColor: event.value,
          nullFillColor: event.value == null,
        )));
    on<ResetTextFieldConfig>((event, emit) => emit(const TextFieldConfigState()));
  }
}
