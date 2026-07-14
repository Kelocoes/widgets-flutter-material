import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'navigation_rail_event.dart';
import 'navigation_rail_state.dart';

class NavigationRailConfigBloc extends Bloc<NavigationRailConfigEvent, NavigationRailConfigState> {
  NavigationRailConfigBloc() : super(const NavigationRailConfigState()) {
    on<UpdateSelectedIndex>((event, emit) {
      emit(state.copyWith(selectedIndex: event.value));
    });
    on<UpdateLabelType>((event, emit) {
      emit(state.copyWith(labelType: event.value));
    });
    on<UpdateExtended>((event, emit) {
      if (event.value) {
        emit(state.copyWith(
          extended: true,
          labelType: NavigationRailLabelType.none,
        ));
      } else {
        emit(state.copyWith(
          extended: false,
          labelType: NavigationRailLabelType.all,
        ));
      }
    });
    on<UpdateElevation>((event, emit) {
      emit(state.copyWith(
        elevation: event.value,
        nullElevation: event.value == null,
      ));
    });
    on<UpdateBackgroundColor>((event, emit) {
      emit(state.copyWith(
        backgroundColor: event.value,
        nullBackgroundColor: event.value == null,
      ));
    });
    on<UpdateIndicatorColor>((event, emit) {
      emit(state.copyWith(
        indicatorColor: event.value,
        nullIndicatorColor: event.value == null,
      ));
    });
    on<UpdateGroupAlignment>((event, emit) {
      emit(state.copyWith(groupAlignment: event.value));
    });
    on<UpdateMinWidth>((event, emit) {
      emit(state.copyWith(
        minWidth: event.value,
        nullMinWidth: event.value == null,
      ));
    });
    on<UpdateMinExtendedWidth>((event, emit) {
      emit(state.copyWith(
        minExtendedWidth: event.value,
        nullMinExtendedWidth: event.value == null,
      ));
    });
    on<ResetNavigationRailConfig>((event, emit) {
      emit(const NavigationRailConfigState());
    });
  }
}
