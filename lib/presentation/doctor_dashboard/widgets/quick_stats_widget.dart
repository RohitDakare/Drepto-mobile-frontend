import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Quick stats widget displaying key metrics for doctor dashboard
class QuickStatsWidget extends StatelessWidget {
  const QuickStatsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // TODO: Replace with actual data from a provider
    final List<Map<String, dynamic>> stats = [
      {
        "icon": "event",
        "label": "Today's Appointments",
        "value": "...",
        "color": theme.colorScheme.onPrimary,
      },
      {
        "icon": "pending_actions",
        "label": "Pending Requests",
        "value": "...",
        "color": theme.colorScheme.onPrimary,
      },
      {
        "icon": "message",
        "label": "Patient Messages",
        "value": "...",
        "color": theme.colorScheme.onPrimary,
      },
    ];

    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 1.w),
            padding: EdgeInsets.symmetric(vertical: 1.5.h, horizontal: 2.w),
            decoration: BoxDecoration(
              color: theme.colorScheme.onPrimary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                CustomIconWidget(
                  iconName: stat["icon"] as String,
                  color: stat["color"] as Color,
                  size: 28,
                ),
                SizedBox(height: 1.h),
                Text(
                  stat["value"] as String,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  stat["label"] as String,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onPrimary.withValues(alpha: 0.9),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
