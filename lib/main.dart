import 'package:flutter/material.dart';
import 'models/service_model.dart';
import 'screens/booking_screen.dart';
import 'screens/home_screen.dart';
import 'screens/my_bookings_screen.dart';
import 'screens/service_detail_screen.dart';
import 'screens/service_management_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RicMirServicesApp());
}

class RicMirServicesApp extends StatelessWidget {
  const RicMirServicesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RicMir Services and Repair Co.',
      theme: AppTheme.buildTheme(),
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (context) => const SplashScreen(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        MyBookingsScreen.routeName: (context) => const MyBookingsScreen(),
        ServiceManagementScreen.routeName: (context) =>
            const ServiceManagementScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == ServiceDetailScreen.routeName) {
          final service = settings.arguments as ServiceModel;
          return MaterialPageRoute(
            builder: (context) => ServiceDetailScreen(service: service),
            settings: settings,
          );
        }

        if (settings.name == BookingScreen.routeName) {
          final service = settings.arguments as ServiceModel;
          return MaterialPageRoute(
            builder: (context) => BookingScreen(service: service),
            settings: settings,
          );
        }

        return null;
      },
    );
  }
}