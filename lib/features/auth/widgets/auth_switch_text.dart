import 'package:flutter/material.dart';

class AuthSwitchText extends StatelessWidget {
  final String question;
  final String actionText;
  final VoidCallback onTap;

  const AuthSwitchText({
    super.key,
    required this.question,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          question,
          style: const TextStyle(
            fontFamily: 'DMSans',
            fontSize: 13,
            color: Color(0xFF777777),
          ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.only(left: 4),
          ),
          child: Text(
            actionText,
            style: const TextStyle(
              fontFamily: 'DMSans',
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF009900),
            ),
          ),
        ),
      ],
    );
  }
}