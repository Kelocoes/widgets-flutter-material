import 'package:flutter_bloc/flutter_bloc.dart';
import 'circle_avatar_event.dart';
import 'circle_avatar_state.dart';

class CircleAvatarConfigBloc
    extends Bloc<CircleAvatarConfigEvent, CircleAvatarConfigState> {
  CircleAvatarConfigBloc() : super(const CircleAvatarConfigState()) {
    on<UpdateRadius>((event, emit) => emit(state.copyWith(radius: event.value)));
    on<UpdateBackgroundColor>((event, emit) => emit(state.copyWith(backgroundColor: event.value)));
    on<UpdateForegroundColor>((event, emit) => emit(state.copyWith(foregroundColor: event.value)));
    on<UpdateUseImage>((event, emit) => emit(state.copyWith(useImage: event.value)));
    on<UpdateImageUrl>((event, emit) => emit(state.copyWith(imageUrl: event.value)));
    on<UpdateChildType>((event, emit) => emit(state.copyWith(childType: event.value)));
    on<UpdateChildText>((event, emit) => emit(state.copyWith(childText: event.value)));
    on<UpdateChildIcon>((event, emit) => emit(state.copyWith(childIcon: event.value)));
    on<ResetCircleAvatarConfig>((event, emit) => emit(const CircleAvatarConfigState()));
  }
}
