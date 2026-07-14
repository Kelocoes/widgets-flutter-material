import 'package:flutter_bloc/flutter_bloc.dart';
import 'future_builder_event.dart';
import 'future_builder_state.dart';

class FutureBuilderConfigBloc
    extends Bloc<FutureBuilderConfigEvent, FutureBuilderConfigState> {
  FutureBuilderConfigBloc() : super(const FutureBuilderConfigState()) {
    on<UpdateDelaySeconds>((event, emit) {
      emit(state.copyWith(delaySeconds: event.delaySeconds));
    });

    on<UpdateShouldFail>((event, emit) {
      emit(state.copyWith(shouldFail: event.shouldFail));
    });

    on<UpdateUseInitialData>((event, emit) {
      emit(state.copyWith(useInitialData: event.useInitialData));
    });

    on<ResetFutureBuilderConfig>((event, emit) {
      emit(const FutureBuilderConfigState());
    });
  }
}
