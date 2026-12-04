
import 'package:flutter/material.dart';

class ProviderHeader extends StatelessWidget {
  const ProviderHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            color: const Color(0xFF55C76A),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.volunteer_activism_rounded,
            color: Colors.white,
            size: 23,
          ),
        ),
        const SizedBox(width: 11),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PorsiKita',
                style: TextStyle(
                  fontFamily: 'Fredoka',
                  fontSize: 21,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF263238),
                ),
              ),
              Text(
                'Food Provider',
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF929B94),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFEEF1EE),
            ),
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: Color(0xFF263238),
            size: 22,
          ),
        ),
      ],
    );
  }
}