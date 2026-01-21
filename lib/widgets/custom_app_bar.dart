import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom app bar widget for healthcare application
/// Implements Clinical Minimalism design with consistent styling
///
/// Features:
/// - Customizable title and actions
/// - Optional leading widget
/// - Healthcare-appropriate styling
/// - Consistent elevation and shadows
///
/// Usage:
/// ```dart
/// CustomAppBar(
///   title: 'Patient Dashboard',
///   actions: [
///     IconButton(
///       icon: Icon(Icons.notifications_outlined),
///       onPressed: () {},
///     ),
///   ],
/// )
/// ```
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// App bar title text
  final String title;

  /// Optional leading widget (back button, menu, etc.)
  final Widget? leading;

  /// Optional action widgets
  final List<Widget>? actions;

  /// Whether to center the title
  final bool centerTitle;

  /// Optional background color override
  final Color? backgroundColor;

  /// Optional elevation override
  final double? elevation;

  const CustomAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.centerTitle = true,
    this.backgroundColor,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      title: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.15,
        ),
      ),
      leading: leading,
      actions: actions,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? theme.appBarTheme.backgroundColor,
      elevation: elevation ?? theme.appBarTheme.elevation,
      foregroundColor: theme.appBarTheme.foregroundColor,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
