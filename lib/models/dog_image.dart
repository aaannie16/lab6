class DogImage {
  final String message;
  final String status;

  DogImage({
    required this.message,
    required this.status,
  });

  factory DogImage.fromJson(Map<String, dynamic> json) {
    return DogImage(
      message: json['message'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'status': status,
    };
  }
}

class DogBreedList {
  final Map<String, List<String>> message;
  final String status;

  DogBreedList({
    required this.message,
    required this.status,
  });

  factory DogBreedList.fromJson(Map<String, dynamic> json) {
    final messageMap = Map<String, List<String>>.from(
      (json['message'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(
          key,
          (value as List<dynamic>).cast<String>(),
        ),
      ),
    );
    
    return DogBreedList(
      message: messageMap,
      status: json['status'] as String,
    );
  }
}