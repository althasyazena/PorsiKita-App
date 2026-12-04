
import 'package:flutter/material.dart';

import '../history_role.dart';
import 'claim_history_screen.dart';

class HistoryScreen extends StatelessWidget {
  final HistoryRole role;

  const HistoryScreen({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return ClaimHistoryScreen(
      role: role,
    );
  }
}
