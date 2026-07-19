import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/transaction.dart';

/// One row in a transaction list: a small colored icon circle, a
/// title + subtitle, and an amount on the right (green if it's a
/// credit, dark/red otherwise).
class TransactionTile extends StatelessWidget {
  final TransactionItem transaction;

  const TransactionTile({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: transaction.iconColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(transaction.icon, size: 18, color: transaction.iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  transaction.subtitle,
                  style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          Text(
            transaction.amountLabel,
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              color: transaction.isCredit ? AppColors.accentGreen : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
