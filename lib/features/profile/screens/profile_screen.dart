
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'edit_profile_screen.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_statistics.dart';
import '../widgets/profile_menu_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text('User belum login.'),
        ),
      );
    }

    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError || !snapshot.hasData ||
            !snapshot.data!.exists) {
          return const Scaffold(
            body: Center(
              child: Text('Gagal memuat data profil.'),
            ),
          );
        }

        final userData = snapshot.data!.data()!;

        final name = userData['name'] ?? 'Pengguna';
        final email = userData['email'] ?? user.email ?? '-';
        final phone = userData['phone'] ?? '-';

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileHeader(
                    name: name,
                    email: email,
                    phone: phone,
                    onEdit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditProfileScreen(
                            name: name,
                            phone: phone,
                          ),
                        ),
                      );
                    },
                  ),

                  const Padding(
                    padding: EdgeInsets.only(top: 44),
                    child: ProfileStatistics(),
                  ),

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
                          onTap: () {},
                        ),

                        ProfileMenuItem(
                          icon: Icons.storefront_outlined,
                          title: 'Toko saya',
                          onTap: () {},
                        ),

                        ProfileMenuItem(
                          icon: Icons.settings_outlined,
                          title: 'Pengaturan',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}