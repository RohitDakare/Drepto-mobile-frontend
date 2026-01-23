import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../../core/app_export.dart';
import '../../../../widgets/custom_icon_widget.dart';

class DoctorScheduleTab extends StatefulWidget {
  const DoctorScheduleTab({super.key});

  @override
  State<DoctorScheduleTab> createState() => _DoctorScheduleTabState();
}

class _DoctorScheduleTabState extends State<DoctorScheduleTab> {
  // TODO: Fetch time slots from a service
  final Map<String, bool> timeSlots = {};
  bool _isLoading = true;
  // TODO: Fetch appointments from a service
  final List<Map<String, String>> _appointments = [];

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        timeSlots.addAll({
          "Morning (9:00 AM - 12:00 PM)": true,
          "Afternoon (1:00 PM - 5:00 PM)": true,
          "Evening (5:00 PM - 8:00 PM)": false,
        });

        // _appointments.addAll([
        //   {'name': 'John Doe', 'time': '10:30 AM', 'type': 'Follow-up'},
        //   {'name': 'Alice Smith', 'time': '02:15 PM', 'type': 'Consultation'},
        // ]);

        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Manage Availability',
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w600),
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
                return SwitchListTile(
                  title: Text(entry.key.split(' (')[0],
                      style: theme.textTheme.titleMedium),
                  subtitle: Text(entry.key.split(' (')[1].replaceAll(')', '')),
                  value: entry.value,
                  onChanged: (val) {
                    setState(() => timeSlots[entry.key] = val);
                  },
                  secondary: CustomIconWidget(
                    iconName: 'schedule',
                    color: theme.colorScheme.primary,
                    size: 24,
                  ),
                );
              },
            ),
          SizedBox(height: 4.h),
          Text(
            'Upcoming Appointments',
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 2.h),
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else if (_appointments.isEmpty)
            Center(
              child: Text(
                'No upcoming appointments.',
                style: theme.textTheme.bodyMedium,
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _appointments.length,
              separatorBuilder: (context, index) => SizedBox(height: 1.h),
              itemBuilder: (context, index) {
                final appointment = _appointments[index];
                return _buildAppointmentCard(
                  theme,
                  appointment['name']!,
                  appointment['time']!,
                  appointment['type']!,
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildAppointmentCard(
      ThemeData theme, String name, String time, String type) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
          child:
              Text(name[0], style: TextStyle(color: theme.colorScheme.primary)),
        ),
        title: Text(name, style: theme.textTheme.titleMedium),
        subtitle: Text(type),
        trailing: Text(
          time,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
