import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../../core/app_export.dart';
import '../../../../widgets/custom_icon_widget.dart';

class NurseTasksTab extends StatefulWidget {
  const NurseTasksTab({super.key});

  @override
  State<NurseTasksTab> createState() => _NurseTasksTabState();
}

class _NurseTasksTabState extends State<NurseTasksTab> {
  // TODO: Fetch tasks from a service
  final List<Map<String, String>> _tasks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchTasks();
  }

  Future<void> _fetchTasks() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        // _tasks.addAll([
        //   {
        //     "patientName": "John Doe",
        //     "room": "302",
        //     "task": "Administer Medication",
        //     "time": "10:00 AM",
        //     "priority": "urgent"
        //   },
        //   {
        //     "patientName": "Jane Smith",
        //     "room": "304",
        //     "task": "Check Vitals",
        //     "time": "10:30 AM",
        //     "priority": "scheduled"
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

    if (_tasks.isEmpty) {
      return Center(
        child: Text(
          'No tasks found.',
          style: theme.textTheme.bodyMedium,
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.all(4.w),
      itemCount: _tasks.length,
      separatorBuilder: (context, index) => SizedBox(height: 2.h),
      itemBuilder: (context, index) {
        final task = _tasks[index];
        Color priorityColor =
            task["priority"] == "urgent" ? Colors.red : Colors.orange;

        return Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: priorityColor, width: 2),
          ),
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      task["patientName"]!,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 3.w, vertical: 0.5.h),
                      decoration: BoxDecoration(
                        color: priorityColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        task["priority"]!.toUpperCase(),
                        style: theme.textTheme.labelSmall?.copyWith(
                            color: priorityColor, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Row(
                  children: [
                    CustomIconWidget(
                        iconName: 'room',
                        color: theme.colorScheme.onSurfaceVariant,
                        size: 16),
                    SizedBox(width: 2.w),
                    Text('Room ${task["room"]}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant)),
                  ],
                ),
                SizedBox(height: 0.5.h),
                Row(
                  children: [
                    CustomIconWidget(
                        iconName: 'medical_services',
                        color: theme.colorScheme.onSurfaceVariant,
                        size: 16),
                    SizedBox(width: 2.w),
                    Text(task["task"]!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
