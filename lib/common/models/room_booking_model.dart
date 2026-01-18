class RoomBooking {
  final String id;
  final String roomId;
  final String userId;
  final String userName;
  final String userEmail;
  final DateTime checkInDate;
  final DateTime checkOutDate;
  final int numberOfGuests;
  final int numberOfNights;
  final double totalPrice;
  final double roomPrice;
  final String status; // pending, confirmed, cancelled, completed
  final String paymentStatus; // unpaid, paid, refunded
  final DateTime bookedAt;
  final String? specialRequests;
  final String? confirmationNumber;

  RoomBooking({
    required this.id,
    required this.roomId,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.checkInDate,
    required this.checkOutDate,
    required this.numberOfGuests,
    required this.numberOfNights,
    required this.totalPrice,
    required this.roomPrice,
    required this.status,
    required this.paymentStatus,
    required this.bookedAt,
    this.specialRequests,
    this.confirmationNumber,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'roomId': roomId,
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'checkInDate': checkInDate,
      'checkOutDate': checkOutDate,
      'numberOfGuests': numberOfGuests,
      'numberOfNights': numberOfNights,
      'totalPrice': totalPrice,
      'roomPrice': roomPrice,
      'status': status,
      'paymentStatus': paymentStatus,
      'bookedAt': bookedAt,
      'specialRequests': specialRequests,
      'confirmationNumber': confirmationNumber,
    };
  }

  factory RoomBooking.fromMap(Map<String, dynamic> map) {
    return RoomBooking(
      id: map['id'] ?? '',
      roomId: map['roomId'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      userEmail: map['userEmail'] ?? '',
      checkInDate: map['checkInDate']?.toDate() ?? DateTime.now(),
      checkOutDate: map['checkOutDate']?.toDate() ?? DateTime.now(),
      numberOfGuests: map['numberOfGuests'] ?? 1,
      numberOfNights: map['numberOfNights'] ?? 1,
      totalPrice: map['totalPrice']?.toDouble() ?? 0.0,
      roomPrice: map['roomPrice']?.toDouble() ?? 0.0,
      status: map['status'] ?? 'pending',
      paymentStatus: map['paymentStatus'] ?? 'unpaid',
      bookedAt: map['bookedAt']?.toDate() ?? DateTime.now(),
      specialRequests: map['specialRequests'],
      confirmationNumber: map['confirmationNumber'],
    );
  }

  RoomBooking copyWith({
    String? id,
    String? roomId,
    String? userId,
    String? userName,
    String? userEmail,
    DateTime? checkInDate,
    DateTime? checkOutDate,
    int? numberOfGuests,
    int? numberOfNights,
    double? totalPrice,
    double? roomPrice,
    String? status,
    String? paymentStatus,
    DateTime? bookedAt,
    String? specialRequests,
    String? confirmationNumber,
  }) {
    return RoomBooking(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      checkInDate: checkInDate ?? this.checkInDate,
      checkOutDate: checkOutDate ?? this.checkOutDate,
      numberOfGuests: numberOfGuests ?? this.numberOfGuests,
      numberOfNights: numberOfNights ?? this.numberOfNights,
      totalPrice: totalPrice ?? this.totalPrice,
      roomPrice: roomPrice ?? this.roomPrice,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      bookedAt: bookedAt ?? this.bookedAt,
      specialRequests: specialRequests ?? this.specialRequests,
      confirmationNumber: confirmationNumber ?? this.confirmationNumber,
    );
  }
}
