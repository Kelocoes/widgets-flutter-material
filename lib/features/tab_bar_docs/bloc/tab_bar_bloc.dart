import 'package:flutter_bloc/flutter_bloc.dart';
import 'tab_bar_event.dart';
import 'tab_bar_state.dart';

class TabBarConfigBloc extends Bloc<TabBarConfigEvent, TabBarConfigState> {
  TabBarConfigBloc() : super(const TabBarConfigState()) {
    on<UpdateIsScrollable>((event, emit) => emit(state.copyWith(isScrollable: event.value)));
    on<UpdateIndicatorWeight>((event, emit) => emit(state.copyWith(indicatorWeight: event.value)));
    on<UpdateIndicatorSize>((event, emit) => emit(state.copyWith(indicatorSize: event.value)));
    on<UpdateIndicatorColor>((event, emit) => emit(state.copyWith(
          indicatorColor: event.value,
          nullIndicatorColor: event.value == null,
        )));
    on<UpdateLabelColor>((event, emit) => emit(state.copyWith(
          labelColor: event.value,
          nullLabelColor: event.value == null,
        )));
    on<UpdateUnselectedLabelColor>((event, emit) => emit(state.copyWith(
          unselectedLabelColor: event.value,
          nullUnselectedLabelColor: event.value == null,
        )));
    on<UpdateDividerColor>((event, emit) => emit(state.copyWith(
          dividerColor: event.value,
          nullDividerColor: event.value == null,
        )));
    on<UpdateDividerHeight>((event, emit) => emit(state.copyWith(
          dividerHeight: event.value,
          nullDividerHeight: event.value == null,
        )));
    on<UpdateTabAlignment>((event, emit) => emit(state.copyWith(
          tabAlignment: event.value,
          nullTabAlignment: event.value == null,
        )));
    on<ResetTabBarConfig>((event, emit) => emit(const TabBarConfigState()));
  }
}
