import '../../core/constants/enums.dart';

class Vehicle {
  final String id;
  final String ownerId;
  final String title;
  final String description;
  final VehicleType type;
  final String brand;
  final String model;
  final int year;
  final List<String> imageUrls;
  final double pricePerDay;
  final String location;
  final double latitude;
  final double longitude;
  final List<DateTime> unavailableDates;
  final bool isAvailable;
  final DateTime createdAt;
  final double rating;
  final int reviewCount;

  Vehicle({
    required this.id,
    required this.ownerId,
    required this.title,
    required this.description,
    required this.type,
    required this.brand,
    required this.model,
    required this.year,
    required this.imageUrls,
    required this.pricePerDay,
    required this.location,
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.unavailableDates = const [],
    this.isAvailable = true,
    required this.createdAt,
    this.rating = 0.0,
    this.reviewCount = 0,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'ownerId': ownerId,
    'title': title,
    'description': description,
    'type': type.name,
    'brand': brand,
    'model': model,
    'year': year,
    'imageUrls': imageUrls,
    'pricePerDay': pricePerDay,
    'location': location,
    'latitude': latitude,
    'longitude': longitude,
    'unavailableDates': unavailableDates
        .map((d) => d.toIso8601String())
        .toList(),
    'isAvailable': isAvailable,
    'createdAt': createdAt.toIso8601String(),
    'rating': rating,
    'reviewCount': reviewCount,
  };

  factory Vehicle.fromMap(Map<String, dynamic> map) => Vehicle(
    id: map['id'] ?? '',
    ownerId: map['ownerId'] ?? '',
    title: map['title'] ?? '',
    description: map['description'] ?? '',
    type: VehicleType.values.firstWhere(
      (e) => e.name == map['type'],
      orElse: () => VehicleType.car,
    ),
    brand: map['brand'] ?? '',
    model: map['model'] ?? '',
    year: map['year'] ?? 0,
    imageUrls: List<String>.from(map['imageUrls'] ?? []),
    pricePerDay: (map['pricePerDay'] ?? 0).toDouble(),
    location: map['location'] ?? '',
    latitude: (map['latitude'] ?? 0).toDouble(),
    longitude: (map['longitude'] ?? 0).toDouble(),
    unavailableDates: (map['unavailableDates'] ?? [])
        .map((d) => DateTime.parse(d))
        .toList(),
    isAvailable: map['isAvailable'] ?? true,
    createdAt: DateTime.parse(map['createdAt']),
    rating: (map['rating'] ?? 0).toDouble(),
    reviewCount: map['reviewCount'] ?? 0,
  );
}
