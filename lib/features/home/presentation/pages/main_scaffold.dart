import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:trinetra_lpg/core/theme/app_theme.dart';
import 'package:trinetra_lpg/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:trinetra_lpg/features/dashboard/presentation/pages/commercial_dashboard_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:trinetra_lpg/features/auth/domain/repositories/auth_repository.dart';
// Placeholders for other tabs
import 'package:trinetra_lpg/features/agency/presentation/pages/agency_screen.dart';
import 'package:trinetra_lpg/features/booking/presentation/pages/booking_flow_screen.dart';
import 'package:trinetra_lpg/features/history/presentation/pages/history_screen.dart';
import 'package:trinetra_lpg/features/profile/presentation/pages/profile_screen.dart';

final GlobalKey<MainScaffoldState> mainScaffoldKey = GlobalKey<MainScaffoldState>();

class MainScaffold extends StatefulWidget {
  MainScaffold({Key? key}) : super(key: key ?? mainScaffoldKey);

  @override
  State<MainScaffold> createState() => MainScaffoldState();
}

class MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;

  String _userType = 'Personal';

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    try {
      final user = AuthRepository().getCurrentUser();
      if (user != null) {
        final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
        if (doc.exists && mounted) {
          setState(() {
            _userType = doc.data()?['userType'] ?? 'Personal';
          });
        }
      }
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  void switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _userType == 'Commercial' ? const CommercialDashboardPage() : const DashboardPage(),
      const AgencyScreen(),
      const BookingFlowScreen(),
      const HistoryScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      extendBody: true, // Needed for transparent bottom nav
      body: pages[_currentIndex],
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            color: Colors.white.withValues(alpha: 0.1),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
              backgroundColor: Colors.transparent,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: AppTheme.pastelGreen,
              unselectedItemColor: Colors.white54,
              showUnselectedLabels: true,
              elevation: 0,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.location_on_outlined), activeIcon: Icon(Icons.location_on), label: 'Agency'),
                BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), activeIcon: Icon(Icons.shopping_cart), label: 'Book'),
                BottomNavigationBarItem(icon: Icon(Icons.history_outlined), activeIcon: Icon(Icons.history), label: 'History'),
                BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
