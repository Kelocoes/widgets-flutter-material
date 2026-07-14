import 'package:flutter_bloc/flutter_bloc.dart';
import 'data_table_event.dart';
import 'data_table_state.dart';

class DataTableConfigBloc extends Bloc<DataTableConfigEvent, DataTableConfigState> {
  DataTableConfigBloc() : super(const DataTableConfigState()) {
    on<UpdateSortAscending>((event, emit) => emit(state.copyWith(sortAscending: event.value)));
    on<UpdateSortColumnIndex>((event, emit) => emit(state.copyWith(
          sortColumnIndex: event.value,
          nullSortColumnIndex: event.value == null,
        )));
    on<UpdateColumnSpacing>((event, emit) => emit(state.copyWith(columnSpacing: event.value)));
    on<UpdateDataRowHeight>((event, emit) => emit(state.copyWith(dataRowHeight: event.value)));
    on<UpdateHeadingRowHeight>((event, emit) => emit(state.copyWith(headingRowHeight: event.value)));
    on<UpdateHorizontalMargin>((event, emit) => emit(state.copyWith(horizontalMargin: event.value)));
    on<UpdateShowCheckboxColumn>((event, emit) => emit(state.copyWith(showCheckboxColumn: event.value)));
    on<UpdateShowBottomBorder>((event, emit) => emit(state.copyWith(showBottomBorder: event.value)));
    on<UpdateHeadingRowColor>((event, emit) => emit(state.copyWith(
          headingRowColor: event.value,
          nullHeadingRowColor: event.value == null,
        )));
    on<UpdateDataRowColor>((event, emit) => emit(state.copyWith(
          dataRowColor: event.value,
          nullDataRowColor: event.value == null,
        )));
    on<UpdateShowBorder>((event, emit) => emit(state.copyWith(showBorder: event.value)));
    on<ToggleRowSelection>((event, emit) {
      final updated = List<bool>.from(state.selectedRows);
      if (event.index >= 0 && event.index < updated.length) {
        updated[event.index] = !updated[event.index];
      }
      emit(state.copyWith(selectedRows: updated));
    });
    on<ResetDataTableConfig>((event, emit) => emit(const DataTableConfigState()));
  }
}
