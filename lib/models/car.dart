// File: car_model.dart
// Ini adalah class model sederhana untuk menyimpan data mobil

class Car {
  final String id;
  final String type;
  final String model;
  final int price;
  final String imageUrl;

  Car({
    required this.id,
    required this.type,
    required this.model,
    required this.price,
    required this.imageUrl,
  });
}
