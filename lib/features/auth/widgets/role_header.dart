
import 'package:flutter/material.dart';

class RoleHeader extends StatelessWidget {
  const RoleHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background image
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/role-selection.png',
              height: 180,
              fit: BoxFit.fill,
            ),
          ),

          // Title
          Positioned(
            top: 74,
            left: 40,
            right: 40,
            child: const Text(
              'Bagaimana Anda ingin menggunakan BiteBeat?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontSize: 25,
                fontWeight: FontWeight.w600,
                color: Color(0xFF171717),
                height: 1.1,
              ),
            ),
          ),

          // Description
          Positioned(
            top: 160,
            left: 45,
            right: 45,
            child: Text(
              'Pilih peran untuk mulai berbagi makanan.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 13,
                height: 1.5,
                color: Colors.grey.shade600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}