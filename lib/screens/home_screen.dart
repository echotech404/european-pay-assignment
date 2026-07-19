import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/transaction.dart';
import '../widgets/transaction_tile.dart';
import '../routes/app_routes.dart';

/// Main Home tab: wallet balance card, quick action icons, a cashback
/// banner, a "nearby deals" banner, and a preview of today's transactions.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              const SizedBox(height: 20),
              _buildWalletCard(),
              const SizedBox(height: 14),
              _buildNoBankBanner(),
              const SizedBox(height: 20),
              _buildQuickActions(),
              const SizedBox(height: 20),
              _buildCashbackAndDealsRow(),
              const SizedBox(height: 24),
              _buildTransactionsHeader(context),
              const SizedBox(height: 8),
              // Only show a short preview here — the full list lives on
              // the Transaction History screen.
              ...MockData.todayTransactions
                  .take(3)
                  .map((t) => TransactionTile(transaction: t)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 22,
          backgroundColor: AppColors.inputFill,
          child: Icon(Icons.person, color: AppColors.textSecondary),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome back,', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              Text(
                'Adarsh',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 6)],
          ),
          child: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
        ),
      ],
    );
  }

  Widget _buildWalletCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryNavy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.account_balance_wallet_outlined, color: Colors.white70, size: 16),
              SizedBox(width: 6),
              Text('Wallet Balance', style: TextStyle(color: Colors.white70, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            '1,240.50 EUR',
            style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          Row(
            children: const [
              Icon(Icons.email_outlined, color: Colors.white54, size: 14),
              SizedBox(width: 6),
              Text('adarsh.eu', style: TextStyle(color: Colors.white54, fontSize: 12.5)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNoBankBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.accentYellow.withOpacity(0.25),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'No bank linked yet',
              style: TextStyle(fontSize: 13, color: AppColors.textPrimary, fontWeight: FontWeight.w500),
            ),
          ),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero),
            child: const Text('Connect',
                style: TextStyle(color: AppColors.primaryNavy, fontWeight: FontWeight.w700, fontSize: 13)),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      ('My QR', Icons.qr_code_rounded),
      ('Send by QR', Icons.send_outlined),
      ('Network', Icons.hub_outlined),
      ('Bank', Icons.account_balance_outlined),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: actions.map((a) {
        return Column(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 8)],
              ),
              child: Icon(a.$2, color: AppColors.primaryNavy),
            ),
            const SizedBox(height: 6),
            Text(a.$1, style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildCashbackAndDealsRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.accentGreen.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Icon(Icons.savings_outlined, color: AppColors.accentGreen),
                SizedBox(height: 8),
                Text('Cashback', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                Text('Earn 2% back', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.accentRed.withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Icon(Icons.local_offer_outlined, color: AppColors.accentRed),
                SizedBox(height: 8),
                Text('Offers', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                Text('3 nearby deals', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionsHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Transactions',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        GestureDetector(
          onTap: () => Navigator.of(context).pushNamed(AppRoutes.transactionHistory),
          child: const Text(
            'See all',
            style: TextStyle(fontSize: 13, color: AppColors.primaryNavy, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
