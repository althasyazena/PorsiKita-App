
import 'package:flutter/material.dart';

class ClaimStatusTabs extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onChanged;

  const ClaimStatusTabs({
    super.key,
    required this.selectedIndex,
    this.onChanged,
  });

  static const Color green = Color(0xFF57C763);

  @override
  Widget build(BuildContext context) {
    const tabs = [
      'Diproses',
      'Dikirim',
      'selesai',
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      height: 36,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: green.withOpacity(0.17),
            blurRadius: 9,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: List.generate(
          tabs.length,
          (index) {
            final isSelected = selectedIndex == index;

            return Expanded(
              child: GestureDetector(
                onTap: () => onChanged?.call(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? green : Colors.transparent,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    tabs[index],
                    style: TextStyle(
                      fontFamily: 'DMSans',
                      fontSize: 10,
                      color: isSelected
                          ? Colors.white
                          : Colors.grey.shade500,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
