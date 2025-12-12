import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/api_service.dart';
import '../states/dog_state.dart';

class DogCubit extends Cubit<DogState> {
  DogCubit() : super(DogInitialState());

  // Загрузить случайное изображение
  Future<void> fetchRandomDog() async {
    emit(DogLoadingState());
    
    try {
      final dogImage = await ApiService.fetchRandomDogImage();
      emit(DogLoadedState(dogImage));
    } catch (e) {
      emit(DogErrorState(e.toString()));
    }
  }

  // Загрузить несколько изображений
  Future<void> fetchMultipleDogs(int count) async {
    emit(DogLoadingState());
    
    try {
      final imageUrls = await ApiService.fetchMultipleDogImages(count);
      emit(DogMultipleLoadedState(imageUrls));
    } catch (e) {
      emit(DogErrorState(e.toString()));
    }
  }

  // Автоматическое обновление каждые 5 секунд
  Timer? _timer;
  
  void startAutoRefresh() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      fetchRandomDog();
    });
    // Первая загрузка сразу
    fetchRandomDog();
  }

  void stopAutoRefresh() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}