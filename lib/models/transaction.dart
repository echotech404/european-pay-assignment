import 'package:flutter/material.dart';

/// Simple mock model for one transaction row. In a real app this would
/// come from your backend/API — here it's just plain in-memory data.
class TransactionItem {
  final String title;
  final String subtitle;
  final String amountLabel; // already formatted, e.g. "-€5.99" or "$300"
  final bool isCredit; // true = money in (green), false = money out (red/dark)
  final IconData icon;
  final Color iconColor;

  const TransactionItem({
    required this.title,
    required this.subtitle,
    required this.amountLabel,
    required this.icon,
    required this.iconColor,
    this.isCredit = false,
  });
}

/// A small shared bank of mock transactions so Home, Transaction History,
/// and Statistics all show consistent-looking data without a real backend.
class MockData {
  MockData._();

  static const List<TransactionItem> todayTransactions = [
    TransactionItem(
      title: 'Apple Store',
      subtitle: 'Electronics',
      amountLabel: '-€5.99',
      icon: Icons.apple,
      iconColor: Color(0xFF1C1E26),
    ),
    TransactionItem(
      title: 'Spotify',
      subtitle: 'Music',
      amountLabel: '-€12.99',
      icon: Icons.circle,
      iconColor: Color(0xFF2E9E5B),
    ),
    TransactionItem(
      title: 'Money Transfer',
      subtitle: 'Transaction',
      amountLabel: '\$300',
      icon: Icons.arrow_downward,
      iconColor: Color(0xFF29325E),
      isCredit: true,
    ),
    TransactionItem(
      title: 'Grocery',
      subtitle: 'Shopping',
      amountLabel: '-€88',
      icon: Icons.local_grocery_store_outlined,
      iconColor: Color(0xFFB3333E),
    ),
    TransactionItem(
      title: 'Play Store',
      subtitle: 'Entertainment',
      amountLabel: '-€5.99',
      icon: Icons.play_arrow,
      iconColor: Color(0xFFB3333E),
    ),
    TransactionItem(
      title: 'Spotify',
      subtitle: 'Music',
      amountLabel: '-€12.99',
      icon: Icons.circle,
      iconColor: Color(0xFF2E9E5B),
    ),
    TransactionItem(
      title: 'Grocery',
      subtitle: 'Shopping',
      amountLabel: '-€88',
      icon: Icons.local_grocery_store_outlined,
      iconColor: Color(0xFFB3333E),
    ),
  ];

  /// Monthly balance points used to draw the simple line chart on the
  /// Statistics screen. Values are illustrative only.
  static const List<double> monthlyBalances = [
    6200, 7100, 6800, 7600, 8100, 7800, 8545,
  ];

  static const List<String> monthLabels = [
    'Oct', 'Nov', 'Dec', 'Jan', 'Feb', 'Mar', 'Apr',
  ];
}
