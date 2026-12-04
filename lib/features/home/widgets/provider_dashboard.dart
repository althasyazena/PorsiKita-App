
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'provider_header.dart';
import 'provider_hero_banner.dart';
import 'provider_stat_card.dart';
import 'provider_section_header.dart';
import 'provider_claim_card.dart';
import 'provider_post_card.dart';
import 'provider_empty_state.dart';

import '../../auth/providers/auth_provider.dart';
import '../../food/providers/food_provider.dart';
import '../../claims/providers/claim_provider.dart';

class ProviderDashboard extends ConsumerWidget {
  final VoidCallback onOpenPosts;
  final VoidCallback onOpenClaims;

  const ProviderDashboard({
    super.key,
    required this.onOpenPosts,
    required this.onOpenClaims,
  });

  static const Color dark = Color(0xFF263238);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(authStateProvider);

    return userAsync.when(
      loading: () => const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF55C76A),
        ),
      ),
      error: (error, stack) => Center(
        child: Text('Gagal memuat akun: $error'),
      ),
      data: (user) {
        if (user == null) {
          return const Center(
            child: Text('Silakan login terlebih dahulu.'),
          );
        }

        final foodsAsync = ref.watch(
          providerFoodsProvider(user.uid),
        );

        final claimsAsync = ref.watch(
          providerClaimsProvider(user.uid),
        );

        return foodsAsync.when(
          loading: () => const Center(
            child: CircularProgressIndicator(
              color: Color(0xFF55C76A),
            ),
          ),
          error: (error, stack) => Center(
            child: Text('Gagal memuat makanan: $error'),
          ),
          data: (foods) {
            return claimsAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFF55C76A),
                ),
              ),
              error: (error, stack) => Center(
                child: Text('Gagal memuat klaim: $error'),
              ),
              data: (claims) {
                // Urutkan postingan dari yang terbaru.
                final sortedFoods = [...foods]
                  ..sort(
                    (a, b) => b.createdAt.compareTo(a.createdAt),
                  );

                // Urutkan klaim dari yang terbaru.
                final sortedClaims = [...claims]
                  ..sort(
                    (a, b) => b.createdAt.compareTo(a.createdAt),
                  );

                // Postingan aktif.
                final activeFoods = sortedFoods
                    .where((food) => food.status == 'available')
                    .toList();

                // Statistik klaim.
                final pendingClaims = claims
                    .where((claim) => claim.status == 'pending')
                    .length;

                final successfulClaims = claims
                    .where((claim) => claim.status == 'pickedUp')
                    .length;

                // Total porsi yang sudah diambil.
                final distributedPortions = claims
                    .where((claim) => claim.status == 'pickedUp')
                    .fold<int>(
                      0,
                      (total, claim) => total + claim.quantity,
                    );

                // Cocokkan foodId dengan ID makanan.
                final foodMap = {
                  for (final food in foods) food.id: food,
                };

                // Ambil dua klaim terbaru.
                final recentClaims = sortedClaims.take(2).toList();

                // Ambil dua postingan terbaru.
                final recentFoods = sortedFoods.take(2).toList();

                return SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(
                      18,
                      18,
                      18,
                      28,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const ProviderHeader(),

                        const SizedBox(height: 27),

                        const Text(
                          'Halo, Food Provider! 👋',
                          style: TextStyle(
                            fontFamily: 'Fredoka',
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                            color: dark,
                          ),
                        ),

                        const SizedBox(height: 5),

                        const Text(
                          'Siap berbagi kebaikan hari ini?',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF929B94),
                          ),
                        ),

                        const SizedBox(height: 22),

                        const ProviderHeroBanner(),

                        const SizedBox(height: 28),

                        const Text(
                          'Ringkasan Aktivitas',
                          style: TextStyle(
                            fontFamily: 'Fredoka',
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                            color: dark,
                          ),
                        ),

                        const SizedBox(height: 14),

                        GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics:
                              const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.2,
                          children: [
                            ProviderStatCard(
                              icon: Icons.inventory_2_outlined,
                              title: 'Postingan Aktif',
                              value: activeFoods.length,
                            ),
                            ProviderStatCard(
                              icon: Icons.access_time_rounded,
                              title: 'Klaim Menunggu',
                              value: pendingClaims,
                            ),
                            ProviderStatCard(
                              icon: Icons.check_circle_outline_rounded,
                              title: 'Klaim Berhasil',
                              value: successfulClaims,
                            ),
                            ProviderStatCard(
                              icon: Icons.restaurant_outlined,
                              title: 'Porsi Dibagikan',
                              value: distributedPortions,
                            ),
                          ],
                        ),

                        const SizedBox(height: 28),

                        ProviderSectionHeader(
                          title: 'Klaim Terbaru',
                          onTap: onOpenClaims,
                        ),

                        const SizedBox(height: 13),

                        if (recentClaims.isEmpty)
                          const ProviderEmptyState(
                            icon: Icons.inbox_outlined,
                            message: 'Belum ada permintaan klaim.',
                          )
                        else
                          ...recentClaims.map((claim) {
                            final food = foodMap[claim.foodId];

                            final statusText = switch (claim.status) {
                              'pending' => 'Menunggu',
                              'accepted' => 'Diterima',
                              'rejected' => 'Ditolak',
                              'pickedUp' => 'Sudah Diambil',
                              _ => claim.status,
                            };

                            return Padding(
                              padding:
                                  const EdgeInsets.only(bottom: 10),
                              child: ProviderClaimCard(
                                name: food?.name ?? 'Makanan',
                                quantity: '${claim.quantity} porsi',
                                status: statusText,
                              ),
                            );
                          }),

                        const SizedBox(height: 18),

                        ProviderSectionHeader(
                          title: 'Postingan Saya',
                          onTap: onOpenPosts,
                        ),

                        const SizedBox(height: 13),

                        if (recentFoods.isEmpty)
                          const ProviderEmptyState(
                            icon: Icons.inventory_2_outlined,
                            message:
                                'Belum ada makanan yang dibagikan.',
                          )
                        else
                          ...recentFoods.map((food) {
                            final statusText =
                                food.status == 'available'
                                    ? 'Aktif'
                                    : food.status;

                            return Padding(
                              padding:
                                  const EdgeInsets.only(bottom: 10),
                              child: ProviderPostCard(
                                name: food.name,
                                quantity:
                                    '${food.availablePortions} porsi tersedia',
                                status: statusText,
                                icon: Icons.restaurant_rounded,
                              ),
                            );
                          }),

                        const SizedBox(height: 12),

                        // Information banner
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F8F0),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.eco_outlined,
                                color: Color(0xFF55C76A),
                                size: 25,
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Berbagi Itu Berarti',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: dark,
                                      ),
                                    ),
                                    SizedBox(height: 3),
                                    Text(
                                      'Kurangi food waste, tingkatkan kepedulian.',
                                      style: TextStyle(
                                        fontSize: 10,
                                        height: 1.4,
                                        color: Color(0xFF929B94),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}