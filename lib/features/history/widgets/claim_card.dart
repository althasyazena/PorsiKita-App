
import 'package:flutter/material.dart';
import 'claim_status_badge.dart';

class ClaimCard extends StatelessWidget {
  final String storeName;
  final String foodName;
  final String claimNumber;
  final String date;
  final String pickupTime;
  final String status;

  const ClaimCard({
    super.key,
    this.storeName = 'Bara Bakery',
    this.foodName = 'Fruit Tart + 1 produk lainnya',
    this.claimNumber = '#PB8243572',
    this.date = '29 Nov 2026',
    this.pickupTime = 'Perkiraan sampai pukul 11.20',
    this.status = 'Diproses',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Nama toko dan status klaim.
        Row(
          children: [
            const Icon(
              Icons.storefront_outlined,
              size: 12,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                storeName,
                style: const TextStyle(
                  fontFamily: 'DMSans',
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ClaimStatusBadge(status: status),
          ],
        ),

        const SizedBox(height: 13),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Placeholder foto makanan.
            Container(
              width: 64,
              height: 58,
              decoration: BoxDecoration(
                color: const Color(0xFFF1ECE5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.fastfood_outlined,
                size: 28,
                color: Color(0xFFB5A99A),
              ),
            ),

            const SizedBox(width: 10),

            // Detail klaim.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    foodName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      Text(
                        'No. Klaim ',
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 9,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Text(
                        claimNumber,
                        style: const TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 9,
                          color: Color(0xFF57C763),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Icon(
                        Icons.copy_outlined,
                        size: 10,
                        color: Colors.grey,
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        size: 9,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        date,
                        style: TextStyle(
                          fontFamily: 'DMSans',
                          fontSize: 9,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),

                  if (pickupTime.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 10,
                          color: Color(0xFF57C763),
                        ),

                        const SizedBox(width: 4),
                        
                        Expanded(
                          child: Text(
                            pickupTime,
                            style: const TextStyle(
                              fontFamily: 'DMSans',
                              fontSize: 9,
                              color: Color(0xFF57C763),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
