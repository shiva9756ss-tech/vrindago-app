class Room {
  final String id;
  final String hotelName;
  final String hotelId;
  final String roomType; // Single, Double, Deluxe, AC, Non-AC
  final String description;
  final double price; // Per night in INR
  final double rating;
  final int reviewCount;
  final List<String> imageUrls;
  final int capacity; // Number of guests
  final List<String> amenities; // WiFi, AC, TV, etc.
  final bool isAvailable;
  final List<String> availableDates; // ISO format dates
  final String address;
  final double latitude;
  final double longitude;
  final String phone;
  final String checkInTime;
  final String checkOutTime;
  final List<String> policies; // Cancellation, refund, etc.
  final DateTime createdAt;

  Room({
    required this.id,
    required this.hotelName,
    required this.hotelId,
    required this.roomType,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.imageUrls,
    required this.capacity,
    required this.amenities,
    required this.isAvailable,
    required this.availableDates,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.phone,
    required this.checkInTime,
    required this.checkOutTime,
    required this.policies,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'hotelName': hotelName,
      'hotelId': hotelId,
      'roomType': roomType,
      'description': description,
      'price': price,
      'rating': rating,
      'reviewCount': reviewCount,
      'imageUrls': imageUrls,
      'capacity': capacity,
      'amenities': amenities,
      'isAvailable': isAvailable,
      'availableDates': availableDates,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'phone': phone,
      'checkInTime': checkInTime,
      'checkOutTime': checkOutTime,
      'policies': policies,
      'createdAt': createdAt,
    };
  }

  factory Room.fromMap(Map<String, dynamic> map) {
    return Room(
      id: map['id'] ?? '',
      hotelName: map['hotelName'] ?? '',
      hotelId: map['hotelId'] ?? '',
      roomType: map['roomType'] ?? '',
      description: map['description'] ?? '',
      price: map['price']?.toDouble() ?? 0.0,
      rating: map['rating']?.toDouble() ?? 0.0,
      reviewCount: map['reviewCount'] ?? 0,
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      capacity: map['capacity'] ?? 1,
      amenities: List<String>.from(map['amenities'] ?? []),
      isAvailable: map['isAvailable'] ?? false,
      availableDates: List<String>.from(map['availableDates'] ?? []),
      address: map['address'] ?? '',
      latitude: map['latitude']?.toDouble() ?? 0.0,
      longitude: map['longitude']?.toDouble() ?? 0.0,
      phone: map['phone'] ?? '',
      checkInTime: map['checkInTime'] ?? '2:00 PM',
      checkOutTime: map['checkOutTime'] ?? '11:00 AM',
      policies: List<String>.from(map['policies'] ?? []),
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  Room copyWith({
    String? id,
    String? hotelName,
    String? hotelId,
    String? roomType,
    String? description,
    double? price,
    double? rating,
    int? reviewCount,
    List<String>? imageUrls,
    int? capacity,
    List<String>? amenities,
    bool? isAvailable,
    List<String>? availableDates,
    String? address,
    double? latitude,
    double? longitude,
    String? phone,
    String? checkInTime,
    String? checkOutTime,
    List<String>? policies,
    DateTime? createdAt,
  }) {
    return Room(
      id: id ?? this.id,
      hotelName: hotelName ?? this.hotelName,
      hotelId: hotelId ?? this.hotelId,
      roomType: roomType ?? this.roomType,
      description: description ?? this.description,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      imageUrls: imageUrls ?? this.imageUrls,
      capacity: capacity ?? this.capacity,
      amenities: amenities ?? this.amenities,
      isAvailable: isAvailable ?? this.isAvailable,
      availableDates: availableDates ?? this.availableDates,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      phone: phone ?? this.phone,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      policies: policies ?? this.policies,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
