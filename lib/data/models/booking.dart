import '../../core/constants/enums.dart';

class Booking {
  final String id;
  final String vehicleId;
  final String ownerId;
  final String renterId;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;
  final BookingStatus status;
  final DateTime createdAt;
  final String? message;

  Booking({
    required this.id,
    required this.vehicleId,
    required this.ownerId,
    required this.renterId,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    this.status = BookingStatus.pending,
    required this.createdAt,
    this.message,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'vehicleId': vehicleId,
    'ownerId': ownerId,
    'renterId': renterId,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate.toIso8601String(),
    'totalPrice': totalPrice,
    'status': status.name,
    'createdAt': createdAt.toIso8601String(),
    'message': message,
  };

  factory Booking.fromMap(Map<String, dynamic> map) => Booking(
    id: map['id'] ?? '',
    vehicleId: map['vehicleId'] ?? '',
    ownerId: map['ownerId'] ?? '',
    renterId: map['renterId'] ?? '',
    startDate: DateTime.parse(map['startDate']),
    endDate: DateTime.parse(map['endDate']),
    totalPrice: (map['totalPrice'] ?? 0).toDouble(),
    status: BookingStatus.values.firstWhere(
      (e) => e.name == map['status'],
      orElse: () => BookingStatus.pending,
    ),
    createdAt: DateTime.parse(map['createdAt']),
    message: map['message'],
  );
}
