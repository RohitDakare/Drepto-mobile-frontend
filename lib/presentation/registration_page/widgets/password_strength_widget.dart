import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../theme/app_theme.dart';

/// Password strength indicator widget
/// Shows visual feedback for password security level
class PasswordStrengthWidget extends StatelessWidget {
  final String password;

  const PasswordStrengthWidget({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final strength = _calculatePasswordStrength(password);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: strength >= 1
                      ? _getStrengthColor(strength, theme)
                      : theme.colorScheme.outline.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            SizedBox(width: 1.w),
            Expanded(
              child: Container(
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: strength >= 2
                      ? _getStrengthColor(strength, theme)
                      : theme.colorScheme.outline.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            SizedBox(width: 1.w),
            Expanded(
              child: Container(
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: strength >= 3
                      ? _getStrengthColor(strength, theme)
                      : theme.colorScheme.outline.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            SizedBox(width: 1.w),
            Expanded(
              child: Container(
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: strength >= 4
                      ? _getStrengthColor(strength, theme)
                      : theme.colorScheme.outline.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        Text(
          _getStrengthText(strength),
          style: theme.textTheme.bodySmall?.copyWith(
            color: _getStrengthColor(strength, theme),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  int _calculatePasswordStrength(String password) {
    if (password.isEmpty) return 0;

    int strength = 0;

    if (password.length >= 8) strength++;
    if (password.contains(RegExp(r'[A-Z]'))) strength++;
    if (password.contains(RegExp(r'[0-9]'))) strength++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength++;

    return strength;
  }

  Color _getStrengthColor(int strength, ThemeData theme) {
    switch (strength) {
      case 1:
        return AppTheme.errorLight;
      case 2:
        return AppTheme.warningLight;
      case 3:
        return Colors.orange;
      case 4:
        return AppTheme.successLight;
      default:
        return theme.colorScheme.outline;
    }
  }

  String _getStrengthText(int strength) {
    switch (strength) {
      case 1:
        return 'Weak password';
      case 2:
        return 'Fair password';
      case 3:
        return 'Good password';
      case 4:
        return 'Strong password';
      default:
        return 'Enter password';
    }
  }
}
