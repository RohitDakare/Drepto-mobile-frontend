import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../../core/app_export.dart';
import '../../../../widgets/custom_icon_widget.dart';

class NurseScheduleTab extends StatefulWidget {
  const NurseScheduleTab({super.key});

  @override
  State<NurseScheduleTab> createState() => _NurseScheduleTabState();
}

class _NurseScheduleTabState extends State<NurseScheduleTab> {
  // TODO: Fetch upcoming shifts from a service
  final List<Map<String, String>> _upcomingShifts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchUpcomingShifts();
  }

  Future<void> _fetchUpcomingShifts() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        // _upcomingShifts.addAll([
        //   {
        //     "date": "Today, Jan 22",
        //     "time": "8:00 AM - 4:00 PM",
        //     "type": "Day Shift"
        //   },
        //   {
        //     "date": "Tomorrow, Jan 23",
        //     "time": "8:00 AM - 4:00 PM",
        //     "type": "Day Shift"
        //   },
        // ]);
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_upcomingShifts.isEmpty) {
      return Center(
        child: Text(
          'No upcoming shifts.',
          style: theme.textTheme.bodyMedium,
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.all(4.w),
      itemCount: _upcomingShifts.length,
      separatorBuilder: (context, index) => SizedBox(height: 2.h),
      itemBuilder: (context, index) {
        final shift = _upcomingShifts[index];
        return Card(
          elevation: 1,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomIconWidget(
                iconName: 'calendar_today',
                color: theme.colorScheme.primary,
                size: 24,
              ),
            ),
            title: Text(
              shift["type"]!,
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 0.5.h),
                Text(shift["date"]!,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                SizedBox(height: 0.5.h),
                Text(
                  shift["time"]!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
