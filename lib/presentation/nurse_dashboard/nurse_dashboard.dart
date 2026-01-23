import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/assigned_patients_card_widget.dart';
import './widgets/header_info_widget.dart';
import './widgets/quick_actions_widget.dart';
import './widgets/today_appointments_card_widget.dart';
import './tabs/tasks_tab.dart';
import './tabs/schedule_tab.dart';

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
    return const NurseTasksTab();
  }

  Widget _buildScheduleTab(ThemeData theme) {
    return const NurseScheduleTab();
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
            'Loading...',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            'Loading...',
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
}
