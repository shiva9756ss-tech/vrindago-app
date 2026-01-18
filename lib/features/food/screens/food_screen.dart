import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../common/models/restaurant_model.dart';
import '../../../common/services/food_service.dart';
import 'restaurant_detail_screen.dart';

class FoodScreen extends StatefulWidget {
  const FoodScreen({Key? key}) : super(key: key);

  @override
  State<FoodScreen> createState() => _FoodScreenState();
}

class _FoodScreenState extends State<FoodScreen> {
  late final FoodService foodService;
  late TextEditingController searchController;

  @override
  void initState() {
    super.initState();
    foodService = Get.find<FoodService>();
    searchController = TextEditingController();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Food'),
        elevation: 0,
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              onChanged: (value) => foodService.searchRestaurants(value),
              decoration: InputDecoration(
                hintText: 'Search by restaurant or specialty',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchController.clear();
                          foodService.searchRestaurants('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
          // Active filters
          Obx(
            () => foodService.selectedCuisines.isNotEmpty ||
                    foodService.selectedPriceRanges.isNotEmpty ||
                    foodService.onlyOpenRestaurants.value
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Wrap(
                      spacing: 8,
                      children: [
                        ...foodService.selectedCuisines.map((cuisine) => Chip(
                              label: Text(cuisine),
                              onDeleted: () =>
                                  foodService.toggleCuisineFilter(cuisine),
                            )),
                        ...foodService.selectedPriceRanges.map((price) => Chip(
                              label: Text(
                                  'Price: ${foodService.getPriceLabel(price)}'),
                              onDeleted: () =>
                                  foodService.togglePriceRangeFilter(price),
                            )),
                        if (foodService.onlyOpenRestaurants.value)
                          Chip(
                            label: const Text('Open Now'),
                            onDeleted: () =>
                                foodService.toggleOpenOnlyFilter(false),
                          ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          // Filter button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showFilterDialog(),
                    icon: const Icon(Icons.tune),
                    label: const Text('Filters'),
                  ),
                ),
                const SizedBox(width: 8),
                if (foodService.selectedCuisines.isNotEmpty ||
                    foodService.selectedPriceRanges.isNotEmpty ||
                    foodService.onlyOpenRestaurants.value)
                  TextButton.icon(
                    onPressed: () => foodService.clearRestaurantFilters(),
                    icon: const Icon(Icons.clear_all),
                    label: const Text('Clear'),
                  ),
              ],
            ),
          ),
          // Restaurant list
          Expanded(
            child: Obx(
              () => foodService.isLoadingRestaurants.value
                  ? const Center(child: CircularProgressIndicator())
                  : foodService.filteredRestaurants.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.restaurant,
                                size: 64,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No restaurants available',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Try adjusting your filters',
                                style: TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 16),
                              if (foodService.selectedCuisines.isNotEmpty ||
                                  foodService.selectedPriceRanges.isNotEmpty ||
                                  foodService.onlyOpenRestaurants.value)
                                TextButton(
                                  onPressed: () =>
                                      foodService.clearRestaurantFilters(),
                                  child: const Text('Clear Filters'),
                                ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: foodService.filteredRestaurants.length,
                          itemBuilder: (context, index) {
                            final restaurant =
                                foodService.filteredRestaurants[index];
                            return _buildRestaurantCard(context, restaurant);
                          },
                        ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantCard(BuildContext context, Restaurant restaurant) {
    return GestureDetector(
      onTap: () => Get.to(
        () => RestaurantDetailScreen(restaurantId: restaurant.id),
        transition: Transition.rightToLeft,
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Restaurant image with status
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  child: CachedNetworkImage(
                    imageUrl: restaurant.imageUrl,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey[200],
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey[200],
                      child: const Icon(Icons.restaurant),
                    ),
                  ),
                ),
                // Status badge
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: restaurant.isOpen ? Colors.green : Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      restaurant.isOpen ? 'Open Now' : 'Closed',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Delivery time badge
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.schedule,
                            size: 14, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(
                          '${restaurant.avgDeliveryTime} min',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Restaurant details
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              restaurant.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              restaurant.hoursOpen,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  size: 16, color: Colors.orange),
                              const SizedBox(width: 4),
                              Text(
                                restaurant.rating.toStringAsFixed(1),
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                            ],
                          ),
                          Text(
                            '${restaurant.reviewCount} reviews',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Description
                  Text(
                    restaurant.description,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Cuisine types
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: restaurant.cuisineTypes.take(3).map((cuisine) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          cuisine,
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(fontSize: 10),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  // Price range and action
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Price Range',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: Colors.grey),
                          ),
                          Text(
                            foodService.getPriceLabel(restaurant.priceRange),
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      ElevatedButton.icon(
                        onPressed: () => Get.to(
                          () => RestaurantDetailScreen(
                              restaurantId: restaurant.id),
                          transition: Transition.rightToLeft,
                        ),
                        icon: const Icon(Icons.arrow_forward, size: 16),
                        label: const Text('Menu'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Filters',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                // Cuisine filter
                Text(
                  'Cuisine Type',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: foodService.getCuisineOptions().map((cuisine) {
                    return Obx(
                      () => FilterChip(
                        label: Text(cuisine),
                        selected:
                            foodService.selectedCuisines.contains(cuisine),
                        onSelected: (_) =>
                            foodService.toggleCuisineFilter(cuisine),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                // Price range filter
                Text(
                  'Price Range',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: foodService.getPriceRangeOptions().map((price) {
                    return Obx(
                      () => FilterChip(
                        label: Text(
                            '${price} - ${foodService.getPriceLabel(price)}'),
                        selected:
                            foodService.selectedPriceRanges.contains(price),
                        onSelected: (_) =>
                            foodService.togglePriceRangeFilter(price),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                // Open now filter
                Obx(
                  () => CheckboxListTile(
                    title: const Text('Open Now Only'),
                    value: foodService.onlyOpenRestaurants.value,
                    onChanged: (value) =>
                        foodService.toggleOpenOnlyFilter(value ?? false),
                  ),
                ),
                const SizedBox(height: 20),
                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        foodService.clearRestaurantFilters();
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.clear),
                      label: const Text('Clear All'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.check),
                      label: const Text('Apply'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
