import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../common/models/guide_model.dart';
import '../../../common/models/tour_model.dart';
import '../../../common/services/service_provider_service.dart';
import 'guide_detail_screen.dart';
import 'tour_detail_screen.dart';

class ServiceProvidersScreen extends StatefulWidget {
  const ServiceProvidersScreen({Key? key}) : super(key: key);

  @override
  State<ServiceProvidersScreen> createState() => _ServiceProvidersScreenState();
}

class _ServiceProvidersScreenState extends State<ServiceProvidersScreen>
    with SingleTickerProviderStateMixin {
  late final ServiceProviderService serviceProviderService;
  late TextEditingController searchController;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    serviceProviderService = Get.find<ServiceProviderService>();
    searchController = TextEditingController();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tours & Guides'),
        elevation: 0,
        centerTitle: false,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.person), text: 'Guides'),
            Tab(icon: Icon(Icons.map), text: 'Tours'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildGuidesTab(),
          _buildToursTab(),
        ],
      ),
    );
  }

  Widget _buildGuidesTab() {
    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: searchController,
            onChanged: (value) => serviceProviderService.searchGuides(value),
            decoration: InputDecoration(
              hintText: 'Search by guide name or specialty',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        searchController.clear();
                        serviceProviderService.searchGuides('');
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ),
        // Active filters
        Obx(
          () => serviceProviderService.selectedLanguages.isNotEmpty ||
                  serviceProviderService.selectedCategories.isNotEmpty ||
                  serviceProviderService.maxPrice.value < 5000 ||
                  serviceProviderService.onlyAvailable.value
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 8,
                    children: [
                      ...serviceProviderService.selectedLanguages
                          .map((lang) => Chip(
                                label: Text(lang),
                                onDeleted: () => serviceProviderService
                                    .toggleLanguageFilter(lang),
                              )),
                      ...serviceProviderService.selectedCategories
                          .map((cat) => Chip(
                                label: Text(cat),
                                onDeleted: () => serviceProviderService
                                    .toggleCategoryFilter(cat),
                              )),
                      if (serviceProviderService.maxPrice.value < 5000)
                        Chip(
                          label: Text(
                              '₹${serviceProviderService.maxPrice.value.toStringAsFixed(0)}/hr max'),
                        ),
                      if (serviceProviderService.onlyAvailable.value)
                        const Chip(label: Text('Available Now')),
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
                  onPressed: () => _showGuideFilterDialog(),
                  icon: const Icon(Icons.tune),
                  label: const Text('Filters'),
                ),
              ),
              const SizedBox(width: 8),
              if (serviceProviderService.selectedLanguages.isNotEmpty ||
                  serviceProviderService.selectedCategories.isNotEmpty ||
                  serviceProviderService.maxPrice.value < 5000 ||
                  serviceProviderService.onlyAvailable.value)
                TextButton.icon(
                  onPressed: () => serviceProviderService.clearGuideFilters(),
                  icon: const Icon(Icons.clear_all),
                  label: const Text('Clear'),
                ),
            ],
          ),
        ),
        // Guides list
        Expanded(
          child: Obx(
            () => serviceProviderService.isLoadingGuides.value
                ? const Center(child: CircularProgressIndicator())
                : serviceProviderService.filteredGuides.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.person_search,
                                size: 64, color: Colors.grey[400]),
                            const SizedBox(height: 16),
                            Text(
                              'No guides available',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Try adjusting your filters',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: serviceProviderService.filteredGuides.length,
                        itemBuilder: (context, index) {
                          final guide =
                              serviceProviderService.filteredGuides[index];
                          return _buildGuideCard(context, guide);
                        },
                      ),
          ),
        ),
      ],
    );
  }

  Widget _buildToursTab() {
    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: searchController,
            onChanged: (value) => serviceProviderService.searchTours(value),
            decoration: InputDecoration(
              hintText: 'Search by tour title or highlights',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        searchController.clear();
                        serviceProviderService.searchTours('');
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ),
        // Active filters
        Obx(
          () => serviceProviderService.selectedLanguages.isNotEmpty ||
                  serviceProviderService.selectedCategories.isNotEmpty ||
                  serviceProviderService.maxPrice.value < 5000
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 8,
                    children: [
                      ...serviceProviderService.selectedLanguages
                          .map((lang) => Chip(
                                label: Text(lang),
                                onDeleted: () => serviceProviderService
                                    .toggleLanguageFilter(lang),
                              )),
                      ...serviceProviderService.selectedCategories
                          .map((cat) => Chip(
                                label: Text(cat),
                                onDeleted: () => serviceProviderService
                                    .toggleCategoryFilter(cat),
                              )),
                      if (serviceProviderService.maxPrice.value < 5000)
                        Chip(
                          label: Text(
                              '₹${serviceProviderService.maxPrice.value.toStringAsFixed(0)}/person max'),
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
                  onPressed: () => _showTourFilterDialog(),
                  icon: const Icon(Icons.tune),
                  label: const Text('Filters'),
                ),
              ),
              const SizedBox(width: 8),
              if (serviceProviderService.selectedLanguages.isNotEmpty ||
                  serviceProviderService.selectedCategories.isNotEmpty ||
                  serviceProviderService.maxPrice.value < 5000)
                TextButton.icon(
                  onPressed: () => serviceProviderService.clearTourFilters(),
                  icon: const Icon(Icons.clear_all),
                  label: const Text('Clear'),
                ),
            ],
          ),
        ),
        // Tours list
        Expanded(
          child: Obx(
            () => serviceProviderService.isLoadingTours.value
                ? const Center(child: CircularProgressIndicator())
                : serviceProviderService.filteredTours.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.tour, size: 64, color: Colors.grey[400]),
                            const SizedBox(height: 16),
                            Text(
                              'No tours available',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Try adjusting your filters',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: serviceProviderService.filteredTours.length,
                        itemBuilder: (context, index) {
                          final tour =
                              serviceProviderService.filteredTours[index];
                          return _buildTourCard(context, tour);
                        },
                      ),
          ),
        ),
      ],
    );
  }

  Widget _buildGuideCard(BuildContext context, Guide guide) {
    return GestureDetector(
      onTap: () => Get.to(
        () => GuideDetailScreen(guideId: guide.id),
        transition: Transition.rightToLeft,
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Profile image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: guide.profileImageUrl,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[200],
                    child: const Icon(Icons.person),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[200],
                    child: const Icon(Icons.person),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Guide details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      guide.name,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      guide.specialization,
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall
                          ?.copyWith(color: Colors.grey),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.star,
                                size: 14, color: Colors.orange),
                            const SizedBox(width: 2),
                            Text(
                              guide.rating.toStringAsFixed(1),
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '(${guide.reviewCount})',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: Colors.grey),
                            ),
                          ],
                        ),
                        Text(
                          '₹${guide.pricePerHour.toStringAsFixed(0)}/hr',
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTourCard(BuildContext context, Tour tour) {
    return GestureDetector(
      onTap: () => Get.to(
        () => TourDetailScreen(tourId: tour.id),
        transition: Transition.rightToLeft,
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tour image
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  child: CachedNetworkImage(
                    imageUrl: tour.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      height: 180,
                      color: Colors.grey[200],
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 180,
                      color: Colors.grey[200],
                      child: const Icon(Icons.tour),
                    ),
                  ),
                ),
                // Difficulty badge
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(tour.difficultyLevel),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      tour.difficultyLevel,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Duration badge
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
                          '${tour.durationHours}h',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Tour details
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tour.title,
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'by ${tour.guideName}',
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall
                        ?.copyWith(color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star,
                              size: 14, color: Colors.orange),
                          const SizedBox(width: 2),
                          Text(
                            tour.rating.toStringAsFixed(1),
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                      Text(
                        '₹${tour.pricePerPerson.toStringAsFixed(0)}/person',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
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

  void _showGuideFilterDialog() {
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
                Text('Filters', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                // Language filter
                Text('Languages',
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children:
                      serviceProviderService.getLanguageOptions().map((lang) {
                    return Obx(
                      () => FilterChip(
                        label: Text(lang),
                        selected: serviceProviderService.selectedLanguages
                            .contains(lang),
                        onSelected: (_) =>
                            serviceProviderService.toggleLanguageFilter(lang),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                // Category filter
                Text('Specialty',
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: serviceProviderService
                      .getGuideCategoryOptions()
                      .map((cat) {
                    return Obx(
                      () => FilterChip(
                        label: Text(cat),
                        selected: serviceProviderService.selectedCategories
                            .contains(cat),
                        onSelected: (_) =>
                            serviceProviderService.toggleCategoryFilter(cat),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                // Price filter
                Text('Max Price per Hour',
                    style: Theme.of(context).textTheme.titleSmall),
                Obx(
                  () => Column(
                    children: [
                      Slider(
                        value: serviceProviderService.maxPrice.value,
                        min: 500,
                        max: 5000,
                        divisions: 9,
                        label:
                            '₹${serviceProviderService.maxPrice.value.toStringAsFixed(0)}',
                        onChanged: (value) =>
                            serviceProviderService.updateMaxPrice(value),
                      ),
                      Text(
                          '₹${serviceProviderService.maxPrice.value.toStringAsFixed(0)}'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Available filter
                Obx(
                  () => CheckboxListTile(
                    title: const Text('Available Now'),
                    value: serviceProviderService.onlyAvailable.value,
                    onChanged: (value) => serviceProviderService
                        .toggleAvailableOnly(value ?? false),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        serviceProviderService.clearGuideFilters();
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.clear),
                      label: const Text('Clear'),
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

  void _showTourFilterDialog() {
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
                Text('Filters', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                // Language filter
                Text('Languages',
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children:
                      serviceProviderService.getLanguageOptions().map((lang) {
                    return Obx(
                      () => FilterChip(
                        label: Text(lang),
                        selected: serviceProviderService.selectedLanguages
                            .contains(lang),
                        onSelected: (_) =>
                            serviceProviderService.toggleLanguageFilter(lang),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                // Tour category filter
                Text('Tour Type',
                    style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: serviceProviderService
                      .getTourCategoryOptions()
                      .map((cat) {
                    return Obx(
                      () => FilterChip(
                        label: Text(cat),
                        selected: serviceProviderService.selectedCategories
                            .contains(cat),
                        onSelected: (_) =>
                            serviceProviderService.toggleCategoryFilter(cat),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                // Price filter
                Text('Max Price per Person',
                    style: Theme.of(context).textTheme.titleSmall),
                Obx(
                  () => Column(
                    children: [
                      Slider(
                        value: serviceProviderService.maxPrice.value,
                        min: 500,
                        max: 5000,
                        divisions: 9,
                        label:
                            '₹${serviceProviderService.maxPrice.value.toStringAsFixed(0)}',
                        onChanged: (value) =>
                            serviceProviderService.updateMaxPrice(value),
                      ),
                      Text(
                          '₹${serviceProviderService.maxPrice.value.toStringAsFixed(0)}'),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        serviceProviderService.clearTourFilters();
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.clear),
                      label: const Text('Clear'),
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

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return Colors.green;
      case 'Moderate':
        return Colors.orange;
      case 'Hard':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
