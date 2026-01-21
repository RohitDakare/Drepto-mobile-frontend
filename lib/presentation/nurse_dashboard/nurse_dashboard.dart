import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/assigned_patients_card_widget.dart';
import './widgets/header_info_widget.dart';
import './widgets/quick_actions_widget.dart';
import './widgets/today_appointments_card_widget.dart';

/// Nurse Dashboard screen for task management and appointment coordination
/// Implements tab bar navigation with Dashboard, Tasks, Schedule, Profile tabs
class NurseDashboard extends StatefulWidget {
  const NurseDashboard({super.key});

  @override
  State<NurseDashboard> createState() => _NurseDashboardState();
}

class _NurseDashboardState extends State<NurseDashboard>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedTabIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Nurse Dashboard',
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
        centerTitle: true,
        backgroundColor: theme.colorScheme.primary,
        elevation: 2,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: theme.colorScheme.onPrimary,
          labelColor: theme.colorScheme.onPrimary,
          unselectedLabelColor: theme.colorScheme.onPrimary.withValues(
            alpha: 0.6,
          ),
          tabs: [
            Tab(
              icon: CustomIconWidget(
                iconName: 'dashboard',
                color: _selectedTabIndex == 0
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onPrimary.withValues(alpha: 0.6),
                size: 20,
              ),
              text: 'Dashboard',
            ),
            Tab(
              icon: CustomIconWidget(
                iconName: 'task_alt',
                color: _selectedTabIndex == 1
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onPrimary.withValues(alpha: 0.6),
                size: 20,
              ),
              text: 'Tasks',
            ),
            Tab(
              icon: CustomIconWidget(
                iconName: 'calendar_today',
                color: _selectedTabIndex == 2
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onPrimary.withValues(alpha: 0.6),
                size: 20,
              ),
              text: 'Schedule',
            ),
            Tab(
              icon: CustomIconWidget(
                iconName: 'person',
                color: _selectedTabIndex == 3
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onPrimary.withValues(alpha: 0.6),
                size: 20,
              ),
              text: 'Profile',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDashboardTab(theme),
          _buildTasksTab(theme),
          _buildScheduleTab(theme),
          _buildProfileTab(theme),
        ],
      ),
      floatingActionButton: _selectedTabIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () {
                _showQuickTaskDialog(context);
              },
              icon: CustomIconWidget(
                iconName: 'add',
                color: theme.colorScheme.onPrimary,
                size: 24,
              ),
              label: Text(
                'Quick Task',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),
              backgroundColor: theme.colorScheme.primary,
            )
          : null,
    );
  }

  Widget _buildDashboardTab(ThemeData theme) {
    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderInfoWidget(),
            SizedBox(height: 2.h),
            QuickActionsWidget(),
            SizedBox(height: 2.h),
            AssignedPatientsCardWidget(),
            SizedBox(height: 2.h),
            TodayAppointmentsCardWidget(),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }

  Widget _buildTasksTab(ThemeData theme) {
    final List<Map<String, dynamic>> allTasks = [
      {
        "id": 1,
        "patientName": "Robert Johnson",
        "roomNumber": "302-B",
        "taskType": "Medication Administration",
        "priority": "urgent",
        "time": "09:30 AM",
        "duration": "15 min",
        "supplies": ["Insulin pen", "Alcohol swabs", "Glucose meter"],
        "status": "pending",
        "notes": "Check blood sugar before administration",
      },
      {
        "id": 2,
        "patientName": "Emily Davis",
        "roomNumber": "405-A",
        "taskType": "Wound Care",
        "priority": "scheduled",
        "time": "10:00 AM",
        "duration": "30 min",
        "supplies": ["Sterile gauze", "Saline solution", "Medical tape"],
        "status": "pending",
        "notes": "Post-surgical wound check",
      },
      {
        "id": 3,
        "patientName": "Michael Brown",
        "roomNumber": "201-C",
        "taskType": "Vital Signs Check",
        "priority": "completed",
        "time": "08:00 AM",
        "duration": "10 min",
        "supplies": ["BP monitor", "Thermometer", "Pulse oximeter"],
        "status": "completed",
        "notes": "All vitals within normal range",
      },
      {
        "id": 4,
        "patientName": "Sarah Wilson",
        "roomNumber": "308-D",
        "taskType": "Patient Education",
        "priority": "scheduled",
        "time": "02:00 PM",
        "duration": "45 min",
        "supplies": ["Educational materials", "Demonstration kit"],
        "status": "pending",
        "notes": "Diabetes management education session",
      },
      {
        "id": 5,
        "patientName": "James Martinez",
        "roomNumber": "410-B",
        "taskType": "IV Medication",
        "priority": "urgent",
        "time": "11:00 AM",
        "duration": "20 min",
        "supplies": ["IV bag", "IV tubing", "Alcohol prep pads"],
        "status": "pending",
        "notes": "Antibiotic infusion - monitor for reactions",
      },
    ];

    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
      },
      child: ListView.separated(
        padding: EdgeInsets.all(4.w),
        itemCount: allTasks.length,
        separatorBuilder: (context, index) => SizedBox(height: 2.h),
        itemBuilder: (context, index) {
          final task = allTasks[index];
          return _buildTaskCard(task, theme);
        },
      ),
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> task, ThemeData theme) {
    Color priorityColor;
    switch (task["priority"]) {
      case "urgent":
        priorityColor = Colors.red;
        break;
      case "scheduled":
        priorityColor = Colors.orange;
        break;
      case "completed":
        priorityColor = Colors.green;
        break;
      default:
        priorityColor = theme.colorScheme.onSurfaceVariant;
    }

    return GestureDetector(
      onLongPress: () {
        _showTaskDetailsDialog(context, task);
      },
      child: Card(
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
                  Expanded(
                    child: Text(
                      task["patientName"],
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 3.w,
                      vertical: 0.5.h,
                    ),
                    decoration: BoxDecoration(
                      color: priorityColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      task["priority"].toString().toUpperCase(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: priorityColor,
                        fontWeight: FontWeight.w600,
                      ),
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
                    size: 16,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Room ${task["roomNumber"]}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 0.5.h),
              Row(
                children: [
                  CustomIconWidget(
                    iconName: 'medical_services',
                    color: theme.colorScheme.onSurfaceVariant,
                    size: 16,
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      task["taskType"],
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'access_time',
                        color: theme.colorScheme.primary,
                        size: 16,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        task["time"],
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'timer',
                        color: theme.colorScheme.onSurfaceVariant,
                        size: 16,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        task["duration"],
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (task["status"] != "completed") ...[
                SizedBox(height: 1.h),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: theme.colorScheme.primary),
                          padding: EdgeInsets.symmetric(vertical: 1.h),
                        ),
                        child: Text(
                          'View Details',
                          style: theme.textTheme.labelMedium,
                        ),
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 1.h),
                        ),
                        child: Text(
                          'Complete',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScheduleTab(ThemeData theme) {
    final List<Map<String, dynamic>> scheduleData = [
      {
        "time": "08:00 AM",
        "type": "Shift Start",
        "description": "Morning shift begins",
        "icon": "work",
      },
      {
        "time": "09:30 AM",
        "type": "Medication Round",
        "description": "Morning medication administration",
        "icon": "medication",
      },
      {
        "time": "11:00 AM",
        "type": "Patient Assessment",
        "description": "Routine patient check-ups",
        "icon": "assignment",
      },
      {
        "time": "12:30 PM",
        "type": "Break",
        "description": "Lunch break",
        "icon": "restaurant",
      },
      {
        "time": "02:00 PM",
        "type": "Wound Care",
        "description": "Post-surgical wound dressing",
        "icon": "healing",
      },
      {
        "time": "04:00 PM",
        "type": "Shift End",
        "description": "Evening shift handover",
        "icon": "exit_to_app",
      },
    ];

    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
      },
      child: ListView.separated(
        padding: EdgeInsets.all(4.w),
        itemCount: scheduleData.length,
        separatorBuilder: (context, index) => SizedBox(height: 2.h),
        itemBuilder: (context, index) {
          final schedule = scheduleData[index];
          return Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CustomIconWidget(
                  iconName: schedule["icon"],
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
              ),
              title: Text(
                schedule["type"],
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 0.5.h),
                  Text(
                    schedule["description"],
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    schedule["time"],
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
      ),
    );
  }

  Widget _buildProfileTab(ThemeData theme) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        children: [
          SizedBox(height: 2.h),
          CircleAvatar(
            radius: 50,
            backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
            child: CustomIconWidget(
              iconName: 'person',
              color: theme.colorScheme.primary,
              size: 60,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Jennifer Martinez, RN',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            'Emergency Department',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 3.h),
          _buildProfileOption(
            theme,
            'edit',
            'Edit Profile',
            'Update your personal information',
          ),
          _buildProfileOption(
            theme,
            'schedule',
            'My Schedule',
            'View and manage your shifts',
          ),
          _buildProfileOption(
            theme,
            'notifications',
            'Notifications',
            'Manage notification preferences',
          ),
          _buildProfileOption(
            theme,
            'settings',
            'Settings',
            'App settings and preferences',
          ),
          _buildProfileOption(
            theme,
            'help',
            'Help & Support',
            'Get help and contact support',
          ),
          SizedBox(height: 2.h),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.of(
                  context,
                  rootNavigator: true,
                ).pushNamed('/onboarding-flow');
              },
              icon: CustomIconWidget(
                iconName: 'logout',
                color: Colors.red,
                size: 20,
              ),
              label: Text(
                'Logout',
                style: theme.textTheme.labelLarge?.copyWith(color: Colors.red),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
                padding: EdgeInsets.symmetric(vertical: 1.5.h),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileOption(
    ThemeData theme,
    String icon,
    String title,
    String subtitle,
  ) {
    return Card(
      elevation: 1,
      margin: EdgeInsets.only(bottom: 2.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: icon,
            color: theme.colorScheme.primary,
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        trailing: CustomIconWidget(
          iconName: 'chevron_right',
          color: theme.colorScheme.onSurfaceVariant,
          size: 24,
        ),
        onTap: () {},
      ),
    );
  }

  void _showQuickTaskDialog(BuildContext context) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Quick Task', style: theme.textTheme.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: CustomIconWidget(
                iconName: 'add_circle',
                color: theme.colorScheme.primary,
                size: 24,
              ),
              title: Text('Add New Task'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'update',
                color: theme.colorScheme.primary,
                size: 24,
              ),
              title: Text('Update Status'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showTaskDetailsDialog(BuildContext context, Map<String, dynamic> task) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Task Details', style: theme.textTheme.titleLarge),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Patient: ${task["patientName"]}',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.h),
              Text('Room: ${task["roomNumber"]}'),
              Text('Task: ${task["taskType"]}'),
              Text('Time: ${task["time"]}'),
              Text('Duration: ${task["duration"]}'),
              SizedBox(height: 1.h),
              Text(
                'Required Supplies:',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              ...(task["supplies"] as List).map((supply) => Text('• $supply')),
              SizedBox(height: 1.h),
              Text(
                'Notes:',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(task["notes"]),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }
}
