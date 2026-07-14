import 'package:flutter_bloc/flutter_bloc.dart';
import 'search_bar_event.dart';
import 'search_bar_state.dart';

class SearchBarConfigBloc extends Bloc<SearchBarConfigEvent, SearchBarConfigState> {
  SearchBarConfigBloc() : super(const SearchBarConfigState()) {
    on<UpdateHintText>((event, emit) {
      emit(state.copyWith(hintText: event.value));
    });

    on<UpdateElevation>((event, emit) {
      emit(state.copyWith(elevation: event.value));
    });

    on<UpdateBackgroundColor>((event, emit) {
      if (event.value == null) {
        emit(state.copyWith(nullBackgroundColor: true));
      } else {
        emit(state.copyWith(backgroundColor: event.value));
      }
    });

    on<UpdateShowLeading>((event, emit) {
      emit(state.copyWith(showLeading: event.value));
    });

    on<UpdateShowTrailing>((event, emit) {
      emit(state.copyWith(showTrailing: event.value));
    });

    on<UpdatePaddingDouble>((event, emit) {
      emit(state.copyWith(paddingDouble: event.value));
    });

    on<UpdateText>((event, emit) {
      emit(state.copyWith(text: event.value));
    });

    on<ResetSearchBarConfig>((event, emit) {
      emit(const SearchBarConfigState());
    });
  }
}
