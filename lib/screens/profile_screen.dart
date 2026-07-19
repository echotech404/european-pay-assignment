import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class _ProfileOption {
  final IconData icon;
  final String label;
  final bool showBadge; // red notification dot
  final Widget? trailing; // e.g. the "Connect" pill button

  const _ProfileOption({
    required this.icon,
    required this.label,
    this.showBadge = false,
    this.trailing,
  });
}

/// Profile tab: avatar + name, a "connect your card" banner, and a
/// settings-style list of account options.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final options = [
      const _ProfileOption(icon: Icons.person_outline, label: 'Personal Information'),
      _ProfileOption(
        icon: Icons.credit_card_outlined,
        label: 'Payment Preferences',
        trailing: _connectPill(),
      ),
      const _ProfileOption(icon: Icons.account_balance_outlined, label: 'Banks and Cards'),
      const _ProfileOption(icon: Icons.notifications_none_rounded, label: 'Notifications', showBadge: true),
      const _ProfileOption(icon: Icons.mail_outline_rounded, label: 'Message Center'),
      const _ProfileOption(icon: Icons.location_on_outlined, label: 'Address'),
      const _ProfileOption(icon: Icons.settings_outlined, label: 'Settings'),
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Profile',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 6)],
                    ),
                    child: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.inputFill,
                    child: Icon(Icons.person, color: AppColors.textSecondary),
                  ),
                  const SizedBox(width: 14),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Adarsh', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                      Text('1.2k pts', style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    width: 56,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.primaryNavy,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.credit_card, color: Colors.white, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ...options.map((option) => _buildOptionTile(context, option)),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _connectPill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.accentYellow.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text('Connect',
          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.primaryNavy)),
    );
  }

  Widget _buildOptionTile(BuildContext context, _ProfileOption option) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            SizedBox(
              width: 32,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(option.icon, color: AppColors.textPrimary, size: 22),
                  if (option.showBadge)
                    Positioned(
                      right: -1,
                      top: -1,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(color: AppColors.accentRed, shape: BoxShape.circle),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: Text(option.label,
                  style: const TextStyle(fontSize: 14.5, color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
            ),
            if (option.trailing != null) ...[
              option.trailing!,
              const SizedBox(width: 8),
            ],
            const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
