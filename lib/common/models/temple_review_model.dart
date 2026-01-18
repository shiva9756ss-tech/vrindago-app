class TempleReview {
  final String id;
  final String templeId;
  final String userId;
  final String userName;
  final String userImage;
  final double rating;
  final String title;
  final String comment;
  final List<String> imageUrls;
  final int helpfulCount;
  final DateTime createdAt;

  TempleReview({
    required this.id,
    required this.templeId,
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.rating,
    required this.title,
    required this.comment,
    required this.imageUrls,
    required this.helpfulCount,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'templeId': templeId,
      'userId': userId,
      'userName': userName,
      'userImage': userImage,
      'rating': rating,
      'title': title,
      'comment': comment,
      'imageUrls': imageUrls,
      'helpfulCount': helpfulCount,
      'createdAt': createdAt,
    };
  }

  factory TempleReview.fromMap(Map<String, dynamic> map) {
    return TempleReview(
      id: map['id'] ?? '',
      templeId: map['templeId'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      userImage: map['userImage'] ?? '',
      rating: map['rating']?.toDouble() ?? 0.0,
      title: map['title'] ?? '',
      comment: map['comment'] ?? '',
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      helpfulCount: map['helpfulCount'] ?? 0,
      createdAt: map['createdAt']?.toDate() ?? DateTime.now(),
    );
  }
}
