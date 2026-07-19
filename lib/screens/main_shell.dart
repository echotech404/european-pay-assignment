import 'package:flutter/material.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import 'home_screen.dart';
import 'qr_scan_screen.dart';
import 'statistics_screen.dart';
import 'profile_screen.dart';

/// Hosts the 4 main tabs (Home, Scan, Statistics, Profile) behind one
/// shared bottom navigation bar, using an IndexedStack so switching
/// tabs doesn't lose each tab's scroll position / state.
///
/// This is what `AppRoutes.homeDashboard` now points to — it's the
/// screen the user lands on after signing in or finishing sign-up.
class MainShell extends StatefulWidget {
  /// Optional starting tab index (e.g. passed when a sub-screen wants
  /// to return the user to a specific tab instead of always Home).
  final int initialIndex;

  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex = widget.initialIndex;

  static const List<Widget> _tabs = [
    HomeScreen(),
    QrScanScreen(),
    StatisticsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _tabs),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
