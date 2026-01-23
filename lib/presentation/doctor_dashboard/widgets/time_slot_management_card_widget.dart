import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Time slot management card widget for quick availability updates
class TimeSlotManagementCardWidget extends StatefulWidget {
  const TimeSlotManagementCardWidget({super.key});

  @override
  State<TimeSlotManagementCardWidget> createState() =>
      _TimeSlotManagementCardWidgetState();
}

class _TimeSlotManagementCardWidgetState
    extends State<TimeSlotManagementCardWidget> {
  // TODO: Fetch time slots from a service
  final Map<String, bool> timeSlots = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchTimeSlots();
  }

  Future<void> _fetchTimeSlots() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        // In a real app, you would fetch this from an API
        timeSlots.addAll({
          "Morning (9:00 AM - 12:00 PM)": true,
          "Afternoon (1:00 PM - 5:00 PM)": true,
          "Evening (5:00 PM - 8:00 PM)": false,
        });
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Availability Management',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                CustomIconWidget(
                  iconName: 'schedule',
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
              ],
            ),
            SizedBox(height: 2.h),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: timeSlots.length,
                separatorBuilder: (context, index) => SizedBox(height: 1.h),
                itemBuilder: (context, index) {
                  final entry = timeSlots.entries.elementAt(index);
                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 3.w,
                      vertical: 1.5.h,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: entry.value
                            ? theme.colorScheme.primary.withValues(alpha: 0.3)
                            : theme.colorScheme.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(2.w),
                          decoration: BoxDecoration(
                            color: entry.value
                                ? theme.colorScheme.primary
                                    .withValues(alpha: 0.1)
                                : theme.colorScheme.onSurfaceVariant.withValues(
                                    alpha: 0.1,
                                  ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: CustomIconWidget(
                            iconName: entry.value ? 'check_circle' : 'cancel',
                            color: entry.value
                                ? theme.colorScheme.primary
                                : theme.colorScheme.onSurfaceVariant,
                            size: 24,
                          ),
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                entry.key.split(' (')[0],
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 0.5.h),
                              Text(
                                entry.key.split(' (')[1].replaceAll(')', ''),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: entry.value,
                          onChanged: (value) {
                            setState(() {
                              timeSlots[entry.key] = value;
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  value
                                      ? '${entry.key.split(' (')[0]} availability enabled'
                                      : '${entry.key.split(' (')[0]} availability disabled',
                                ),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            SizedBox(height: 2.h),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text(
                        'Custom Time Slot',
                        style: theme.textTheme.titleLarge,
                      ),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Add a custom time slot to your availability',
                            style: theme.textTheme.bodyMedium,
                          ),
                          SizedBox(height: 2.h),
                          ElevatedButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Add Time Slot'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                icon: CustomIconWidget(
                  iconName: 'add',
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
                label: const Text('Add Custom Time Slot'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
