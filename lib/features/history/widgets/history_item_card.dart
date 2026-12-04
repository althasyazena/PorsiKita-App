
import 'package:flutter/material.dart';

class HistoryItemCard extends StatelessWidget {
  final String foodName;
  final String quantity;
  final String date;
  final String reviewStatus;
  final VoidCallback? onReviewTap;

  const HistoryItemCard({
    super.key,
    this.foodName = 'Fruit Tart & Taro Bun',
    this.quantity = '1x Fruit Tart, 1x Taro Bun',
    this.date = '03 Des 2026',
    this.reviewStatus = 'Berikan ulasan',
    this.onReviewTap,
  });

  static const Color green = Color(0xFF57C763);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar sementara makanan.
          Container(
            width: 56,
            height: 58,
            decoration: BoxDecoration(
              color: const Color(0xFFF2EEE9),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.fastfood_outlined,
              color: Color(0xFFB5A99A),
              size: 27,
            ),
          ),

          const SizedBox(width: 10),

          // Informasi makanan.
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
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  quantity,
                  style: TextStyle(
                    fontFamily: 'DMSans',
                    fontSize: 10,
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 9),

                GestureDetector(
                  onTap: onReviewTap,
                  child: Text(
                    reviewStatus,
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 9,
                      color: reviewStatus == 'Ulasan terkirim'
                          ? Colors.grey
                          : green,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 4),

          Text(
            date,
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 8,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}
