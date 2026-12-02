
import 'package:flutter/material.dart';

import 'role_card.dart';

class RoleSelectionContent extends StatelessWidget {
  final UserRole selectedRole;
  final ValueChanged<UserRole> onRoleSelected;

  const RoleSelectionContent({
    super.key,
    required this.selectedRole,
    required this.onRoleSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RoleCard(
          role: UserRole.foodProvider,
          title: 'Food Provider',
          description:
              'Penyelenggara acara atau komunitas yang '
              'memiliki surplus makanan untuk dibagikan.',
          icon: Icons.storefront_outlined,
          isSelected: selectedRole == UserRole.foodProvider,
          onTap: () => onRoleSelected(UserRole.foodProvider),
        ),

        const SizedBox(height: 16),

        RoleCard(
          role: UserRole.foodReceiver,
          title: 'Food Receiver',
          description:
              'Anggota komunitas yang ingin mengklaim '
              'dan mengambil makanan yang tersedia.',
          icon: Icons.volunteer_activism_outlined,
          isSelected: selectedRole == UserRole.foodReceiver,
          onTap: () => onRoleSelected(UserRole.foodReceiver),
        ),
      ],
    );
  }
}