import 'package:flutter/material.dart';

class ClaimPriceDetail extends StatelessWidget {
  final String itemLabel;
  final String itemValue;
  final String deliveryLabel;
  final String deliveryValue;
  final String discountLabel;
  final String discountValue;
  final String totalLabel;
  final String totalValue;

  const ClaimPriceDetail({
    super.key,
    this.itemLabel = 'Item (2)',
    this.itemValue = '2 Porsi',
    this.deliveryLabel = 'Pengambilan',
    this.deliveryValue = 'Gratis',
    this.discountLabel = 'Pengurangan',
    this.discountValue = '-',
    this.totalLabel = 'Total',
    this.totalValue = '2 Porsi',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildRow(itemLabel, itemValue),
        _buildRow(deliveryLabel, deliveryValue),
        _buildRow(discountLabel, discountValue),

        const Divider(height: 22),

        _buildRow(
          totalLabel,
          totalValue,
          isBold: true,
        ),
      ],
    );
  }

  // Widget baris rincian.
  Widget _buildRow(
    String label,
    String value, {
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 11,
              color: isBold ? Colors.black : Colors.grey,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 11,
              color: isBold ? Colors.black : Colors.grey,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
