import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// The bottom nav bar shown across Home / Scan / Statistics / Profile.
/// It's also reused (visually) at the bottom of pushed sub-screens like
/// Transaction History, so the app feels consistent — tapping an icon
/// there just pops back to the main shell and switches tabs.
class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _icons = [
    Icons.home_rounded,
    Icons.qr_code_scanner_rounded,
    Icons.bar_chart_rounded,
    Icons.person_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.divider, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(_icons.length, (index) {
            final bool isSelected = index == currentIndex;
            return GestureDetector(
              onTap: () => onTap(index),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Icon(
                  _icons[index],
                  size: 26,
                  color: isSelected ? AppColors.primaryNavy : AppColors.textSecondary,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
