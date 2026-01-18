class ServiceBooking {
  final String id;
  final String serviceId; // Guide or Tour ID
  final String serviceType; // 'guide' or 'tour'
  final String userId;
  final String userName;
  final String userEmail;
  final String guideName;
  final DateTime bookingDate;
  final int numberOfPeople;
  final double pricePerPerson;
  final double totalPrice;
  final String status; // pending, confirmed, completed, cancelled
  final String paymentStatus; // unpaid, paid, refunded
  final DateTime bookedAt;
  final String? specialRequests;
  final String? confirmationNumber;
  final String? serviceProviderNotes;

  ServiceBooking({
    required this.id,
    required this.serviceId,
    required this.serviceType,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.guideName,
    required this.bookingDate,
    required this.numberOfPeople,
    required this.pricePerPerson,
    required this.totalPrice,
    required this.status,
    required this.paymentStatus,
    required this.bookedAt,
    this.specialRequests,
    this.confirmationNumber,
    this.serviceProviderNotes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'serviceId': serviceId,
      'serviceType': serviceType,
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'guideName': guideName,
      'bookingDate': bookingDate,
      'numberOfPeople': numberOfPeople,
      'pricePerPerson': pricePerPerson,
      'totalPrice': totalPrice,
      'status': status,
      'paymentStatus': paymentStatus,
      'bookedAt': bookedAt,
      'specialRequests': specialRequests,
      'confirmationNumber': confirmationNumber,
      'serviceProviderNotes': serviceProviderNotes,
    };
  }

  factory ServiceBooking.fromMap(Map<String, dynamic> map) {
    return ServiceBooking(
      id: map['id'] ?? '',
      serviceId: map['serviceId'] ?? '',
      serviceType: map['serviceType'] ?? 'guide',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      userEmail: map['userEmail'] ?? '',
      guideName: map['guideName'] ?? '',
      bookingDate: map['bookingDate']?.toDate() ?? DateTime.now(),
      numberOfPeople: map['numberOfPeople'] ?? 1,
      pricePerPerson: map['pricePerPerson']?.toDouble() ?? 0.0,
      totalPrice: map['totalPrice']?.toDouble() ?? 0.0,
      status: map['status'] ?? 'pending',
      paymentStatus: map['paymentStatus'] ?? 'unpaid',
      bookedAt: map['bookedAt']?.toDate() ?? DateTime.now(),
      specialRequests: map['specialRequests'],
      confirmationNumber: map['confirmationNumber'],
      serviceProviderNotes: map['serviceProviderNotes'],
    );
  }

  ServiceBooking copyWith({
    String? id,
    String? serviceId,
    String? serviceType,
    String? userId,
    String? userName,
    String? userEmail,
    String? guideName,
    DateTime? bookingDate,
    int? numberOfPeople,
    double? pricePerPerson,
    double? totalPrice,
    String? status,
    String? paymentStatus,
    DateTime? bookedAt,
    String? specialRequests,
    String? confirmationNumber,
    String? serviceProviderNotes,
  }) {
    return ServiceBooking(
      id: id ?? this.id,
      serviceId: serviceId ?? this.serviceId,
      serviceType: serviceType ?? this.serviceType,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      guideName: guideName ?? this.guideName,
      bookingDate: bookingDate ?? this.bookingDate,
      numberOfPeople: numberOfPeople ?? this.numberOfPeople,
      pricePerPerson: pricePerPerson ?? this.pricePerPerson,
      totalPrice: totalPrice ?? this.totalPrice,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      bookedAt: bookedAt ?? this.bookedAt,
      specialRequests: specialRequests ?? this.specialRequests,
      confirmationNumber: confirmationNumber ?? this.confirmationNumber,
      serviceProviderNotes: serviceProviderNotes ?? this.serviceProviderNotes,
    );
  }
}
