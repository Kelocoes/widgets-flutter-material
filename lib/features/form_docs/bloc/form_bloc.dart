import 'package:flutter_bloc/flutter_bloc.dart';
import 'form_event.dart';
import 'form_state.dart';

class FormConfigBloc extends Bloc<FormConfigEvent, FormConfigState> {
  FormConfigBloc() : super(const FormConfigState()) {
    on<UpdateAutovalidateMode>((event, emit) {
      emit(state.copyWith(autovalidateMode: event.autovalidateMode));
    });

    on<UpdateObscureText>((event, emit) {
      emit(state.copyWith(obscureText: event.obscureText));
    });

    on<UpdateMaxLength>((event, emit) {
      emit(state.copyWith(
        maxLength: event.maxLength,
        nullMaxLength: event.maxLength == null,
      ));
    });

    on<UpdateFilled>((event, emit) {
      emit(state.copyWith(filled: event.filled));
    });

    on<UpdateOutlineBorder>((event, emit) {
      emit(state.copyWith(outlineBorder: event.outlineBorder));
    });

    on<ResetFormConfig>((event, emit) {
      emit(const FormConfigState());
    });
  }
}
