import 'package:flutter_bloc/flutter_bloc.dart';
import 'list_tile_event.dart';
import 'list_tile_state.dart';

class ListTileConfigBloc extends Bloc<ListTileConfigEvent, ListTileConfigState> {
  ListTileConfigBloc() : super(const ListTileConfigState()) {
    on<UpdateIsThreeLine>((event, emit) => emit(state.copyWith(isThreeLine: event.value)));
    on<UpdateDense>((event, emit) => emit(state.copyWith(dense: event.value)));
    on<UpdateEnabled>((event, emit) => emit(state.copyWith(enabled: event.value)));
    on<UpdateSelected>((event, emit) => emit(state.copyWith(selected: event.value)));
    on<UpdateTileColor>((event, emit) => emit(state.copyWith(tileColor: event.value)));
    on<UpdateSelectedTileColor>((event, emit) => emit(state.copyWith(selectedTileColor: event.value)));
    on<UpdateTextColor>((event, emit) => emit(state.copyWith(textColor: event.value)));
    on<UpdateIconColor>((event, emit) => emit(state.copyWith(iconColor: event.value)));
    on<UpdateSelectedColor>((event, emit) => emit(state.copyWith(selectedColor: event.value)));
    on<UpdateHorizontalTitleGap>((event, emit) => emit(state.copyWith(horizontalTitleGap: event.value)));
    on<UpdateMinVerticalPadding>((event, emit) => emit(state.copyWith(minVerticalPadding: event.value)));
    on<UpdateMinLeadingWidth>((event, emit) => emit(state.copyWith(minLeadingWidth: event.value)));
    on<UpdateTitleAlignment>((event, emit) => emit(state.copyWith(titleAlignment: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<UpdateShowDebugBorders>((event, emit) => emit(state.copyWith(showDebugBorders: event.value)));
    on<ResetListTileConfig>((event, emit) => emit(const ListTileConfigState()));
  }
}
