import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../models/room_model.dart';
import '../models/room_booking_model.dart';

class RoomService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Reactive variables
  final RxList<Room> allRooms = RxList<Room>([]);
  final RxList<Room> filteredRooms = RxList<Room>([]);
  final RxBool isLoading = RxBool(false);
  final RxString searchQuery = RxString('');
  final RxList<String> selectedAmenities = RxList<String>([]);
  final Rx<double> maxPrice = Rx<double>(10000.0);
  final Rx<int> minCapacity = Rx<int>(1);
  final RxList<String> selectedRoomTypes = RxList<String>([]);

  @override
  void onInit() {
    super.onInit();
    fetchAllRooms();
  }

  // Fetch all rooms with availability
  Future<void> fetchAllRooms() async {
    try {
      isLoading.value = true;
      final QuerySnapshot snapshot = await _firestore
          .collection('rooms')
          .where('isAvailable', isEqualTo: true)
          .orderBy('rating', descending: true)
          .get();

      allRooms.value = snapshot.docs
          .map((doc) => Room.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      _applyFilters();
    } catch (e) {
      print('Error fetching rooms: $e');
      Get.snackbar('Error', 'Failed to load rooms');
    } finally {
      isLoading.value = false;
    }
  }

  // Search rooms by hotel name or room type
  void searchRooms(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  // Toggle amenity filter
  void toggleAmenityFilter(String amenity) {
    if (selectedAmenities.contains(amenity)) {
      selectedAmenities.remove(amenity);
    } else {
      selectedAmenities.add(amenity);
    }
    _applyFilters();
  }

  // Toggle room type filter
  void toggleRoomTypeFilter(String roomType) {
    if (selectedRoomTypes.contains(roomType)) {
      selectedRoomTypes.remove(roomType);
    } else {
      selectedRoomTypes.add(roomType);
    }
    _applyFilters();
  }

  // Update price filter
  void updateMaxPrice(double price) {
    maxPrice.value = price;
    _applyFilters();
  }

  // Update capacity filter
  void updateMinCapacity(int capacity) {
    minCapacity.value = capacity;
    _applyFilters();
  }

  // Apply all filters
  void _applyFilters() {
    List<Room> filtered = allRooms.toList();

    // Search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((room) =>
              room.hotelName
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase()) ||
              room.roomType.toLowerCase().contains(searchQuery.toLowerCase()) ||
              room.description
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase()))
          .toList();
    }

    // Room type filter
    if (selectedRoomTypes.isNotEmpty) {
      filtered = filtered
          .where((room) => selectedRoomTypes.contains(room.roomType))
          .toList();
    }

    // Amenities filter
    if (selectedAmenities.isNotEmpty) {
      filtered = filtered
          .where((room) => selectedAmenities
              .every((amenity) => room.amenities.contains(amenity)))
          .toList();
    }

    // Price filter
    filtered = filtered.where((room) => room.price <= maxPrice.value).toList();

    // Capacity filter
    filtered =
        filtered.where((room) => room.capacity >= minCapacity.value).toList();

    filteredRooms.value = filtered;
  }

  // Get single room details
  Future<Room?> getRoom(String roomId) async {
    try {
      final DocumentSnapshot doc =
          await _firestore.collection('rooms').doc(roomId).get();

      if (doc.exists) {
        return Room.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error fetching room: $e');
      return null;
    }
  }

  // Check room availability for date range
  Future<bool> checkAvailability(
      String roomId, DateTime checkIn, DateTime checkOut) async {
    try {
      final DocumentSnapshot doc =
          await _firestore.collection('rooms').doc(roomId).get();

      if (doc.exists) {
        final room = Room.fromMap(doc.data() as Map<String, dynamic>);
        final checkInStr = checkIn.toIso8601String().split('T')[0];
        final checkOutStr = checkOut.toIso8601String().split('T')[0];

        // Check if all dates in range are in availableDates
        for (int i = 0; i <= checkOut.difference(checkIn).inDays; i++) {
          final date = checkIn.add(Duration(days: i));
          final dateStr = date.toIso8601String().split('T')[0];
          if (!room.availableDates.contains(dateStr)) {
            return false;
          }
        }
        return true;
      }
      return false;
    } catch (e) {
      print('Error checking availability: $e');
      return false;
    }
  }

  // Create room booking
  Future<String?> createBooking({
    required String roomId,
    required String userId,
    required String userName,
    required String userEmail,
    required DateTime checkInDate,
    required DateTime checkOutDate,
    required int numberOfGuests,
    String? specialRequests,
  }) async {
    try {
      final int numberOfNights = checkOutDate.difference(checkInDate).inDays;
      final Room? room = await getRoom(roomId);

      if (room == null) {
        Get.snackbar('Error', 'Room not found');
        return null;
      }

      final double totalPrice = room.price * numberOfNights;
      final String confirmationNumber =
          'BK${DateTime.now().millisecondsSinceEpoch}';

      final RoomBooking booking = RoomBooking(
        id: _firestore.collection('bookings').doc().id,
        roomId: roomId,
        userId: userId,
        userName: userName,
        userEmail: userEmail,
        checkInDate: checkInDate,
        checkOutDate: checkOutDate,
        numberOfGuests: numberOfGuests,
        numberOfNights: numberOfNights,
        totalPrice: totalPrice,
        roomPrice: room.price,
        status: 'pending',
        paymentStatus: 'unpaid',
        bookedAt: DateTime.now(),
        specialRequests: specialRequests,
        confirmationNumber: confirmationNumber,
      );

      await _firestore
          .collection('bookings')
          .doc(booking.id)
          .set(booking.toMap());

      // Update user bookings
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('bookings')
          .doc(booking.id)
          .set(booking.toMap());

      Get.snackbar('Success', 'Booking created: $confirmationNumber');
      return booking.id;
    } catch (e) {
      print('Error creating booking: $e');
      Get.snackbar('Error', 'Failed to create booking');
      return null;
    }
  }

  // Get user bookings
  Future<List<RoomBooking>> getUserBookings(String userId) async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('bookings')
          .orderBy('bookedAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => RoomBooking.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching user bookings: $e');
      return [];
    }
  }

  // Cancel booking
  Future<bool> cancelBooking(String bookingId, String userId) async {
    try {
      await _firestore
          .collection('bookings')
          .doc(bookingId)
          .update({'status': 'cancelled', 'paymentStatus': 'refunded'});

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('bookings')
          .doc(bookingId)
          .update({'status': 'cancelled', 'paymentStatus': 'refunded'});

      Get.snackbar('Success', 'Booking cancelled');
      return true;
    } catch (e) {
      print('Error cancelling booking: $e');
      Get.snackbar('Error', 'Failed to cancel booking');
      return false;
    }
  }

  // Clear all filters
  void clearFilters() {
    searchQuery.value = '';
    selectedAmenities.clear();
    selectedRoomTypes.clear();
    maxPrice.value = 10000.0;
    minCapacity.value = 1;
    _applyFilters();
  }

  // Get room type options
  List<String> getRoomTypeOptions() {
    return ['Single', 'Double', 'Deluxe', 'AC', 'Non-AC'];
  }

  // Get amenity options
  List<String> getAmenityOptions() {
    return ['WiFi', 'AC', 'TV', 'Hot Water', 'Attached Bathroom', 'Balcony'];
  }
}
