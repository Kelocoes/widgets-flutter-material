import 'package:flutter_bloc/flutter_bloc.dart';
import 'chip_event.dart';
import 'chip_state.dart';

class ChipConfigBloc extends Bloc<ChipConfigEvent, ChipConfigState> {
  ChipConfigBloc() : super(const ChipConfigState()) {
    on<UpdateLabel>((event, emit) => emit(state.copyWith(label: event.value)));
    on<UpdateShowAvatar>((event, emit) => emit(state.copyWith(showAvatar: event.value)));
    on<UpdateAvatarColor>((event, emit) => emit(state.copyWith(avatarColor: event.value)));
    on<UpdateShowDeleteIcon>((event, emit) => emit(state.copyWith(showDeleteIcon: event.value)));
    on<UpdateDeleteIconColor>((event, emit) => emit(state.copyWith(deleteIconColor: event.value)));
    on<UpdateBackgroundColor>((event, emit) => emit(state.copyWith(backgroundColor: event.value)));
    on<UpdateElevation>((event, emit) => emit(state.copyWith(elevation: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<UpdateBorderWidth>((event, emit) => emit(state.copyWith(borderWidth: event.value)));
    on<UpdateBorderColor>((event, emit) => emit(state.copyWith(borderColor: event.value)));
    on<UpdateFontSize>((event, emit) => emit(state.copyWith(fontSize: event.value)));
    on<UpdateFontColor>((event, emit) => emit(state.copyWith(fontColor: event.value)));
    on<ResetChipConfig>((event, emit) => emit(const ChipConfigState()));
  }
}
