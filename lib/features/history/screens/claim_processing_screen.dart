
import 'package:flutter/material.dart';

import '../widgets/history_header.dart';
import '../widgets/claim_status_tabs.dart';
import '../widgets/claim_detail_card.dart';

class ClaimProcessingScreen extends StatelessWidget {
  final ValueChanged<int>? onTabChanged;
  final VoidCallback? onDetailTap;

  const ClaimProcessingScreen({
    super.key,
    this.onTabChanged,
    this.onDetailTap,
  });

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

            // Tab status klaim.
            ClaimStatusTabs(
              selectedIndex: 0,
              onChanged: onTabChanged,
            ),

            const SizedBox(height: 40),

            // Informasi klaim yang sedang diproses.
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                ),
                children: [
                  ClaimDetailCard(
                    status: 'Diproses',
                    onDetailTap: onDetailTap,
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
