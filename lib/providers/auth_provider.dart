import 'package:flutter/material.dart';

/// A simple Provider (ChangeNotifier) that holds fake/mock auth state
/// for the whole app. There's no real backend here — this class just
/// remembers things in memory while the app is running, so different
/// screens can read/update the same values.
///
/// Any widget that needs this data wraps itself with:
///   context.watch<AuthProvider>()   -> rebuilds when data changes
///   context.read<AuthProvider>()    -> just call a method, no rebuild
class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _selectedLanguage = 'English';
  String _currentUserEmail = '';
  String _currentUserPhone = '';

  bool get isLoggedIn => _isLoggedIn;
  String get selectedLanguage => _selectedLanguage;
  String get currentUserEmail => _currentUserEmail;
  String get currentUserPhone => _currentUserPhone;

  /// Called from the Language Select screen when the user taps a language.
  void setLanguage(String language) {
    _selectedLanguage = language;
    notifyListeners(); // tells any listening widgets to rebuild
  }

  /// Called on successful (mock) sign up / sign in.
  void setUserEmail(String email) {
    _currentUserEmail = email;
    notifyListeners();
  }

  void setUserPhone(String phone) {
    _currentUserPhone = phone;
    notifyListeners();
  }

  /// Marks the user as logged in — called after the final OTP step
  /// or after a successful mock sign-in.
  void logIn() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logOut() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
