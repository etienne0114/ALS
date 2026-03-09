import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/prediction_result.dart';
import '../../domain/usecases/classify_image_usecase.dart';

part 'image_classification_event.dart';
part 'image_classification_state.dart';

@injectable
class ImageClassificationBloc extends Bloc<ImageClassificationEvent, ImageClassificationState> {
  final ClassifyImageUseCase classifyImageUseCase;

  ImageClassificationBloc({
    required this.classifyImageUseCase,
  }) : super(ImageClassificationInitial()) {
    on<ClassifyImageRequested>(_onClassifyImageRequested);
  }

  Future<void> _onClassifyImageRequested(
    ClassifyImageRequested event,
    Emitter<ImageClassificationState> emit,
  ) async {
    emit(ImageClassificationLoading());
    final result = await classifyImageUseCase(
      ClassifyImageParams(imagePath: event.imagePath, metadata: event.metadata),
    );
    result.fold(
      (failure) => emit(ImageClassificationFailure(message: failure.message)),
      (prediction) => emit(ImageClassificationSuccess(prediction: prediction)),
    );
  }
}
