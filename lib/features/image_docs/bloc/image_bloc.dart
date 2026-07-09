import 'package:flutter_bloc/flutter_bloc.dart';
import 'image_event.dart';
import 'image_state.dart';

class ImageConfigBloc extends Bloc<ImageConfigEvent, ImageConfigState> {
  ImageConfigBloc() : super(const ImageConfigState()) {
    on<UpdateImageUrl>((event, emit) => emit(state.copyWith(imageUrl: event.value)));
    on<UpdateFit>((event, emit) => emit(state.copyWith(fit: event.value)));
    on<UpdateAlignment>((event, emit) => emit(state.copyWith(alignment: event.value)));
    on<UpdateWidth>((event, emit) => emit(state.copyWith(width: event.value)));
    on<UpdateHeight>((event, emit) => emit(state.copyWith(height: event.value)));
    on<UpdateRepeat>((event, emit) => emit(state.copyWith(repeat: event.value)));
    on<ResetImageConfig>((event, emit) => emit(const ImageConfigState()));
  }
}
