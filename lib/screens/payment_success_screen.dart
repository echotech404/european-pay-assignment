import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// The two visual variants seen in the design:
/// - [plain]: simple white background, just a checkmark + "Payment Successful!"
/// - [withPoints]: pink background, checkmark, "+25 points earned", and
///   transaction details (ID / time / date).
enum PaymentSuccessStyle { plain, withPoints }

class PaymentSuccessArgs {
  final PaymentSuccessStyle style;
  final String transactionId;
  final String time;
  final String date;
  final int pointsEarned;

  const PaymentSuccessArgs({
    required this.style,
    this.transactionId = 'TXN-84213',
    this.time = '10:42 AM',
    this.date = '19 Jul 2026',
    this.pointsEarned = 25,
  });
}

class PaymentSuccessScreen extends StatelessWidget {
  final PaymentSuccessArgs args;

  const PaymentSuccessScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    final bool withPoints = args.style == PaymentSuccessStyle.withPoints;

    return Scaffold(
      backgroundColor: withPoints ? AppColors.accentPink : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Checkmark inside a circle, matching both design variants.
              Container(
                width: 96,
                height: 96,
                decoration: const BoxDecoration(
                  color: AppColors.primaryNavy,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 48),
              ),
              const SizedBox(height: 24),
              const Text(
                'Payment Successful!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              if (withPoints) ...[
                const SizedBox(height: 10),
                Text(
                  '+${args.pointsEarned} points earned',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accentGreen,
                  ),
                ),
                const SizedBox(height: 28),
                _detailRow('Transaction ID', args.transactionId),
                _detailRow('Time', args.time),
                _detailRow('Date', args.date),
              ],
              const SizedBox(height: 40),
              TextButton(
                onPressed: () {
                  // Pops the QR scan + success screens off the stack,
                  // landing back on the main tab shell.
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: const Text(
                  'Back to Home',
                  style: TextStyle(color: AppColors.primaryNavy, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          Text(value, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
