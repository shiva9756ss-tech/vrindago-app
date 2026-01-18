class MenuItem {
  final String id;
  final String restaurantId;
  final String name;
  final String description;
  final double price;
  final String category; // Starters, Mains, Desserts, Drinks, Snacks
  final String? imageUrl;
  final double rating;
  final int reviewCount;
  final bool isVegetarian;
  final bool isVegan;
  final String spicyLevel; // Mild, Medium, Hot, Very Hot
  final int calorieCount;
  final List<String> ingredients;
  final String? preparationTime; // e.g., "15 mins"
  final bool isPopular;
  final bool isAvailable;
  final DateTime createdAt;

  MenuItem({
    required this.id,
    required this.restaurantId,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.isVegetarian,
    required this.isVegan,
    required this.spicyLevel,
    required this.calorieCount,
    required this.ingredients,
    this.preparationTime,
    required this.isPopular,
    required this.isAvailable,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'restaurantId': restaurantId,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'isVegetarian': isVegetarian,
      'isVegan': isVegan,
      'spicyLevel': spicyLevel,
      'calorieCount': calorieCount,
      'ingredients': ingredients,
      'preparationTime': preparationTime,
      'isPopular': isPopular,
      'isAvailable': isAvailable,
      'createdAt': createdAt,
    };
  }

  factory MenuItem.fromMap(Map<String, dynamic> map) {
    return MenuItem(
      id: map['id'] ?? '',
      restaurantId: map['restaurantId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: map['price']?.toDouble() ?? 0.0,
      category: map['category'] ?? 'Mains',
      imageUrl: map['imageUrl'],
      rating: map['rating']?.toDouble() ?? 0.0,
      reviewCount: map['reviewCount'] ?? 0,
      isVegetarian: map['isVegetarian'] ?? true,
      isVegan: map['isVegan'] ?? false,
      spicyLevel: map['spicyLevel'] ?? 'Mild',
      calorieCount: map['calorieCount'] ?? 0,
      ingredients: List<String>.from(map['ingredients'] ?? []),
      preparationTime: map['preparationTime'],
      isPopular: map['isPopular'] ?? false,
      isAvailable: map['isAvailable'] ?? true,
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  MenuItem copyWith({
    String? id,
    String? restaurantId,
    String? name,
    String? description,
    double? price,
    String? category,
    String? imageUrl,
    double? rating,
    int? reviewCount,
    bool? isVegetarian,
    bool? isVegan,
    String? spicyLevel,
    int? calorieCount,
    List<String>? ingredients,
    String? preparationTime,
    bool? isPopular,
    bool? isAvailable,
    DateTime? createdAt,
  }) {
    return MenuItem(
      id: id ?? this.id,
      restaurantId: restaurantId ?? this.restaurantId,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isVegetarian: isVegetarian ?? this.isVegetarian,
      isVegan: isVegan ?? this.isVegan,
      spicyLevel: spicyLevel ?? this.spicyLevel,
      calorieCount: calorieCount ?? this.calorieCount,
      ingredients: ingredients ?? this.ingredients,
      preparationTime: preparationTime ?? this.preparationTime,
      isPopular: isPopular ?? this.isPopular,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
