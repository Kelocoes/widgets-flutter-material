import 'package:flutter_bloc/flutter_bloc.dart';
import 'badge_event.dart';
import 'badge_state.dart';

class BadgeConfigBloc extends Bloc<BadgeConfigEvent, BadgeConfigState> {
  BadgeConfigBloc() : super(const BadgeConfigState()) {
    on<UpdateLabel>((event, emit) => emit(state.copyWith(label: event.value)));
    on<UpdateIsLabelVisible>((event, emit) => emit(state.copyWith(isLabelVisible: event.value)));
    on<UpdateBackgroundColor>((event, emit) => emit(state.copyWith(backgroundColor: event.value)));
    on<UpdateTextColor>((event, emit) => emit(state.copyWith(textColor: event.value)));
    on<UpdateLargeSize>((event, emit) => emit(state.copyWith(largeSize: event.value)));
    on<UpdateSmallSize>((event, emit) => emit(state.copyWith(smallSize: event.value)));
    on<UpdateAlignment>((event, emit) => emit(state.copyWith(alignment: event.value)));
    on<UpdateOffsetX>((event, emit) => emit(state.copyWith(offsetX: event.value)));
    on<UpdateOffsetY>((event, emit) => emit(state.copyWith(offsetY: event.value)));
    on<UpdateChildIcon>((event, emit) => emit(state.copyWith(childIcon: event.value)));
    on<UpdateChildIconSize>((event, emit) => emit(state.copyWith(childIconSize: event.value)));
    on<ResetBadgeConfig>((event, emit) => emit(const BadgeConfigState()));
  }
}
