import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../models/guide_model.dart';
import '../models/tour_model.dart';
import '../models/service_booking_model.dart';

class ServiceProviderService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Reactive variables for guides
  final RxList<Guide> allGuides = RxList<Guide>([]);
  final RxList<Guide> filteredGuides = RxList<Guide>([]);
  final RxBool isLoadingGuides = RxBool(false);

  // Reactive variables for tours
  final RxList<Tour> allTours = RxList<Tour>([]);
  final RxList<Tour> filteredTours = RxList<Tour>([]);
  final RxBool isLoadingTours = RxBool(false);

  // Filters
  final RxString searchQuery = RxString('');
  final RxList<String> selectedLanguages = RxList<String>([]);
  final RxList<String> selectedCategories = RxList<String>([]);
  final Rx<double> maxPrice = Rx<double>(5000.0);
  final RxBool onlyAvailable = RxBool(false);

  @override
  void onInit() {
    super.onInit();
    fetchAllGuides();
    fetchAllTours();
  }

  // ==================== GUIDE METHODS ====================

  // Fetch all guides
  Future<void> fetchAllGuides() async {
    try {
      isLoadingGuides.value = true;
      final QuerySnapshot snapshot = await _firestore
          .collection('guides')
          .where('isAvailable', isEqualTo: true)
          .orderBy('rating', descending: true)
          .get();

      allGuides.value = snapshot.docs
          .map((doc) => Guide.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      _applyGuideFilters();
    } catch (e) {
      print('Error fetching guides: $e');
      Get.snackbar('Error', 'Failed to load guides');
    } finally {
      isLoadingGuides.value = false;
    }
  }

  // Search guides
  void searchGuides(String query) {
    searchQuery.value = query;
    _applyGuideFilters();
  }

  // Toggle language filter
  void toggleLanguageFilter(String language) {
    if (selectedLanguages.contains(language)) {
      selectedLanguages.remove(language);
    } else {
      selectedLanguages.add(language);
    }
    _applyGuideFilters();
  }

  // Toggle category filter
  void toggleCategoryFilter(String category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
    _applyGuideFilters();
  }

  // Update max price
  void updateMaxPrice(double price) {
    maxPrice.value = price;
    _applyGuideFilters();
  }

  // Toggle available only
  void toggleAvailableOnly(bool value) {
    onlyAvailable.value = value;
    _applyGuideFilters();
  }

  // Apply guide filters
  void _applyGuideFilters() {
    List<Guide> filtered = allGuides.toList();

    // Search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((guide) =>
              guide.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
              guide.specialization
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase()) ||
              guide.description
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase()))
          .toList();
    }

    // Language filter
    if (selectedLanguages.isNotEmpty) {
      filtered = filtered
          .where((guide) =>
              selectedLanguages.any((lang) => guide.languages.contains(lang)))
          .toList();
    }

    // Category filter
    if (selectedCategories.isNotEmpty) {
      filtered = filtered
          .where((guide) =>
              selectedCategories.any((cat) => guide.tourTypes.contains(cat)))
          .toList();
    }

    // Price filter
    filtered = filtered
        .where((guide) => guide.pricePerHour <= maxPrice.value)
        .toList();

    // Available filter
    if (onlyAvailable.value) {
      filtered = filtered.where((guide) => guide.isAvailable).toList();
    }

    filteredGuides.value = filtered;
  }

  // Get single guide
  Future<Guide?> getGuide(String guideId) async {
    try {
      final DocumentSnapshot doc =
          await _firestore.collection('guides').doc(guideId).get();

      if (doc.exists) {
        return Guide.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error fetching guide: $e');
      return null;
    }
  }

  // Clear guide filters
  void clearGuideFilters() {
    searchQuery.value = '';
    selectedLanguages.clear();
    selectedCategories.clear();
    maxPrice.value = 5000.0;
    onlyAvailable.value = false;
    _applyGuideFilters();
  }

  // ==================== TOUR METHODS ====================

  // Fetch all tours
  Future<void> fetchAllTours() async {
    try {
      isLoadingTours.value = true;
      final QuerySnapshot snapshot = await _firestore
          .collection('tours')
          .where('isAvailable', isEqualTo: true)
          .orderBy('rating', descending: true)
          .get();

      allTours.value = snapshot.docs
          .map((doc) => Tour.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      _applyTourFilters();
    } catch (e) {
      print('Error fetching tours: $e');
      Get.snackbar('Error', 'Failed to load tours');
    } finally {
      isLoadingTours.value = false;
    }
  }

  // Search tours
  void searchTours(String query) {
    searchQuery.value = query;
    _applyTourFilters();
  }

  // Apply tour filters
  void _applyTourFilters() {
    List<Tour> filtered = allTours.toList();

    // Search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((tour) =>
              tour.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
              tour.description
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase()) ||
              tour.highlights.any(
                  (h) => h.toLowerCase().contains(searchQuery.toLowerCase())))
          .toList();
    }

    // Language filter
    if (selectedLanguages.isNotEmpty) {
      filtered = filtered
          .where((tour) =>
              selectedLanguages.any((lang) => tour.languages.contains(lang)))
          .toList();
    }

    // Category filter
    if (selectedCategories.isNotEmpty) {
      filtered = filtered
          .where((tour) => selectedCategories.contains(tour.category))
          .toList();
    }

    // Price filter
    filtered = filtered
        .where((tour) => tour.pricePerPerson <= maxPrice.value)
        .toList();

    // Available filter
    if (onlyAvailable.value) {
      filtered = filtered.where((tour) => tour.isAvailable).toList();
    }

    filteredTours.value = filtered;
  }

  // Get single tour
  Future<Tour?> getTour(String tourId) async {
    try {
      final DocumentSnapshot doc =
          await _firestore.collection('tours').doc(tourId).get();

      if (doc.exists) {
        return Tour.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error fetching tour: $e');
      return null;
    }
  }

  // Clear tour filters
  void clearTourFilters() {
    searchQuery.value = '';
    selectedLanguages.clear();
    selectedCategories.clear();
    maxPrice.value = 5000.0;
    onlyAvailable.value = false;
    _applyTourFilters();
  }

  // ==================== BOOKING METHODS ====================

  // Book a guide or tour
  Future<String?> createServiceBooking({
    required String serviceId,
    required String serviceType, // 'guide' or 'tour'
    required String userId,
    required String userName,
    required String userEmail,
    required String serviceName,
    required DateTime bookingDate,
    required int numberOfPeople,
    required double pricePerPerson,
    String? specialRequests,
  }) async {
    try {
      final double totalPrice = pricePerPerson * numberOfPeople;
      final String confirmationNumber =
          'SVC${DateTime.now().millisecondsSinceEpoch}';

      final ServiceBooking booking = ServiceBooking(
        id: _firestore.collection('service_bookings').doc().id,
        serviceId: serviceId,
        serviceType: serviceType,
        userId: userId,
        userName: userName,
        userEmail: userEmail,
        guideName: serviceName,
        bookingDate: bookingDate,
        numberOfPeople: numberOfPeople,
        pricePerPerson: pricePerPerson,
        totalPrice: totalPrice,
        status: 'pending',
        paymentStatus: 'unpaid',
        bookedAt: DateTime.now(),
        specialRequests: specialRequests,
        confirmationNumber: confirmationNumber,
      );

      // Save to global bookings collection
      await _firestore
          .collection('service_bookings')
          .doc(booking.id)
          .set(booking.toMap());

      // Save to user's bookings subcollection
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('service_bookings')
          .doc(booking.id)
          .set(booking.toMap());

      Get.snackbar('Success', 'Booking created: $confirmationNumber');
      return booking.id;
    } catch (e) {
      print('Error creating service booking: $e');
      Get.snackbar('Error', 'Failed to create booking');
      return null;
    }
  }

  // Get user service bookings
  Future<List<ServiceBooking>> getUserServiceBookings(String userId) async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('service_bookings')
          .orderBy('bookedAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) =>
              ServiceBooking.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching user service bookings: $e');
      return [];
    }
  }

  // Cancel service booking
  Future<bool> cancelServiceBooking(String bookingId, String userId) async {
    try {
      await _firestore
          .collection('service_bookings')
          .doc(bookingId)
          .update({'status': 'cancelled', 'paymentStatus': 'refunded'});

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('service_bookings')
          .doc(bookingId)
          .update({'status': 'cancelled', 'paymentStatus': 'refunded'});

      Get.snackbar('Success', 'Booking cancelled');
      return true;
    } catch (e) {
      print('Error cancelling service booking: $e');
      Get.snackbar('Error', 'Failed to cancel booking');
      return false;
    }
  }

  // ==================== UTILITY METHODS ====================

  // Get language options
  List<String> getLanguageOptions() {
    return ['English', 'Hindi', 'Sanskrit', 'Bengali', 'Gujarati'];
  }

  // Get guide category options
  List<String> getGuideCategoryOptions() {
    return [
      'Temple Tours',
      'Historical',
      'Spiritual Guide',
      'Cultural',
      'Adventure'
    ];
  }

  // Get tour category options
  List<String> getTourCategoryOptions() {
    return [
      'Temple Tour',
      'Historical Tour',
      'Spiritual Journey',
      'City Tour',
      'Heritage Walk'
    ];
  }

  // Get difficulty level options
  List<String> getDifficultyLevelOptions() {
    return ['Easy', 'Moderate', 'Hard'];
  }

  // Get top rated guides
  Future<List<Guide>> getTopRatedGuides({int limit = 5}) async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection('guides')
          .where('isAvailable', isEqualTo: true)
          .orderBy('rating', descending: true)
          .limit(limit)
          .get();

      return snapshot.docs
          .map((doc) => Guide.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching top rated guides: $e');
      return [];
    }
  }

  // Get top rated tours
  Future<List<Tour>> getTopRatedTours({int limit = 5}) async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection('tours')
          .where('isAvailable', isEqualTo: true)
          .orderBy('rating', descending: true)
          .limit(limit)
          .get();

      return snapshot.docs
          .map((doc) => Tour.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching top rated tours: $e');
      return [];
    }
  }
}
