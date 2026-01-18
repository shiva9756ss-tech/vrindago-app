import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../models/temple_model.dart';
import '../models/temple_review_model.dart';

class TempleService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Observable lists for reactive updates
  final RxList<Temple> allTemples = RxList<Temple>();
  final RxList<Temple> filteredTemples = RxList<Temple>();
  final RxBool isLoading = false.obs;
  final RxString searchQuery = ''.obs;
  final RxList<String> selectedTags = RxList<String>();

  // Fetch all temples
  Future<void> fetchAllTemples() async {
    try {
      isLoading.value = true;
      final QuerySnapshot snapshot =
          await _firestore.collection('temples').get();

      allTemples.value = snapshot.docs
          .map((doc) => Temple.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      // Sort by rating
      allTemples.sort((a, b) => b.rating.compareTo(a.rating));
      filteredTemples.value = allTemples;
    } catch (e) {
      print('Error fetching temples: $e');
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  // Search temples by name or description
  void searchTemples(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  // Filter by tags
  void toggleTagFilter(String tag) {
    if (selectedTags.contains(tag)) {
      selectedTags.remove(tag);
    } else {
      selectedTags.add(tag);
    }
    _applyFilters();
  }

  // Apply all filters
  void _applyFilters() {
    filteredTemples.value = allTemples.where((temple) {
      // Search by name/description
      final matchesSearch = searchQuery.value.isEmpty ||
          temple.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
          temple.description
              .toLowerCase()
              .contains(searchQuery.value.toLowerCase());

      // Filter by tags
      final matchesTags = selectedTags.isEmpty ||
          selectedTags.every((tag) => temple.tags.contains(tag));

      return matchesSearch && matchesTags;
    }).toList();
  }

  // Fetch single temple
  Future<Temple?> getTemple(String templeId) async {
    try {
      final DocumentSnapshot snapshot =
          await _firestore.collection('temples').doc(templeId).get();
      if (snapshot.exists) {
        return Temple.fromMap(snapshot.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error fetching temple: $e');
      return null;
    }
  }

  // Fetch reviews for a temple
  Future<List<TempleReview>> getTempleReviews(String templeId) async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection('temples')
          .doc(templeId)
          .collection('reviews')
          .orderBy('createdAt', descending: true)
          .limit(20)
          .get();

      return snapshot.docs
          .map(
              (doc) => TempleReview.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching reviews: $e');
      return [];
    }
  }

  // Add review for a temple
  Future<bool> addTempleReview(
    String templeId,
    TempleReview review,
  ) async {
    try {
      await _firestore
          .collection('temples')
          .doc(templeId)
          .collection('reviews')
          .doc(review.id)
          .set(review.toMap());

      // Update temple rating
      await _updateTempleRating(templeId);
      return true;
    } catch (e) {
      print('Error adding review: $e');
      return false;
    }
  }

  // Update temple average rating
  Future<void> _updateTempleRating(String templeId) async {
    try {
      final QuerySnapshot reviews = await _firestore
          .collection('temples')
          .doc(templeId)
          .collection('reviews')
          .get();

      if (reviews.docs.isEmpty) return;

      double totalRating = 0;
      for (var doc in reviews.docs) {
        totalRating += (doc['rating'] as num).toDouble();
      }

      double averageRating = totalRating / reviews.docs.length;
      int reviewCount = reviews.docs.length;

      await _firestore.collection('temples').doc(templeId).update({
        'rating': averageRating,
        'reviewCount': reviewCount,
        'updatedAt': DateTime.now(),
      });
    } catch (e) {
      print('Error updating rating: $e');
    }
  }

  // Add temple to favorites
  Future<void> addToFavorites(String userId, String templeId) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'favoriteTemples': FieldValue.arrayUnion([templeId]),
      });
    } catch (e) {
      print('Error adding to favorites: $e');
    }
  }

  // Remove temple from favorites
  Future<void> removeFromFavorites(String userId, String templeId) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'favoriteTemples': FieldValue.arrayRemove([templeId]),
      });
    } catch (e) {
      print('Error removing from favorites: $e');
    }
  }

  // Get user's favorite temples
  Future<List<Temple>> getFavoriteTemples(String userId) async {
    try {
      final DocumentSnapshot userDoc =
          await _firestore.collection('users').doc(userId).get();
      final List<dynamic> favoriteIds =
          (userDoc.get('favoriteTemples') as List<dynamic>?) ?? [];

      if (favoriteIds.isEmpty) return [];

      final List<Temple> favorites = [];
      for (String templeId in favoriteIds.cast<String>()) {
        final temple = await getTemple(templeId);
        if (temple != null) favorites.add(temple);
      }

      return favorites;
    } catch (e) {
      print('Error fetching favorites: $e');
      return [];
    }
  }

  // Clear filters
  void clearFilters() {
    searchQuery.value = '';
    selectedTags.clear();
    filteredTemples.value = allTemples;
  }
}
