
import 'package:flutter/material.dart';

import '../../../shared/widgets/app_bottom_nav.dart';
import '../../food/screens/my_food_screen.dart';
import '../../claims/screens/claim_management_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../widgets/provider_dashboard.dart';

class ProviderHomeScreen extends StatefulWidget {
  const ProviderHomeScreen({super.key});

  @override
  State<ProviderHomeScreen> createState() =>
      _ProviderHomeScreenState();
}

class _ProviderHomeScreenState extends State<ProviderHomeScreen> {
  int _currentIndex = 0;

  void _onTabSelected(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ProviderDashboard(
        onOpenPosts: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MyFoodScreen(),
            ),
          );
        },
        onOpenClaims: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ClaimManagementScreen(),
            ),
          );
        },
      ),
      const MyFoodScreen(),
      const ClaimManagementScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFA),
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _onTabSelected,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            activeIcon: Icon(Icons.inventory_2_rounded),
            label: 'Postingan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long_rounded),
            label: 'Klaim',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}