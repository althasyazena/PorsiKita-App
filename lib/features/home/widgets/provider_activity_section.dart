
import 'package:flutter/material.dart';

import 'provider_section_header.dart';
import 'provider_claim_card.dart';
import 'provider_post_card.dart';
import 'provider_empty_state.dart';

class ProviderActivitySection extends StatelessWidget {
  final List<Map<String, String>> claims;
  final List<Map<String, dynamic>> posts;

  final VoidCallback onOpenClaims;
  final VoidCallback onOpenPosts;

  const ProviderActivitySection({
    super.key,
    required this.claims,
    required this.posts,
    required this.onOpenClaims,
    required this.onOpenPosts,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // KLAIM TERBARU
        ProviderSectionHeader(
          title: 'Klaim Terbaru',
          onTap: onOpenClaims,
        ),

        const SizedBox(height: 13),

        if (claims.isEmpty)
          const ProviderEmptyState(
            icon: Icons.inbox_outlined,
            message: 'Belum ada permintaan klaim.',
          )
        else
          ...claims.map(
            (claim) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ProviderClaimCard(
                name: claim['name']!,
                quantity: claim['quantity']!,
                status: claim['status']!,
              ),
            ),
          ),

        const SizedBox(height: 18),

        // POSTINGAN SAYA
        ProviderSectionHeader(
          title: 'Postingan Saya',
          onTap: onOpenPosts,
        ),

        const SizedBox(height: 13),

        if (posts.isEmpty)
          const ProviderEmptyState(
            icon: Icons.inventory_2_outlined,
            message: 'Belum ada makanan yang dibagikan.',
          )
        else
          ...posts.map(
            (post) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ProviderPostCard(
                name: post['name'],
                quantity: post['quantity'],
                status: post['status'],
                icon: post['icon'],
              ),
            ),
          ),
      ],
    );
  }
}