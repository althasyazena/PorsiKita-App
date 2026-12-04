
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/food_provider.dart';
import '../widgets/food_post_card.dart';
import 'food_detail_screen.dart';

class MyFoodScreen extends ConsumerWidget {
  const MyFoodScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text('Silakan login terlebih dahulu.'),
        ),
      );
    }

    final foodsAsync = ref.watch(
      providerFoodsProvider(user.uid),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Postingan Saya',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: foodsAsync.when(
        data: (foods) {
          if (foods.isEmpty) {
            return const Center(
              child: Text('Belum ada makanan yang diposting.'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: foods.length,
            itemBuilder: (context, index) {
              final food = foods[index];

              return FoodPostCard(
                food: food,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FoodDetailScreen(
                        food: food,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(
            color: Color(0xFF009900),
          ),
        ),
        error: (error, stackTrace) => Center(
          child: Text('Gagal memuat makanan: $error'),
        ),
      ),
    );
  }
}