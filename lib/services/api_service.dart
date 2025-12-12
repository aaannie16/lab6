import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/dog_image.dart';

class ApiService {
  static const String _baseUrl = 'https://dog.ceo/api';

  // Получить случайное изображение собаки
  static Future<DogImage> fetchRandomDogImage() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/breeds/image/random'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        return DogImage.fromJson(data);
      } else {
        throw Exception('Failed to load dog image: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Получить несколько случайных изображений
  static Future<List<String>> fetchMultipleDogImages(int count) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/breeds/image/random/$count'),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final message = data['message'] as List<dynamic>;
        return message.cast<String>();
      } else {
        throw Exception('Failed to load dog images: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Получить список всех пород
  static Future<DogBreedList> fetchAllBreeds() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/breeds/list/all'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        return DogBreedList.fromJson(data);
      } else {
        throw Exception('Failed to load breeds: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Получить изображения по породе
  static Future<List<String>> fetchImagesByBreed(String breed) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/breed/$breed/images'),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final message = data['message'] as List<dynamic>;
        return message.cast<String>();
      } else {
        throw Exception('Failed to load breed images: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}