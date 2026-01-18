import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../models/restaurant_model.dart';
import '../models/menu_item_model.dart';

class FoodService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Reactive variables for restaurants
  final RxList<Restaurant> allRestaurants = RxList<Restaurant>([]);
  final RxList<Restaurant> filteredRestaurants = RxList<Restaurant>([]);
  final RxBool isLoadingRestaurants = RxBool(false);
  final RxString searchQuery = RxString('');
  final RxList<String> selectedCuisines = RxList<String>([]);
  final RxList<String> selectedPriceRanges = RxList<String>([]);
  final RxBool onlyOpenRestaurants = RxBool(false);

  // Reactive variables for menu items
  final RxList<MenuItem> restaurantMenu = RxList<MenuItem>([]);
  final RxList<MenuItem> filteredMenu = RxList<MenuItem>([]);
  final RxBool isLoadingMenu = RxBool(false);
  final RxList<String> selectedCategories = RxList<String>([]);
  final RxBool onlyVegetarian = RxBool(false);
  final RxBool onlyVegan = RxBool(false);

  @override
  void onInit() {
    super.onInit();
    fetchAllRestaurants();
  }

  // ==================== RESTAURANT METHODS ====================

  // Fetch all restaurants
  Future<void> fetchAllRestaurants() async {
    try {
      isLoadingRestaurants.value = true;
      final QuerySnapshot snapshot = await _firestore
          .collection('restaurants')
          .orderBy('rating', descending: true)
          .get();

      allRestaurants.value = snapshot.docs
          .map((doc) => Restaurant.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      _applyRestaurantFilters();
    } catch (e) {
      print('Error fetching restaurants: $e');
      Get.snackbar('Error', 'Failed to load restaurants');
    } finally {
      isLoadingRestaurants.value = false;
    }
  }

  // Search restaurants
  void searchRestaurants(String query) {
    searchQuery.value = query;
    _applyRestaurantFilters();
  }

  // Toggle cuisine filter
  void toggleCuisineFilter(String cuisine) {
    if (selectedCuisines.contains(cuisine)) {
      selectedCuisines.remove(cuisine);
    } else {
      selectedCuisines.add(cuisine);
    }
    _applyRestaurantFilters();
  }

  // Toggle price range filter
  void togglePriceRangeFilter(String priceRange) {
    if (selectedPriceRanges.contains(priceRange)) {
      selectedPriceRanges.remove(priceRange);
    } else {
      selectedPriceRanges.add(priceRange);
    }
    _applyRestaurantFilters();
  }

  // Toggle open only filter
  void toggleOpenOnlyFilter(bool value) {
    onlyOpenRestaurants.value = value;
    _applyRestaurantFilters();
  }

  // Apply restaurant filters
  void _applyRestaurantFilters() {
    List<Restaurant> filtered = allRestaurants.toList();

    // Search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((restaurant) =>
              restaurant.name
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase()) ||
              restaurant.description
                  .toLowerCase()
                  .contains(searchQuery.toLowerCase()) ||
              restaurant.specialties.any((specialty) =>
                  specialty.toLowerCase().contains(searchQuery.toLowerCase())))
          .toList();
    }

    // Cuisine filter
    if (selectedCuisines.isNotEmpty) {
      filtered = filtered
          .where((restaurant) => selectedCuisines
              .any((cuisine) => restaurant.cuisineTypes.contains(cuisine)))
          .toList();
    }

    // Price range filter
    if (selectedPriceRanges.isNotEmpty) {
      filtered = filtered
          .where((restaurant) =>
              selectedPriceRanges.contains(restaurant.priceRange))
          .toList();
    }

    // Open only filter
    if (onlyOpenRestaurants.value) {
      filtered = filtered.where((restaurant) => restaurant.isOpen).toList();
    }

    filteredRestaurants.value = filtered;
  }

  // Get single restaurant
  Future<Restaurant?> getRestaurant(String restaurantId) async {
    try {
      final DocumentSnapshot doc =
          await _firestore.collection('restaurants').doc(restaurantId).get();

      if (doc.exists) {
        return Restaurant.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error fetching restaurant: $e');
      return null;
    }
  }

  // Clear restaurant filters
  void clearRestaurantFilters() {
    searchQuery.value = '';
    selectedCuisines.clear();
    selectedPriceRanges.clear();
    onlyOpenRestaurants.value = false;
    _applyRestaurantFilters();
  }

  // ==================== MENU METHODS ====================

  // Fetch restaurant menu
  Future<void> fetchRestaurantMenu(String restaurantId) async {
    try {
      isLoadingMenu.value = true;
      final QuerySnapshot snapshot = await _firestore
          .collection('restaurants')
          .doc(restaurantId)
          .collection('menu_items')
          .where('isAvailable', isEqualTo: true)
          .orderBy('isPopular', descending: true)
          .get();

      restaurantMenu.value = snapshot.docs
          .map((doc) => MenuItem.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      _applyMenuFilters();
    } catch (e) {
      print('Error fetching menu: $e');
      Get.snackbar('Error', 'Failed to load menu items');
    } finally {
      isLoadingMenu.value = false;
    }
  }

  // Get menu items by category
  Future<Map<String, List<MenuItem>>> getMenuByCategory(
      String restaurantId) async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection('restaurants')
          .doc(restaurantId)
          .collection('menu_items')
          .where('isAvailable', isEqualTo: true)
          .get();

      final items = snapshot.docs
          .map((doc) => MenuItem.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      Map<String, List<MenuItem>> categorized = {};
      for (var item in items) {
        if (!categorized.containsKey(item.category)) {
          categorized[item.category] = [];
        }
        categorized[item.category]!.add(item);
      }

      return categorized;
    } catch (e) {
      print('Error fetching menu by category: $e');
      return {};
    }
  }

  // Toggle category filter
  void toggleCategoryFilter(String category) {
    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
    _applyMenuFilters();
  }

  // Toggle vegetarian filter
  void toggleVegetarianFilter(bool value) {
    onlyVegetarian.value = value;
    _applyMenuFilters();
  }

  // Toggle vegan filter
  void toggleVeganFilter(bool value) {
    onlyVegan.value = value;
    _applyMenuFilters();
  }

  // Apply menu filters
  void _applyMenuFilters() {
    List<MenuItem> filtered = restaurantMenu.toList();

    // Category filter
    if (selectedCategories.isNotEmpty) {
      filtered = filtered
          .where((item) => selectedCategories.contains(item.category))
          .toList();
    }

    // Vegetarian filter
    if (onlyVegetarian.value) {
      filtered = filtered.where((item) => item.isVegetarian).toList();
    }

    // Vegan filter
    if (onlyVegan.value) {
      filtered = filtered.where((item) => item.isVegan).toList();
    }

    filteredMenu.value = filtered;
  }

  // Get single menu item
  Future<MenuItem?> getMenuItem(String restaurantId, String menuItemId) async {
    try {
      final DocumentSnapshot doc = await _firestore
          .collection('restaurants')
          .doc(restaurantId)
          .collection('menu_items')
          .doc(menuItemId)
          .get();

      if (doc.exists) {
        return MenuItem.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error fetching menu item: $e');
      return null;
    }
  }

  // Clear menu filters
  void clearMenuFilters() {
    selectedCategories.clear();
    onlyVegetarian.value = false;
    onlyVegan.value = false;
    _applyMenuFilters();
  }

  // ==================== UTILITY METHODS ====================

  // Get cuisine options
  List<String> getCuisineOptions() {
    return ['Satvik', 'Vegetarian', 'Vegan', 'Fusion', 'North Indian'];
  }

  // Get price range options
  List<String> getPriceRangeOptions() {
    return ['\$', '\$\$', '\$\$\$'];
  }

  // Get category options
  List<String> getCategoryOptions() {
    return ['Starters', 'Mains', 'Breads', 'Desserts', 'Drinks', 'Snacks'];
  }

  // Get spicy level options
  List<String> getSpicyLevelOptions() {
    return ['Mild', 'Medium', 'Hot', 'Very Hot'];
  }

  // Get price label for range
  String getPriceLabel(String priceRange) {
    switch (priceRange) {
      case '\$':
        return '₹100 - ₹300';
      case '\$\$':
        return '₹300 - ₹600';
      case '\$\$\$':
        return '₹600+';
      default:
        return '₹0 - ₹999';
    }
  }

  // Get popular items (highest rated)
  Future<List<MenuItem>> getPopularItems(String restaurantId) async {
    try {
      final QuerySnapshot snapshot = await _firestore
          .collection('restaurants')
          .doc(restaurantId)
          .collection('menu_items')
          .where('isPopular', isEqualTo: true)
          .orderBy('rating', descending: true)
          .limit(5)
          .get();

      return snapshot.docs
          .map((doc) => MenuItem.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error fetching popular items: $e');
      return [];
    }
  }
}
