class Review {
  final String id;
  final String vehicleId;
  final String authorId;
  final String authorName;
  final double rating;
  final String? comment;
  final DateTime createdAt;

  Review({
    required this.id,
    required this.vehicleId,
    required this.authorId,
    required this.authorName,
    required this.rating,
    this.comment,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'vehicleId': vehicleId,
    'authorId': authorId,
    'authorName': authorName,
    'rating': rating,
    'comment': comment,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Review.fromMap(Map<String, dynamic> map) => Review(
    id: map['id'] ?? '',
    vehicleId: map['vehicleId'] ?? '',
    authorId: map['authorId'] ?? '',
    authorName: map['authorName'] ?? '',
    rating: (map['rating'] ?? 0).toDouble(),
    comment: map['comment'],
    createdAt: DateTime.parse(map['createdAt']),
  );
}
