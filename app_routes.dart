import 'package:flutter/material.dart';
import '../screens/auth/splash_screen.dart';
import '../screens/auth/onboarding_screen.dart';
import '../screens/auth/language_select_screen.dart';
import '../screens/auth/sign_up_screen.dart';
import '../screens/auth/sign_in_screen.dart';
import '../screens/auth/forgot_password_screen.dart';
import '../screens/auth/otp_verify_screen.dart';
import '../screens/auth/change_password_screen.dart';
import '../screens/home_dashboard.dart';

/// All route names live here as constants so you never have to type a
/// raw string like '/signUp' anywhere else in the app (typos in route
/// names are a very common bug for beginners).
class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String languageSelect = '/languageSelect';
  static const String signUp = '/signUp';
  static const String signIn = '/signIn';
  static const String forgotPassword = '/forgotPassword';
  static const String otpVerify = '/otpVerify';
  static const String changePassword = '/changePassword';
  static const String homeDashboard = '/homeDashboard';

  /// MaterialApp calls this every time Navigator.pushNamed(...) is used.
  /// We use onGenerateRoute (instead of a plain `routes: {}` map) because
  /// the OTP screen needs an `arguments` object passed in
  /// (which verifyType it should use, and the masked email/phone to show).
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      case languageSelect:
        return MaterialPageRoute(builder: (_) => const LanguageSelectScreen());

      case signUp:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());

      case signIn:
        return MaterialPageRoute(builder: (_) => const SignInScreen());

      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      case otpVerify:
        // `settings.arguments` holds whatever was passed into
        // Navigator.pushNamed(AppRoutes.otpVerify, arguments: ...).
        final args = settings.arguments as OtpVerifyArgs;
        return MaterialPageRoute(builder: (_) => OtpVerifyScreen(args: args));

      case changePassword:
        return MaterialPageRoute(builder: (_) => const ChangePasswordScreen());

      case homeDashboard:
        return MaterialPageRoute(builder: (_) => const HomeDashboard());

      default:
        // Fallback screen shown if a route name doesn't match anything
        // above — helpful for catching typos while developing.
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
