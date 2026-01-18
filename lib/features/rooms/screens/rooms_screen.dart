import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../common/models/room_model.dart';
import '../../../common/services/room_service.dart';
import 'room_detail_screen.dart';

class RoomsScreen extends StatefulWidget {
  const RoomsScreen({Key? key}) : super(key: key);

  @override
  State<RoomsScreen> createState() => _RoomsScreenState();
}

class _RoomsScreenState extends State<RoomsScreen> {
  late final RoomService roomService;
  late TextEditingController searchController;

  @override
  void initState() {
    super.initState();
    roomService = Get.find<RoomService>();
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
        title: const Text('Find Rooms'),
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
              onChanged: (value) => roomService.searchRooms(value),
              decoration: InputDecoration(
                hintText: 'Search by hotel or room type',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          searchController.clear();
                          roomService.searchRooms('');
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
            () => roomService.selectedRoomTypes.isNotEmpty ||
                    roomService.selectedAmenities.isNotEmpty ||
                    roomService.maxPrice.value < 10000 ||
                    roomService.minCapacity.value > 1
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Wrap(
                      spacing: 8,
                      children: [
                        ...roomService.selectedRoomTypes.map((type) => Chip(
                              label: Text(type),
                              onDeleted: () =>
                                  roomService.toggleRoomTypeFilter(type),
                            )),
                        ...roomService.selectedAmenities.map((amenity) => Chip(
                              label: Text(amenity),
                              onDeleted: () =>
                                  roomService.toggleAmenityFilter(amenity),
                            )),
                        if (roomService.maxPrice.value < 10000)
                          Chip(
                            label: Text(
                                '₹${roomService.maxPrice.value.toStringAsFixed(0)} max'),
                          ),
                        if (roomService.minCapacity.value > 1)
                          Chip(
                            label: Text(
                                '${roomService.minCapacity.value}+ guests'),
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
                if (roomService.selectedRoomTypes.isNotEmpty ||
                    roomService.selectedAmenities.isNotEmpty ||
                    roomService.maxPrice.value < 10000 ||
                    roomService.minCapacity.value > 1)
                  TextButton.icon(
                    onPressed: () => roomService.clearFilters(),
                    icon: const Icon(Icons.clear_all),
                    label: const Text('Clear'),
                  ),
              ],
            ),
          ),
          // Rooms list
          Expanded(
            child: Obx(
              () => roomService.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : roomService.filteredRooms.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.hotel,
                                size: 64,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No rooms available',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Try adjusting your filters',
                                style: TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 16),
                              if (roomService.selectedRoomTypes.isNotEmpty ||
                                  roomService.selectedAmenities.isNotEmpty ||
                                  roomService.maxPrice.value < 10000 ||
                                  roomService.minCapacity.value > 1)
                                TextButton(
                                  onPressed: () => roomService.clearFilters(),
                                  child: const Text('Clear Filters'),
                                ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: roomService.filteredRooms.length,
                          itemBuilder: (context, index) {
                            final room = roomService.filteredRooms[index];
                            return _buildRoomCard(context, room);
                          },
                        ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoomCard(BuildContext context, Room room) {
    return GestureDetector(
      onTap: () => Get.to(
        () => RoomDetailScreen(roomId: room.id),
        transition: Transition.rightToLeft,
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Room image
            Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  child: room.imageUrls.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: room.imageUrls[0],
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
                            child: const Icon(Icons.hotel),
                          ),
                        )
                      : Container(
                          height: 200,
                          color: Colors.grey[200],
                          child: const Icon(Icons.hotel),
                        ),
                ),
                // Available badge
                if (room.isAvailable)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Available',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            // Room details
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hotel name and rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              room.hotelName,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              room.roomType,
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
                                room.rating.toStringAsFixed(1),
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                            ],
                          ),
                          Text(
                            '${room.reviewCount} reviews',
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
                    room.description,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Amenities
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: room.amenities.take(3).map((amenity) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          amenity,
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(fontSize: 10),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  // Price and booking button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '₹${room.price.toStringAsFixed(0)}/night',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'For ${room.capacity} guests',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: Colors.grey),
                          ),
                        ],
                      ),
                      ElevatedButton.icon(
                        onPressed: () => Get.to(
                          () => RoomDetailScreen(roomId: room.id),
                          transition: Transition.rightToLeft,
                        ),
                        icon: const Icon(Icons.arrow_forward, size: 16),
                        label: const Text('View'),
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
                // Room type filter
                Text(
                  'Room Type',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: roomService.getRoomTypeOptions().map((type) {
                    return Obx(
                      () => FilterChip(
                        label: Text(type),
                        selected: roomService.selectedRoomTypes.contains(type),
                        onSelected: (_) =>
                            roomService.toggleRoomTypeFilter(type),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                // Amenities filter
                Text(
                  'Amenities',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: roomService.getAmenityOptions().map((amenity) {
                    return Obx(
                      () => FilterChip(
                        label: Text(amenity),
                        selected:
                            roomService.selectedAmenities.contains(amenity),
                        onSelected: (_) =>
                            roomService.toggleAmenityFilter(amenity),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                // Price filter
                Text(
                  'Max Price per Night',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Obx(
                  () => Column(
                    children: [
                      Slider(
                        value: roomService.maxPrice.value,
                        min: 500,
                        max: 10000,
                        divisions: 19,
                        label:
                            '₹${roomService.maxPrice.value.toStringAsFixed(0)}',
                        onChanged: (value) => roomService.updateMaxPrice(value),
                      ),
                      Text('₹${roomService.maxPrice.value.toStringAsFixed(0)}'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Capacity filter
                Text(
                  'Minimum Capacity',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Obx(
                  () => Column(
                    children: [
                      Slider(
                        value: roomService.minCapacity.value.toDouble(),
                        min: 1,
                        max: 6,
                        divisions: 5,
                        label: '${roomService.minCapacity.value} guests',
                        onChanged: (value) =>
                            roomService.updateMinCapacity(value.toInt()),
                      ),
                      Text('${roomService.minCapacity.value} guests'),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        roomService.clearFilters();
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
