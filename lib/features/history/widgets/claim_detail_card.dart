
import 'package:flutter/material.dart';

import 'claim_card.dart';
import 'claim_price_detail.dart';

class ClaimDetailCard extends StatelessWidget {
  final bool expanded;
  final VoidCallback? onDetailTap;
  final VoidCallback? onTrackTap;
  final String status;

  const ClaimDetailCard({
    super.key,
    this.expanded = false,
    this.onDetailTap,
    this.onTrackTap,
    this.status = 'Diproses',
  });

  static const Color blue = Color(0xFF3049C9);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Informasi utama makanan.
        ClaimCard(status: status),

        const SizedBox(height: 20),

        if (!expanded)
          Row(
            children: [
              const Text(
                'Total: 2 Porsi',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const Spacer(),

              TextButton(
                onPressed: onDetailTap,
                style: TextButton.styleFrom(
                  foregroundColor: blue,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Detail',
                  style: TextStyle(fontSize: 11),
                ),
              ),

              const SizedBox(width: 10),

              if (status.toLowerCase() == 'dikirim' ||
                  status.toLowerCase() == 'siap diambil')
                TextButton(
                  onPressed: onTrackTap,
                  style: TextButton.styleFrom(
                    foregroundColor: blue,
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'Lacak',
                    style: TextStyle(fontSize: 11),
                  ),
                ),
            ],
          )
        else ...[
          // Rincian klaim ketika card dibuka.
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Detail',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                onPressed: onDetailTap,
                style: TextButton.styleFrom(
                  foregroundColor: blue,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Less',
                  style: TextStyle(fontSize: 11),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          const ClaimPriceDetail(),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onTrackTap,
              child: const Text(
                'Lacak Klaim',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 10,
                  color: Color(0xFF57C763),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
