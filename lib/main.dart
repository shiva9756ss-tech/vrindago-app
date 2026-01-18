import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'common/services/auth_service.dart';
import 'common/services/temple_service.dart';
import 'common/services/room_service.dart';
import 'common/services/food_service.dart';
import 'common/services/service_provider_service.dart';
import 'features/auth/screens/splash_screen.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/home/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize GetX Services
  Get.put<AuthService>(AuthService());
  Get.put<TempleService>(TempleService());
  Get.put<RoomService>(RoomService());
  Get.put<FoodService>(FoodService());
  Get.put<ServiceProviderService>(ServiceProviderService());
  await Get.find<AuthService>().init();

  runApp(const VrindagoApp());
}

class VrindagoApp extends StatelessWidget {
  const VrindagoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Vrindago',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
      },
      debugShowCheckedModeBanner: false,
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),
    );
  }
}
