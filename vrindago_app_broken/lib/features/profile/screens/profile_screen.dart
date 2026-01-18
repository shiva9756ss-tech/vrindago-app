import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/services/auth_service.dart';
import '../../../theme/app_theme.dart';
import '../../auth/screens/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final authService = Get.find<AuthService>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _bioController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _nameController = TextEditingController(
      text: authService.currentUser.value?.name ?? '',
    );
    _phoneController = TextEditingController(
      text: authService.currentUser.value?.phone ?? '',
    );
    _bioController = TextEditingController(
      text: authService.currentUser.value?.bio ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _handleSaveProfile() async {
    final user = authService.currentUser.value;
    if (user != null) {
      bool success = await authService.updateUserProfile(
        uid: user.id,
        name: _nameController.text,
        phone: _phoneController.text,
        bio: _bioController.text,
      );

      if (success) {
        setState(() => _isEditing = false);
        Get.snackbar('Success', 'Profile updated successfully');
      } else {
        Get.snackbar('Error', authService.errorMessage.value);
      }
    }
  }

  void _handleLogout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              authService.signOut();
              Get.offAll(() => const LoginScreen());
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => authService.currentUser.value == null
          ? _buildNotLoggedInView(context)
          : _buildProfileView(context),
    );
  }

  Widget _buildNotLoggedInView(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.account_circle,
            size: 80,
            color: AppTheme.primaryColor.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'Not Logged In',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: 200,
            height: 48,
            child: ElevatedButton(
              onPressed: () => Get.to(() => const LoginScreen()),
              child: const Text('Login'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileView(BuildContext context) {
    final user = authService.currentUser.value;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Header
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // Avatar
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppTheme.primaryColor.withOpacity(0.2),
                      ),
                      child: user?.profileImageUrl != null
                          ? ClipOval(
                        child: Image.network(
                          user!.profileImageUrl!,
                          fit: BoxFit.cover,
                        ),
                      )
                          : Center(
                        child: Text(
                          user?.name?.isNotEmpty ?? false
                              ? user!.name![0].toUpperCase()
                              : '👤',
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Name
                    if (!_isEditing)
                      Column(
                        children: [
                          Text(
                            user?.name ?? 'User',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user?.email ?? '',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Edit/View Mode
            if (_isEditing) ...[
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Icon(Icons.phone),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _bioController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Bio',
                  prefixIcon: Icon(Icons.info),
                  hintText: 'Tell us about yourself',
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _handleSaveProfile,
                      child: const Text('Save'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() => _isEditing = false);
                        _initializeControllers();
                      },
                      child: const Text('Cancel'),
                    ),
                  ),
                ],
              ),
            ] else ...[
              // Profile Info Cards
              _buildInfoCard(
                icon: Icons.email,
                label: 'Email',
                value: user?.email ?? 'Not set',
              ),
              const SizedBox(height: 12),
              _buildInfoCard(
                icon: Icons.phone,
                label: 'Phone',
                value: user?.phone ?? 'Not set',
              ),
              const SizedBox(height: 12),
              _buildInfoCard(
                icon: Icons.info,
                label: 'Bio',
                value: user?.bio ?? 'Not set',
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () => setState(() => _isEditing = true),
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit Profile'),
                ),
              ),
            ],

            const SizedBox(height: 20),

            // Menu Items
            _buildMenuTile(
              icon: Icons.bookmark,
              title: 'Saved Places',
              onTap: () {
                // TODO: Show saved places
              },
            ),
            _buildMenuTile(
              icon: Icons.history,
              title: 'Booking History',
              onTap: () {
                // TODO: Show booking history
              },
            ),
            _buildMenuTile(
              icon: Icons.star,
              title: 'My Reviews',
              onTap: () {
                // TODO: Show my reviews
              },
            ),
            _buildMenuTile(
              icon: Icons.settings,
              title: 'Settings',
              onTap: () {
                // TODO: Open settings
              },
            ),
            _buildMenuTile(
              icon: Icons.help,
              title: 'Help & Support',
              onTap: () {
                // TODO: Open help
              },
            ),
            const SizedBox(height: 12),
            _buildMenuTile(
              icon: Icons.logout,
              title: 'Logout',
              isDestructive: true,
              onTap: _handleLogout,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.primaryColor),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 4),
                Text(value, style: Theme.of(context).textTheme.titleSmall),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: isDestructive ? Colors.red : AppTheme.primaryColor),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive ? Colors.red : null,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
