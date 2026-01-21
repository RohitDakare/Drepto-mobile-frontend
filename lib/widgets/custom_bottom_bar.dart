import 'package:flutter/material.dart';

/// Custom bottom navigation bar widget for healthcare application
/// Implements role-adaptive navigation with thumb-zone prioritization
///
/// Features:
/// - Role-based navigation items
/// - Platform-native styling
/// - Thumb-zone optimized layout
/// - Healthcare-appropriate iconography
///
/// Usage:
/// ```dart
/// CustomBottomBar(
///   currentIndex: _currentIndex,
///   onTap: (index) {
///     setState(() => _currentIndex = index);
///   },
/// )
/// ```
class CustomBottomBar extends StatelessWidget {
  /// Current selected index
  final int currentIndex;

  /// Callback when navigation item is tapped
  final Function(int) onTap;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      elevation: 8.0,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          activeIcon: Icon(Icons.dashboard),
          label: 'Dashboard',
          tooltip: 'View your dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_today_outlined),
          activeIcon: Icon(Icons.calendar_today),
          label: 'Schedule',
          tooltip: 'Manage appointments',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_outlined),
          activeIcon: Icon(Icons.shopping_bag),
          label: 'Shop',
          tooltip: 'Browse medical products',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
          tooltip: 'Account settings',
        ),
      ],
    );
  }
}
