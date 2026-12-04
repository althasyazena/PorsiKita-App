
import 'package:flutter/material.dart';

import '../widgets/history_header.dart';
import '../widgets/claim_status_tabs.dart';
import '../widgets/claim_detail_card.dart';

class ClaimDetailScreen extends StatelessWidget {
  final VoidCallback? onLessTap;
  final VoidCallback? onTrackTap;

  const ClaimDetailScreen({
    super.key,
    this.onLessTap,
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

            const ClaimStatusTabs(
              selectedIndex: 0,
            ),

            const SizedBox(height: 40),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                ),
                children: [
                  ClaimDetailCard(
                    status: 'Diproses',
                    expanded: true,
                    onDetailTap: onLessTap,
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
