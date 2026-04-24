import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/home/presentation/pages/main_scaffold.dart';
import 'features/delivery/presentation/pages/delivery_tracking_page.dart';
import 'features/scan/presentation/pages/smart_scan_screen.dart';
import 'features/dashboard/presentation/pages/sos_screen.dart';
import 'features/dashboard/presentation/pages/notification_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } catch (e) {
    debugPrint("Firebase init failed: $e. Did you run flutterfire configure?");
  }
  runApp(const GasSathiApp());
}

class GasSathiApp extends StatelessWidget {
  const GasSathiApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GasSathi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/onboarding',
      routes: {
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginPage(),
        '/dashboard': (context) =>  MainScaffold(),
        '/tracking': (context) => const DeliveryTrackingPage(),
        '/scan': (context) => const SmartScanScreen(),
        '/sos': (context) => const SosScreen(),
        '/notifications': (context) => const NotificationScreen(),
      },
    );
  }
}
