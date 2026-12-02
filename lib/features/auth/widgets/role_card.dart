
import 'package:flutter/material.dart';

enum UserRole {
  foodProvider,
  foodReceiver,
}

class RoleCard extends StatelessWidget {
  final UserRole role;
  final String title;
  final String description;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const RoleCard({
    super.key,
    required this.role,
    required this.title,
    required this.description,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  static const Color primaryGreen = Color(0xFF009900);
  static const Color accentGreen = Color(0xFF57C763);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFAFEFA),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isSelected
              ? accentGreen
              : const Color(0xFFEAF0E8),
          width: isSelected ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? accentGreen.withOpacity(0.13)
                : Colors.black.withOpacity(0.08),
            blurRadius: isSelected ? 16 : 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              19, 24, 19, 18,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ICON AND SELECTION INDICATOR
                Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 64,
                      height: 59,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? accentGreen
                            : Colors.white,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(
                        icon,
                        size: 35,
                        color: isSelected
                            ? Colors.white
                            : accentGreen,
                      ),
                    ),

                    const Spacer(),

                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 23,
                      height: 23,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected
                            ? accentGreen
                            : Colors.transparent,
                        border: Border.all(
                          color: isSelected
                              ? accentGreen
                              : Colors.grey.shade300,
                          width: 1.5,
                        ),
                      ),
                      child: isSelected
                          ? const Icon(
                              Icons.check,
                              size: 15,
                              color: Colors.white,
                            )
                          : null,
                    ),
                  ],
                ),

                const SizedBox(height: 13),

                // ROLE TITLE
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF171717),
                    letterSpacing: -0.3,
                  ),
                ),

                const SizedBox(height: 8),

                // ROLE DESCRIPTION
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.5,
                    color: Colors.grey.shade700,
                  ),
                ),

                // SELECTED LABEL
                if (isSelected) ...[
                  const SizedBox(height: 11),

                  Align(
                    alignment: Alignment.centerRight,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: 1,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE1F5E4),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Selected',
                          style: TextStyle(
                            color: primaryGreen,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
