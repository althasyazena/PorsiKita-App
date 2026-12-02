
import 'package:flutter/material.dart';
import 'auth_button.dart';

class AuthSocialSection extends StatelessWidget {
  final VoidCallback onGooglePressed;

  const AuthSocialSection({
    super.key,
    required this.onGooglePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Divider
        Row(
          children: [
            const Expanded(
              child: Divider(color: Color(0xFFCCCCCC)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'Atau',
                style: TextStyle(
                  fontFamily: 'DMSans',
                  color: Colors.grey.shade600,
                  fontSize: 13,
                ),
              ),
            ),
            const Expanded(
              child: Divider(color: Color(0xFFCCCCCC)),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Google Button
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: AuthButton(
                text: 'Daftar dengan Google',
                backgroundColor: Colors.white,
                textColor: Colors.black87,
                icon: Image.asset(
                  'assets/icons/google_logo.png',
                  height: 22,
                  width: 22,
                ),
                onPressed: onGooglePressed,
              ),
            ),
      ],
    );
  }
}