import 'package:flutter_bloc/flutter_bloc.dart';
import 'segmented_button_event.dart';
import 'segmented_button_state.dart';

class SegmentedButtonConfigBloc
    extends Bloc<SegmentedButtonConfigEvent, SegmentedButtonConfigState> {
  SegmentedButtonConfigBloc() : super(const SegmentedButtonConfigState()) {
    on<UpdateSelection>((event, emit) {
      emit(state.copyWith(selected: event.value));
    });

    on<ToggleMultiSelectionEnabled>((event, emit) {
      final nextMulti = !state.multiSelectionEnabled;
      Set<String> nextSelected = state.selected;
      if (!nextMulti && state.selected.length > 1) {
        nextSelected = {state.selected.first};
      }
      emit(state.copyWith(
        multiSelectionEnabled: nextMulti,
        selected: nextSelected,
      ));
    });

    on<ToggleEmptySelectionAllowed>((event, emit) {
      final nextEmptyAllowed = !state.emptySelectionAllowed;
      Set<String> nextSelected = state.selected;
      if (!nextEmptyAllowed && state.selected.isEmpty) {
        nextSelected = {'day'};
      }
      emit(state.copyWith(
        emptySelectionAllowed: nextEmptyAllowed,
        selected: nextSelected,
      ));
    });

    on<ToggleShowSelectedIcon>((event, emit) {
      emit(state.copyWith(showSelectedIcon: !state.showSelectedIcon));
    });

    on<ToggleIsEnabled>((event, emit) {
      emit(state.copyWith(isEnabled: !state.isEnabled));
    });

    on<ToggleHasIcons>((event, emit) {
      final nextHasIcons = !state.hasIcons;
      // Ensure at least icons or labels are enabled
      if (!nextHasIcons && !state.hasLabels) {
        emit(state.copyWith(hasIcons: nextHasIcons, hasLabels: true));
      } else {
        emit(state.copyWith(hasIcons: nextHasIcons));
      }
    });

    on<ToggleHasLabels>((event, emit) {
      final nextHasLabels = !state.hasLabels;
      // Ensure at least icons or labels are enabled
      if (!nextHasLabels && !state.hasIcons) {
        emit(state.copyWith(hasLabels: nextHasLabels, hasIcons: true));
      } else {
        emit(state.copyWith(hasLabels: nextHasLabels));
      }
    });

    on<UpdateSelectedBackgroundColor>((event, emit) {
      emit(state.copyWith(selectedBackgroundColor: event.value));
    });

    on<UpdateSelectedForegroundColor>((event, emit) {
      emit(state.copyWith(selectedForegroundColor: event.value));
    });

    on<ResetSegmentedButtonConfig>((event, emit) {
      emit(const SegmentedButtonConfigState());
    });
  }
}
