class ServiceModel {
  final String id;
  final String name;
  final String shortDescription;
  final String fullDescription;
  final double price;
  final int estimatedDurationMinutes;
  final bool isAvailable;

  const ServiceModel({
    required this.id,
    required this.name,
    required this.shortDescription,
    required this.fullDescription,
    required this.price,
    required this.estimatedDurationMinutes,
    required this.isAvailable,
  });

  ServiceModel copyWith({
    String? id,
    String? name,
    String? shortDescription,
    String? fullDescription,
    double? price,
    int? estimatedDurationMinutes,
    bool? isAvailable,
  }) {
    return ServiceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      shortDescription: shortDescription ?? this.shortDescription,
      fullDescription: fullDescription ?? this.fullDescription,
      price: price ?? this.price,
      estimatedDurationMinutes:
          estimatedDurationMinutes ?? this.estimatedDurationMinutes,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}