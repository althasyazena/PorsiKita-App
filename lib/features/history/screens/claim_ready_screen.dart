
import 'package:flutter/material.dart';

import '../widgets/history_header.dart';
import '../widgets/claim_status_tabs.dart';
import '../widgets/claim_detail_card.dart';

class ClaimReadyScreen extends StatelessWidget {
  final ValueChanged<int>? onTabChanged;
  final VoidCallback? onDetailTap;
  final VoidCallback? onTrackTap;

  const ClaimReadyScreen({
    super.key,
    this.onTabChanged,
    this.onDetailTap,
    this.onTrackTap,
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

            ClaimStatusTabs(
              selectedIndex: 1,
              onChanged: onTabChanged,
            ),

            const SizedBox(height: 40),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                ),
                children: [
                  ClaimDetailCard(
                    status: 'Dikirim',
                    onDetailTap: onDetailTap,
                    onTrackTap: onTrackTap,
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
