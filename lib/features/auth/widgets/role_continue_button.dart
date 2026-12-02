
import 'package:flutter/material.dart';

import 'role_card.dart';

class RoleContinueButton extends StatelessWidget {
  final UserRole selectedRole;
  final VoidCallback onPressed;

  const RoleContinueButton({
    super.key,
    required this.selectedRole,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final roleName =
        selectedRole == UserRole.foodProvider
            ? 'Food Provider'
            : 'Food Receiver';

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF57C763),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Continue as $roleName',
              style: const TextStyle(
                fontFamily: 'DMSans',
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_forward, size: 20),
          ],
        ),
      ),
    );
  }
}