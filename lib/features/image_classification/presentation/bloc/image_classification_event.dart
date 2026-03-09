part of 'image_classification_bloc.dart';

abstract class ImageClassificationEvent extends Equatable {
  const ImageClassificationEvent();

  @override
  List<Object?> get props => [];
}

class ClassifyImageRequested extends ImageClassificationEvent {
  final String imagePath;
  final String? metadata;

  const ClassifyImageRequested({required this.imagePath, this.metadata});

  @override
  List<Object?> get props => [imagePath, metadata];
}
