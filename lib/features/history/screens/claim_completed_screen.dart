
import 'package:flutter/material.dart';

import '../widgets/history_header.dart';
import '../widgets/claim_status_tabs.dart';
import '../widgets/claim_card.dart';

class ClaimCompletedScreen extends StatelessWidget {
  // Callback untuk memberi tahu halaman induk
  // ketika pengguna berpindah tab.
  // int berarti nilai yang dikirim berupa angka.
  // Tanda ? berarti callback boleh kosong (null).
  final ValueChanged<int>? onTabChanged;

  // Constructor untuk membuat halaman ClaimCompletedScreen.
  const ClaimCompletedScreen({
    super.key,
    this.onTabChanged,
  });

  // Method untuk membangun tampilan halaman
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HistoryHeader(
              title: 'Klaim',
            ),

            // Menampilkan tab status klaim.
            // Index 2 berarti tab ketiga sedang dipilih.
            // onTabChanged diteruskan ke widget ClaimStatusTabs.
            ClaimStatusTabs(
              selectedIndex: 2,
              onChanged: onTabChanged,
            ),

            const SizedBox(height: 40),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                ),
                children: const [
                  ClaimCard(
                    status: 'Selesai',
                    pickupTime: '',
                  ),

                  SizedBox(height: 38),

                  ClaimCard(
                    status: 'Selesai',
                    pickupTime: '',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
