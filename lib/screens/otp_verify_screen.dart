import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_colors.dart';
import '../providers/auth_provider.dart';
import '../widgets/primary_button.dart';
import '../routes/app_routes.dart';

/// The three different contexts this same OTP screen can be used in.
enum VerifyType { email, phone, passwordReset }

/// Everything the OTP screen needs from whoever navigated to it.
/// Passed in via `Navigator.pushNamed(routeName, arguments: OtpVerifyArgs(...))`.
class OtpVerifyArgs {
  final VerifyType verifyType;
  final String maskedDestination; // e.g. "j***@gmail.com" or "+33 6** ** ** 12"

  const OtpVerifyArgs({
    required this.verifyType,
    required this.maskedDestination,
  });
}

/// One reusable 4-digit OTP entry screen. The exact same widget is used
/// for email verification, phone verification, and password reset —
/// only the [args.verifyType] changes what happens next.
class OtpVerifyScreen extends StatefulWidget {
  final OtpVerifyArgs args;

  const OtpVerifyScreen({super.key, required this.args});

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  // One controller + focus node per digit box.
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  Timer? _resendTimer;
  int _secondsLeft = 30;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startResendCountdown();
  }

  void _startResendCountdown() {
    _canResend = false;
    _secondsLeft = 30;
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft == 0) {
        timer.cancel();
        setState(() => _canResend = true);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    _resendTimer?.cancel();
    super.dispose();
  }

  String get _subtitle {
    switch (widget.args.verifyType) {
      case VerifyType.email:
      case VerifyType.passwordReset:
        return 'OTP sent to your email\n${widget.args.maskedDestination}';
      case VerifyType.phone:
        return 'OTP sent to your phone number\n${widget.args.maskedDestination}';
    }
  }

  bool get _isComplete => _controllers.every((c) => c.text.trim().isNotEmpty);

  void _onDigitChanged(int index, String value) {
    if (value.isNotEmpty && index < 3) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    setState(() {}); // refresh so the Verify button enables/disables correctly
  }

  void _onResendTap() {
    if (!_canResend) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Code resent')),
    );
    _startResendCountdown();
  }

  void _onVerifyPressed() {
    // Mock check: any 4 digits entered counts as valid.
    if (!_isComplete) return;

    switch (widget.args.verifyType) {
      case VerifyType.email:
        // After verifying email, move on to phone verification.
        Navigator.of(context).pushNamed(
          AppRoutes.otpVerify,
          arguments: OtpVerifyArgs(
            verifyType: VerifyType.phone,
            maskedDestination: _maskedPhoneFromProvider(context),
          ),
        );
        break;
      case VerifyType.phone:
        // Both email + phone verified — the user is now fully signed up.
        context.read<AuthProvider>().logIn();
        Navigator.of(context).pushNamedAndRemoveUntil(
          AppRoutes.homeDashboard,
          (route) => false,
        );
        break;
      case VerifyType.passwordReset:
        Navigator.of(context).pushNamed(AppRoutes.changePassword);
        break;
    }
  }

  String _maskedPhoneFromProvider(BuildContext context) {
    final phone = context.read<AuthProvider>().currentUserPhone;
    if (phone.length < 4) return '+33 ******';
    final lastTwo = phone.substring(phone.length - 2);
    return '+33 ****$lastTwo';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerLeft,
                ),
                const SizedBox(height: 4),
                const Text(
                  'Verify',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _subtitle,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 14, height: 1.4),
                ),
                const SizedBox(height: 32),
                // The 4 digit-entry boxes.
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(4, (index) {
                    return SizedBox(
                      width: 64,
                      height: 64,
                      child: TextField(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                        decoration: InputDecoration(
                          counterText: '',
                          filled: true,
                          fillColor: AppColors.inputFill,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: AppColors.primaryNavy, width: 1.5),
                          ),
                        ),
                        onChanged: (value) => _onDigitChanged(index, value),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: _onResendTap,
                  child: Text(
                    _canResend ? 'Resend OTP' : 'Resend OTP in ${_secondsLeft}s',
                    style: TextStyle(
                      color: _canResend ? AppColors.primaryNavy : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13.5,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  label: 'Verify',
                  onPressed: _isComplete ? _onVerifyPressed : null,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
