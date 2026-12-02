
import 'package:flutter/material.dart';

class ProfileActivityCard extends StatelessWidget {
  const ProfileActivityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 95,
      padding: const EdgeInsets.only(
        left: 32,
        top: 24,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF57C763),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(19),
          bottomRight: Radius.circular(19),
        ),
      ),
      alignment: Alignment.topLeft,
      child: const Text(
        'Aktivitas Kamu',
        style: TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
