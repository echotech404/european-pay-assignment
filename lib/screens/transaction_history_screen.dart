import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/transaction.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../routes/app_routes.dart';

/// Full transaction list, grouped by day (only "Today" is mocked here).
/// Reached from Home's "Transactions -> See all" link.
class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  void _goToTab(BuildContext context, int index) {
    // Pop back to the main shell and land on the requested tab.
    Navigator.of(context).popUntil((route) => route.isFirst);
    if (index != 0) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.homeDashboard, arguments: index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const Expanded(
                    child: Text(
                      'Transaction History',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                  ),
                  const SizedBox(width: 48), // balances the back button so title stays centered
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Today',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pushNamed(AppRoutes.statistics),
                          child: const Text('See all',
                              style: TextStyle(fontSize: 13, color: AppColors.primaryNavy, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...MockData.todayTransactions.map((t) => TransactionTile(transaction: t)),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            CustomBottomNavBar(currentIndex: -1, onTap: (i) => _goToTab(context, i)),
          ],
        ),
      ),
    );
  }
}
