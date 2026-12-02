
import 'package:flutter/material.dart';

import '../widgets/profile_header.dart';
import '../widgets/profile_statistics.dart';
import '../widgets/profile_menu_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // PROFILE HEADER
              const ProfileHeader(),

              // PROFILE STATISTICS
              const Padding(
                padding: EdgeInsets.only(
                  top: 44,
                ),
                child: ProfileStatistics(),
              ),

              // PROFILE MENU
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  24,
                  75,
                  24,
                  30,
                ),
                child: Column(
                  children: [
                    ProfileMenuItem(
                      icon: Icons.location_on_outlined,
                      title: 'Alamat',
                      onTap: () {
                        // TODO: Navigate to Address Screen
                      },
                    ),

                    ProfileMenuItem(
                      icon: Icons.storefront_outlined,
                      title: 'Toko saya',
                      onTap: () {
                        // TODO: Navigate to My Store Screen
                      },
                    ),

                    ProfileMenuItem(
                      icon: Icons.settings_outlined,
                      title: 'Pengaturan',
                      onTap: () {
                        // TODO: Navigate to Settings Screen
                      },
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
}
