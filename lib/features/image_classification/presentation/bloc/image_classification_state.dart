part of 'image_classification_bloc.dart';

abstract class ImageClassificationState extends Equatable {
  const ImageClassificationState();
  
  @override
  List<Object?> get props => [];
}

class ImageClassificationInitial extends ImageClassificationState {}

class ImageClassificationLoading extends ImageClassificationState {}

class ImageClassificationSuccess extends ImageClassificationState {
  final PredictionResult prediction;

  const ImageClassificationSuccess({required this.prediction});

  @override
  List<Object?> get props => [prediction];
}

class ImageClassificationFailure extends ImageClassificationState {
  final String message;

  const ImageClassificationFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
