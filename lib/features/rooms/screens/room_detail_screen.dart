import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../common/models/room_model.dart';
import '../../../common/services/room_service.dart';
import '../../../common/services/auth_service.dart';

class RoomDetailScreen extends StatefulWidget {
  final String roomId;

  const RoomDetailScreen({
    Key? key,
    required this.roomId,
  }) : super(key: key);

  @override
  State<RoomDetailScreen> createState() => _RoomDetailScreenState();
}

class _RoomDetailScreenState extends State<RoomDetailScreen> {
  late final RoomService roomService;
  late final AuthService authService;
  Room? room;
  bool isLoading = true;
  DateTime _selectedCheckIn = DateTime.now().add(const Duration(days: 1));
  DateTime _selectedCheckOut = DateTime.now().add(const Duration(days: 2));
  int _numberOfGuests = 1;
  bool _showCheckInCalendar = false;
  bool _showCheckOutCalendar = false;

  @override
  void initState() {
    super.initState();
    roomService = Get.find<RoomService>();
    authService = Get.find<AuthService>();
    _loadRoom();
  }

  Future<void> _loadRoom() async {
    final loadedRoom = await roomService.getRoom(widget.roomId);
    setState(() {
      room = loadedRoom;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Room Details')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (room == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Room Details')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text('Room not found'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Room Details'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Room images carousel
            SizedBox(
              height: 300,
              child: PageView.builder(
                itemCount: room!.imageUrls.length,
                itemBuilder: (context, index) => CachedNetworkImage(
                  imageUrl: room!.imageUrls[index],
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
                ),
              ),
            ),
            // Room info header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              room!.hotelName,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              room!.roomType,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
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
                                  size: 20, color: Colors.orange),
                              const SizedBox(width: 4),
                              Text(
                                room!.rating.toStringAsFixed(1),
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ],
                          ),
                          Text(
                            '${room!.reviewCount} reviews',
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    room!.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  // Price section
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '₹${room!.price.toStringAsFixed(0)}',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const Text('per night'),
                          ],
                        ),
                        Text(
                          'For ${room!.capacity} guests',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            // Amenities
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Amenities',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: room!.amenities.map((amenity) {
                      return Chip(
                        avatar: const Icon(Icons.check_circle, size: 18),
                        label: Text(amenity),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const Divider(),
            // Timings
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Check-in & Check-out',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Icon(Icons.login, size: 24),
                          const SizedBox(height: 8),
                          const Text('Check-in'),
                          Text(room!.checkInTime,
                              style: Theme.of(context).textTheme.titleMedium),
                        ],
                      ),
                      Column(
                        children: [
                          const Icon(Icons.logout, size: 24),
                          const SizedBox(height: 8),
                          const Text('Check-out'),
                          Text(room!.checkOutTime,
                              style: Theme.of(context).textTheme.titleMedium),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(),
            // Booking calendar
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Dates & Guests',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  // Check-in date
                  _buildDateSelector(
                    context,
                    'Check-in',
                    _selectedCheckIn,
                    () => setState(() => _showCheckInCalendar = true),
                  ),
                  const SizedBox(height: 12),
                  // Check-out date
                  _buildDateSelector(
                    context,
                    'Check-out',
                    _selectedCheckOut,
                    () => setState(() => _showCheckOutCalendar = true),
                  ),
                  const SizedBox(height: 12),
                  // Number of guests
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Number of Guests',
                          style: Theme.of(context).textTheme.titleMedium),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: _numberOfGuests > 1
                                  ? () => setState(() => _numberOfGuests--)
                                  : null,
                            ),
                            Text(_numberOfGuests.toString(),
                                style: Theme.of(context).textTheme.titleMedium),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: _numberOfGuests < room!.capacity
                                  ? () => setState(() => _numberOfGuests++)
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Total price
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total (${_selectedCheckOut.difference(_selectedCheckIn).inDays} nights)',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '₹${(room!.price * _selectedCheckOut.difference(_selectedCheckIn).inDays).toStringAsFixed(0)}',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),
            // Contact info
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Contact Information',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  _buildContactTile(
                    context,
                    Icons.phone,
                    'Phone',
                    room!.phone,
                    () => _launchPhone(room!.phone),
                  ),
                  const SizedBox(height: 8),
                  _buildContactTile(
                    context,
                    Icons.location_on,
                    'Address',
                    room!.address,
                    () => _launchMaps(room!.latitude, room!.longitude),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      // Check-in calendar overlay
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (_showCheckInCalendar)
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  Text('Select Check-in Date',
                      style: Theme.of(context).textTheme.titleMedium),
                  TableCalendar(
                    firstDay: DateTime.now(),
                    lastDay: DateTime(2026, 12, 31),
                    focusedDay: _selectedCheckIn,
                    selectedDayPredicate: (day) =>
                        isSameDay(day, _selectedCheckIn),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedCheckIn = selectedDay;
                        _showCheckInCalendar = false;
                        if (_selectedCheckOut.isBefore(_selectedCheckIn)) {
                          _selectedCheckOut =
                              _selectedCheckIn.add(const Duration(days: 1));
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
          if (_showCheckOutCalendar)
            Container(
              color: Colors.white,
              child: Column(
                children: [
                  Text('Select Check-out Date',
                      style: Theme.of(context).textTheme.titleMedium),
                  TableCalendar(
                    firstDay: _selectedCheckIn.add(const Duration(days: 1)),
                    lastDay: DateTime(2026, 12, 31),
                    focusedDay: _selectedCheckOut,
                    selectedDayPredicate: (day) =>
                        isSameDay(day, _selectedCheckOut),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedCheckOut = selectedDay;
                        _showCheckOutCalendar = false;
                      });
                    },
                  ),
                ],
              ),
            ),
          if (!_showCheckInCalendar && !_showCheckOutCalendar)
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton.icon(
                  onPressed: _numberOfGuests > room!.capacity
                      ? null
                      : () => _proceedToBooking(),
                  icon: const Icon(Icons.calendar_today),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text('Book Now'),
                  ),
                ),
              ),
            ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildDateSelector(
    BuildContext context,
    String label,
    DateTime date,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(height: 4),
                Text(
                  '${date.day} ${_getMonthName(date.month)} ${date.year}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const Icon(Icons.calendar_today),
          ],
        ),
      ),
    );
  }

  Widget _buildContactTile(
    BuildContext context,
    IconData icon,
    String label,
    String value,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall
                          ?.copyWith(color: Colors.grey)),
                  Text(value, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward, size: 16),
          ],
        ),
      ),
    );
  }

  Future<void> _launchPhone(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _launchMaps(double lat, double lng) async {
    final uri =
        Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month - 1];
  }

  void _proceedToBooking() {
    if (authService.firebaseAuth.currentUser != null &&
        authService.currentUser.value != null) {
      _showBookingConfirmation();
    } else {
      Get.snackbar(
        'Login Required',
        'Please log in to book a room',
        mainButton: TextButton(
          onPressed: () => Get.offNamed('/login'),
          child: const Text('Login'),
        ),
      );
    }
  }

  void _showBookingConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Booking'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBookingSummaryRow('Hotel', room!.hotelName),
              _buildBookingSummaryRow('Room Type', room!.roomType),
              _buildBookingSummaryRow(
                'Check-in',
                '${_selectedCheckIn.day} ${_getMonthName(_selectedCheckIn.month)}',
              ),
              _buildBookingSummaryRow(
                'Check-out',
                '${_selectedCheckOut.day} ${_getMonthName(_selectedCheckOut.month)}',
              ),
              _buildBookingSummaryRow(
                'Nights',
                _selectedCheckOut
                    .difference(_selectedCheckIn)
                    .inDays
                    .toString(),
              ),
              _buildBookingSummaryRow('Guests', _numberOfGuests.toString()),
              const Divider(),
              _buildBookingSummaryRow(
                'Total Price',
                '₹${(room!.price * _selectedCheckOut.difference(_selectedCheckIn).inDays).toStringAsFixed(0)}',
                isTotal: true,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await _submitBooking();
            },
            child: const Text('Confirm Booking'),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingSummaryRow(
    String label,
    String value, {
    bool isTotal = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: isTotal ? 16 : 14,
              color: isTotal ? Colors.green : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submitBooking() async {
    if (room == null || authService.currentUser.value == null) {
      Get.snackbar('Error', 'Missing booking information');
      return;
    }

    final user = authService.currentUser.value!;
    final bookingId = await roomService.createBooking(
      roomId: room!.id,
      userId: user.id,
      userName: user.name ?? 'Guest',
      userEmail: user.email,
      checkInDate: _selectedCheckIn,
      checkOutDate: _selectedCheckOut,
      numberOfGuests: _numberOfGuests,
    );

    if (bookingId != null) {
      Get.snackbar(
        'Success',
        'Booking confirmed! Check your profile for details.',
      );
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pop(context);
      });
    }
  }
}
