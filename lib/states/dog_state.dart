import 'package:equatable/equatable.dart';
import '../models/dog_image.dart';

abstract class DogState extends Equatable {
  const DogState();

  @override
  List<Object> get props => [];
}

class DogInitialState extends DogState {}

class DogLoadingState extends DogState {}

class DogLoadedState extends DogState {
  final DogImage dogImage;

  const DogLoadedState(this.dogImage);

  @override
  List<Object> get props => [dogImage];
}

class DogMultipleLoadedState extends DogState {
  final List<String> imageUrls;

  const DogMultipleLoadedState(this.imageUrls);

  @override
  List<Object> get props => [imageUrls];
}

class DogErrorState extends DogState {
  final String error;

  const DogErrorState(this.error);

  @override
  List<Object> get props => [error];
}