class Restaurant {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final String address;
  final double latitude;
  final double longitude;
  final String phone;
  final String? website;
  final String hoursOpen; // e.g., "7:00 AM - 10:00 PM"
  final List<String> cuisineTypes; // Satvik, Veg, Vegan, etc.
  final String priceRange; // $, $$, $$$
  final List<String> specialties; // Khichdi, Prasadam, Lassi, etc.
  final int avgDeliveryTime; // in minutes
  final bool isOpen;
  final DateTime createdAt;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.phone,
    this.website,
    required this.hoursOpen,
    required this.cuisineTypes,
    required this.priceRange,
    required this.specialties,
    required this.avgDeliveryTime,
    required this.isOpen,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'phone': phone,
      'website': website,
      'hoursOpen': hoursOpen,
      'cuisineTypes': cuisineTypes,
      'priceRange': priceRange,
      'specialties': specialties,
      'avgDeliveryTime': avgDeliveryTime,
      'isOpen': isOpen,
      'createdAt': createdAt,
    };
  }

  factory Restaurant.fromMap(Map<String, dynamic> map) {
    return Restaurant(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      rating: map['rating']?.toDouble() ?? 0.0,
      reviewCount: map['reviewCount'] ?? 0,
      address: map['address'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      phone: map['phone'] ?? '',
      website: map['website'],
      hoursOpen: map['hoursOpen'] ?? '9:00 AM - 9:00 PM',
      cuisineTypes: List<String>.from(map['cuisineTypes'] ?? []),
      priceRange: map['priceRange'] ?? '\$\$',
      specialties: List<String>.from(map['specialties'] ?? []),
      avgDeliveryTime: map['avgDeliveryTime'] ?? 30,
      isOpen: map['isOpen'] ?? true,
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  Restaurant copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    double? rating,
    int? reviewCount,
    String? address,
    double? latitude,
    double? longitude,
    String? phone,
    String? website,
    String? hoursOpen,
    List<String>? cuisineTypes,
    String? priceRange,
    List<String>? specialties,
    int? avgDeliveryTime,
    bool? isOpen,
    DateTime? createdAt,
  }) {
    return Restaurant(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      hoursOpen: hoursOpen ?? this.hoursOpen,
      cuisineTypes: cuisineTypes ?? this.cuisineTypes,
      priceRange: priceRange ?? this.priceRange,
      specialties: specialties ?? this.specialties,
      avgDeliveryTime: avgDeliveryTime ?? this.avgDeliveryTime,
      isOpen: isOpen ?? this.isOpen,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
