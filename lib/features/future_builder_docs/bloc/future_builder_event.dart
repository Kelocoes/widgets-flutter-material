import 'package:equatable/equatable.dart';

sealed class FutureBuilderConfigEvent extends Equatable {
  const FutureBuilderConfigEvent();

  @override
  List<Object?> get props => [];
}

class UpdateDelaySeconds extends FutureBuilderConfigEvent {
  final int delaySeconds;
  const UpdateDelaySeconds(this.delaySeconds);

  @override
  List<Object?> get props => [delaySeconds];
}

class UpdateShouldFail extends FutureBuilderConfigEvent {
  final bool shouldFail;
  const UpdateShouldFail(this.shouldFail);

  @override
  List<Object?> get props => [shouldFail];
}

class UpdateUseInitialData extends FutureBuilderConfigEvent {
  final bool useInitialData;
  const UpdateUseInitialData(this.useInitialData);

  @override
  List<Object?> get props => [useInitialData];
}

class ResetFutureBuilderConfig extends FutureBuilderConfigEvent {
  const ResetFutureBuilderConfig();
}
