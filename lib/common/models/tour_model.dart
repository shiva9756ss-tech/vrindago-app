class Tour {
  final String id;
  final String guideId;
  final String guideName;
  final String title;
  final String description;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final String
      category; // Temple Tour, Historical Tour, Spiritual Journey, etc.
  final int durationHours;
  final double pricePerPerson; // in INR
  final int maxGroupSize;
  final int minGroupSize;
  final List<String> languages;
  final List<String> highlights; // Key temples, sites, experiences
  final List<String> includedItems; // Meal, Transport, Entry Fee, Guide, etc.
  final String difficultyLevel; // Easy, Moderate, Hard
  final bool includesTransport;
  final bool includesMeal;
  final String departureTime; // e.g., "8:00 AM"
  final String returnTime; // e.g., "6:00 PM"
  final bool isAvailable;
  final int totalToursOffered;
  final DateTime createdAt;

  Tour({
    required this.id,
    required this.guideId,
    required this.guideName,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.category,
    required this.durationHours,
    required this.pricePerPerson,
    required this.maxGroupSize,
    required this.minGroupSize,
    required this.languages,
    required this.highlights,
    required this.includedItems,
    required this.difficultyLevel,
    required this.includesTransport,
    required this.includesMeal,
    required this.departureTime,
    required this.returnTime,
    required this.isAvailable,
    required this.totalToursOffered,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'guideId': guideId,
      'guideName': guideName,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'category': category,
      'durationHours': durationHours,
      'pricePerPerson': pricePerPerson,
      'maxGroupSize': maxGroupSize,
      'minGroupSize': minGroupSize,
      'languages': languages,
      'highlights': highlights,
      'includedItems': includedItems,
      'difficultyLevel': difficultyLevel,
      'includesTransport': includesTransport,
      'includesMeal': includesMeal,
      'departureTime': departureTime,
      'returnTime': returnTime,
      'isAvailable': isAvailable,
      'totalToursOffered': totalToursOffered,
      'createdAt': createdAt,
    };
  }

  factory Tour.fromMap(Map<String, dynamic> map) {
    return Tour(
      id: map['id'] ?? '',
      guideId: map['guideId'] ?? '',
      guideName: map['guideName'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      rating: map['rating']?.toDouble() ?? 0.0,
      reviewCount: map['reviewCount'] ?? 0,
      category: map['category'] ?? '',
      durationHours: map['durationHours'] ?? 1,
      pricePerPerson: map['pricePerPerson']?.toDouble() ?? 0.0,
      maxGroupSize: map['maxGroupSize'] ?? 10,
      minGroupSize: map['minGroupSize'] ?? 1,
      languages: List<String>.from(map['languages'] ?? []),
      highlights: List<String>.from(map['highlights'] ?? []),
      includedItems: List<String>.from(map['includedItems'] ?? []),
      difficultyLevel: map['difficultyLevel'] ?? 'Easy',
      includesTransport: map['includesTransport'] ?? false,
      includesMeal: map['includesMeal'] ?? false,
      departureTime: map['departureTime'] ?? '9:00 AM',
      returnTime: map['returnTime'] ?? '5:00 PM',
      isAvailable: map['isAvailable'] ?? true,
      totalToursOffered: map['totalToursOffered'] ?? 0,
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  Tour copyWith({
    String? id,
    String? guideId,
    String? guideName,
    String? title,
    String? description,
    String? imageUrl,
    double? rating,
    int? reviewCount,
    String? category,
    int? durationHours,
    double? pricePerPerson,
    int? maxGroupSize,
    int? minGroupSize,
    List<String>? languages,
    List<String>? highlights,
    List<String>? includedItems,
    String? difficultyLevel,
    bool? includesTransport,
    bool? includesMeal,
    String? departureTime,
    String? returnTime,
    bool? isAvailable,
    int? totalToursOffered,
    DateTime? createdAt,
  }) {
    return Tour(
      id: id ?? this.id,
      guideId: guideId ?? this.guideId,
      guideName: guideName ?? this.guideName,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      category: category ?? this.category,
      durationHours: durationHours ?? this.durationHours,
      pricePerPerson: pricePerPerson ?? this.pricePerPerson,
      maxGroupSize: maxGroupSize ?? this.maxGroupSize,
      minGroupSize: minGroupSize ?? this.minGroupSize,
      languages: languages ?? this.languages,
      highlights: highlights ?? this.highlights,
      includedItems: includedItems ?? this.includedItems,
      difficultyLevel: difficultyLevel ?? this.difficultyLevel,
      includesTransport: includesTransport ?? this.includesTransport,
      includesMeal: includesMeal ?? this.includesMeal,
      departureTime: departureTime ?? this.departureTime,
      returnTime: returnTime ?? this.returnTime,
      isAvailable: isAvailable ?? this.isAvailable,
      totalToursOffered: totalToursOffered ?? this.totalToursOffered,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
