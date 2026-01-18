class User {
  final String id;
  final String email;
  final String? phone;
  final String? name;
  final String? profileImageUrl;
  final String? bio;
  final List<String> savedFavorites;
  final DateTime createdAt;
  final DateTime? lastUpdated;
  final Map<String, dynamic>? preferences;

  User({
    required this.id,
    required this.email,
    this.phone,
    this.name,
    this.profileImageUrl,
    this.bio,
    this.savedFavorites = const [],
    required this.createdAt,
    this.lastUpdated,
    this.preferences,
  });

  // Convert User to JSON for Firebase
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'phone': phone,
      'name': name,
      'profileImageUrl': profileImageUrl,
      'bio': bio,
      'savedFavorites': savedFavorites,
      'createdAt': createdAt.toIso8601String(),
      'lastUpdated': lastUpdated?.toIso8601String(),
      'preferences': preferences,
    };
  }

  // Create User from Firebase document
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'],
      name: map['name'],
      profileImageUrl: map['profileImageUrl'],
      bio: map['bio'],
      savedFavorites: List<String>.from(map['savedFavorites'] ?? []),
      createdAt: DateTime.parse(
        map['createdAt'] ?? DateTime.now().toIso8601String(),
      ),
      lastUpdated: map['lastUpdated'] != null
          ? DateTime.parse(map['lastUpdated'])
          : null,
      preferences: map['preferences'],
    );
  }

  // Copy with
  User copyWith({
    String? id,
    String? email,
    String? phone,
    String? name,
    String? profileImageUrl,
    String? bio,
    List<String>? savedFavorites,
    DateTime? createdAt,
    DateTime? lastUpdated,
    Map<String, dynamic>? preferences,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      bio: bio ?? this.bio,
      savedFavorites: savedFavorites ?? this.savedFavorites,
      createdAt: createdAt ?? this.createdAt,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      preferences: preferences ?? this.preferences,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, email: $email, name: $name)';
  }
}
