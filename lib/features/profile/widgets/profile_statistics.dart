
import 'package:flutter/material.dart';

class ProfileStatistics extends StatelessWidget {
  final int savedProducts;
  final String moneySaved;
  final String co2Reduced;
  final int restaurants;

  const ProfileStatistics({
    super.key,
    this.savedProducts = 2,
    this.moneySaved = 'Rp0',
    this.co2Reduced = '0 kgCO₂e',
    this.restaurants = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildStatistic(
                  value: '$savedProducts',
                  subtitle: 'Produk',
                  description: 'Kamu menyelamatkan',
                  showGreenSubtitle: true,
                ),
              ),

              Expanded(
                child: _buildStatistic(
                  value: moneySaved,
                  description: 'Kamu menghemat',
                ),
              ),
            ],
          ),

          const SizedBox(height: 48),

          Row(
            children: [
              Expanded(
                child: _buildStatistic(
                  value: co2Reduced,
                  description: 'Kamu Mengurangi',
                ),
              ),

              Expanded(
                child: _buildStatistic(
                  value: '$restaurants Restoran',
                  description: 'Kamu sudah mencoba',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatistic({
    required String value,
    required String description,
    String? subtitle,
    bool showGreenSubtitle = false,
  }) {
    return Column(
      children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: Colors.black,
          ),
        ),

        if (subtitle != null) ...[
          const SizedBox(height: 1),

          Text(
            subtitle,
            style: TextStyle(
              fontSize: 13,
              letterSpacing: 0.7,
              color: showGreenSubtitle
                  ? const Color(0xFF57C763)
                  : Colors.grey,
            ),
          ),
        ],

        const SizedBox(height: 9),

        Text(
          description,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            letterSpacing: 0.5,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
