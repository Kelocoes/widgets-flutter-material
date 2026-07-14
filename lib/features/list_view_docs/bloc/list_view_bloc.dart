import 'package:flutter_bloc/flutter_bloc.dart';
import 'list_view_event.dart';
import 'list_view_state.dart';

class ListViewConfigBloc extends Bloc<ListViewConfigEvent, ListViewConfigState> {
  ListViewConfigBloc() : super(const ListViewConfigState()) {
    on<UpdateScrollDirection>((event, emit) => emit(state.copyWith(scrollDirection: event.value)));
    on<UpdateReverse>((event, emit) => emit(state.copyWith(reverse: event.value)));
    on<UpdateShrinkWrap>((event, emit) => emit(state.copyWith(shrinkWrap: event.value)));
    on<UpdatePhysicsType>((event, emit) => emit(state.copyWith(physicsType: event.value)));
    on<UpdateItemCount>((event, emit) => emit(state.copyWith(itemCount: event.value)));
    on<UpdatePaddingValue>((event, emit) => emit(state.copyWith(paddingValue: event.value)));
    on<ResetListViewConfig>((event, emit) => emit(const ListViewConfigState()));
  }
}
