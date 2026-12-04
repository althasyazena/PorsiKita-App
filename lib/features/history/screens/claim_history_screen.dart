
import 'package:flutter/material.dart';

import '../history_role.dart';
import '../widgets/history_header.dart';
import '../widgets/history_item_card.dart';

class ClaimHistoryScreen extends StatelessWidget {
  final HistoryRole role;

  const ClaimHistoryScreen({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    
    // Menentukan judul berdasarkan role pengguna.
    final title = role == HistoryRole.foodReceiver
        ? 'Riwayat Klaim'
        : 'Riwayat Pembagian';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            HistoryHeader(title: title),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 8,
                ),
                children: const [
                  HistoryItemCard(),
                  HistoryItemCard(),
                  HistoryItemCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
