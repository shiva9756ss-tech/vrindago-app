class Guide {
  final String id;
  final String name;
  final String profileImageUrl;
  final double rating;
  final int reviewCount;
  final String
      specialization; // Temple Tours, City Tours, Spiritual Guide, etc.
  final List<String> languages; // English, Hindi, Sanskrit, etc.
  final double pricePerHour; // in INR
  final String experience; // e.g., "5 years"
  final String description;
  final List<String> certifications; // Licensed Guide, etc.
  final bool isAvailable;
  final String phone;
  final String? website;
  final List<String>
      tourTypes; // Temple, Historical, Spiritual, Adventure, etc.
  final int totalToursCompleted;
  final List<String> reviews; // Array of review IDs
  final DateTime createdAt;

  Guide({
    required this.id,
    required this.name,
    required this.profileImageUrl,
    required this.rating,
    required this.reviewCount,
    required this.specialization,
    required this.languages,
    required this.pricePerHour,
    required this.experience,
    required this.description,
    required this.certifications,
    required this.isAvailable,
    required this.phone,
    this.website,
    required this.tourTypes,
    required this.totalToursCompleted,
    required this.reviews,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'profileImageUrl': profileImageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'specialization': specialization,
      'languages': languages,
      'pricePerHour': pricePerHour,
      'experience': experience,
      'description': description,
      'certifications': certifications,
      'isAvailable': isAvailable,
      'phone': phone,
      'website': website,
      'tourTypes': tourTypes,
      'totalToursCompleted': totalToursCompleted,
      'reviews': reviews,
      'createdAt': createdAt,
    };
  }

  factory Guide.fromMap(Map<String, dynamic> map) {
    return Guide(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      profileImageUrl: map['profileImageUrl'] ?? '',
      rating: map['rating']?.toDouble() ?? 0.0,
      reviewCount: map['reviewCount'] ?? 0,
      specialization: map['specialization'] ?? '',
      languages: List<String>.from(map['languages'] ?? []),
      pricePerHour: map['pricePerHour']?.toDouble() ?? 0.0,
      experience: map['experience'] ?? '',
      description: map['description'] ?? '',
      certifications: List<String>.from(map['certifications'] ?? []),
      isAvailable: map['isAvailable'] ?? true,
      phone: map['phone'] ?? '',
      website: map['website'],
      tourTypes: List<String>.from(map['tourTypes'] ?? []),
      totalToursCompleted: map['totalToursCompleted'] ?? 0,
      reviews: List<String>.from(map['reviews'] ?? []),
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  Guide copyWith({
    String? id,
    String? name,
    String? profileImageUrl,
    double? rating,
    int? reviewCount,
    String? specialization,
    List<String>? languages,
    double? pricePerHour,
    String? experience,
    String? description,
    List<String>? certifications,
    bool? isAvailable,
    String? phone,
    String? website,
    List<String>? tourTypes,
    int? totalToursCompleted,
    List<String>? reviews,
    DateTime? createdAt,
  }) {
    return Guide(
      id: id ?? this.id,
      name: name ?? this.name,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      specialization: specialization ?? this.specialization,
      languages: languages ?? this.languages,
      pricePerHour: pricePerHour ?? this.pricePerHour,
      experience: experience ?? this.experience,
      description: description ?? this.description,
      certifications: certifications ?? this.certifications,
      isAvailable: isAvailable ?? this.isAvailable,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      tourTypes: tourTypes ?? this.tourTypes,
      totalToursCompleted: totalToursCompleted ?? this.totalToursCompleted,
      reviews: reviews ?? this.reviews,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
