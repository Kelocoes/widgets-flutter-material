import 'package:flutter_bloc/flutter_bloc.dart';
import 'table_event.dart';
import 'table_state.dart';

class TableConfigBloc extends Bloc<TableConfigEvent, TableConfigState> {
  TableConfigBloc() : super(const TableConfigState()) {
    on<UpdateBorderType>((event, emit) => emit(state.copyWith(borderType: event.value)));
    on<UpdateBorderColor>((event, emit) => emit(state.copyWith(borderColor: event.value)));
    on<UpdateBorderWidth>((event, emit) => emit(state.copyWith(borderWidth: event.value)));
    on<UpdateBorderRadius>((event, emit) => emit(state.copyWith(borderRadius: event.value)));
    on<UpdateDefaultVerticalAlignment>(
        (event, emit) => emit(state.copyWith(defaultVerticalAlignment: event.value)));
    on<ResetTableConfig>((event, emit) => emit(const TableConfigState()));
  }
}
