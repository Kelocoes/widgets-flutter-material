import 'package:equatable/equatable.dart';

class FutureBuilderConfigState extends Equatable {
  final int delaySeconds;
  final bool shouldFail;
  final bool useInitialData;

  const FutureBuilderConfigState({
    this.delaySeconds = 2,
    this.shouldFail = false,
    this.useInitialData = false,
  });

  FutureBuilderConfigState copyWith({
    int? delaySeconds,
    bool? shouldFail,
    bool? useInitialData,
  }) {
    return FutureBuilderConfigState(
      delaySeconds: delaySeconds ?? this.delaySeconds,
      shouldFail: shouldFail ?? this.shouldFail,
      useInitialData: useInitialData ?? this.useInitialData,
    );
  }

  @override
  List<Object?> get props => [
        delaySeconds,
        shouldFail,
        useInitialData,
      ];
}
