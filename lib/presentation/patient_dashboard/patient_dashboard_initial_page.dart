import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/appointment_card_widget.dart';
import './widgets/health_metrics_card_widget.dart';
import './widgets/quick_action_button_widget.dart';
import './widgets/recent_orders_card_widget.dart';

class PatientDashboardInitialPage extends StatefulWidget {
  const PatientDashboardInitialPage({super.key});

  @override
  State<PatientDashboardInitialPage> createState() =>
      _PatientDashboardInitialPageState();
}

class _PatientDashboardInitialPageState
    extends State<PatientDashboardInitialPage> {
  bool _isLoading = false;

  final Map<String, dynamic> _patientData = {
    "name": "Sarah Johnson",
    "healthStatus": "Good",
    "lastCheckup": "2026-01-15",
    "upcomingAppointment": {
      "doctor": "Dr. Michael Chen",
      "specialty": "Cardiologist",
      "date": "2026-01-25",
      "time": "10:30 AM",
      "type": "Follow-up",
      "location": "Drepto Medical Center - Building A, Room 302",
      "avatar":
          "https://img.rocket.new/generatedImages/rocket_gen_img_126a6b0dc-1763300720152.png",
      "semanticLabel":
          "Professional headshot of Dr. Michael Chen, an Asian male doctor with short black hair wearing a white medical coat and stethoscope"
    },
    "recentOrders": [
      {
        "orderId": "ORD-2026-001234",
        "productName": "Blood Pressure Monitor",
        "orderDate": "2026-01-18",
        "status": "Delivered",
        "trackingNumber": "TRK789456123",
        "amount": "\$89.99",
        "image":
            "https://img.rocket.new/generatedImages/rocket_gen_img_151f568de-1765498306834.png",
        "semanticLabel":
            "Digital blood pressure monitor with white cuff and LCD display showing measurement readings"
      },
      {
        "orderId": "ORD-2026-001189",
        "productName": "Vitamin D3 Supplements",
        "orderDate": "2026-01-12",
        "status": "In Transit",
        "trackingNumber": "TRK789456098",
        "amount": "\$24.99",
        "image":
            "https://img.rocket.new/generatedImages/rocket_gen_img_19a0102e8-1767179305861.png",
        "semanticLabel":
            "White bottle of vitamin D3 supplement capsules with yellow label on light background"
      }
    ],
    "healthMetrics": {
      "heartRate": "72 bpm",
      "bloodPressure": "120/80",
      "steps": "8,542",
      "lastUpdated": "2026-01-21 06:00 AM"
    }
  };

  Future<void> _refreshDashboard() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return RefreshIndicator(
      onRefresh: _refreshDashboard,
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            snap: true,
            elevation: 0,
            backgroundColor: theme.colorScheme.primary,
            expandedHeight: 16.h,
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined,
                    color: Colors.white),
                onPressed: () => Navigator.of(context, rootNavigator: true)
                    .pushNamed(AppRoutes.notifications),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      theme.colorScheme.primary,
                      theme.colorScheme.primaryContainer,
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Welcome back,',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onPrimary
                              .withValues(alpha: 0.8),
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        _patientData["name"] as String,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: theme.colorScheme.onPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 3.w, vertical: 0.5.h),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.onPrimary
                              .withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CustomIconWidget(
                              iconName: 'favorite',
                              color: theme.colorScheme.onPrimary,
                              size: 16,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              'Health Status: ${_patientData["healthStatus"]}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                if (_isLoading)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: CircularProgressIndicator(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  )
                else ...[
                  _patientData["upcomingAppointment"] != null
                      ? AppointmentCardWidget(
                          appointmentData: _patientData["upcomingAppointment"]
                              as Map<String, dynamic>,
                          onReschedule: () {
                            Navigator.of(context, rootNavigator: true)
                                .pushNamed(AppRoutes.doctorAppointment);
                          },
                          onCancel: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    const Text('Cancel appointment feature'),
                                backgroundColor: theme.colorScheme.error,
                              ),
                            );
                          },
                        )
                      : _buildEmptyAppointmentCard(theme),
                  SizedBox(height: 2.h),
                  HealthMetricsCardWidget(
                    metricsData:
                        _patientData["healthMetrics"] as Map<String, dynamic>,
                  ),
                  SizedBox(height: 2.h),
                  RecentOrdersCardWidget(
                    orders: _patientData["recentOrders"] as List<dynamic>,
                    onViewAll: () {
                      Navigator.of(context, rootNavigator: true)
                          .pushNamed('/guest-store-page');
                    },
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Quick Actions',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.5.h),
                  // Row 1: Doctor & Pharmacy
                  Row(
                    children: [
                      Expanded(
                        child: QuickActionButtonWidget(
                          icon: 'calendar_today',
                          label: 'Doctor Appointment',
                          color: theme.colorScheme.primary,
                          onTap: () {
                            Navigator.of(context, rootNavigator: true)
                                .pushNamed(AppRoutes.doctorAppointment);
                          },
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: QuickActionButtonWidget(
                          icon: 'shopping_bag',
                          label: 'Drepto Pharmacy',
                          color: theme.colorScheme.secondary,
                          onTap: () {
                            Navigator.of(context, rootNavigator: true)
                                .pushNamed(AppRoutes.pharmacy);
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  // Row 2: Lab & Nurse
                  Row(
                    children: [
                      Expanded(
                        child: QuickActionButtonWidget(
                          icon: 'science',
                          label: 'Lab Tests',
                          color: Colors.purple,
                          onTap: () {
                            Navigator.of(context, rootNavigator: true)
                                .pushNamed(AppRoutes.bookLabTest);
                          },
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: QuickActionButtonWidget(
                          icon: 'medical_services',
                          label: 'Nurse Visit',
                          color: theme.colorScheme.tertiary,
                          onTap: () {
                            Navigator.of(context, rootNavigator: true)
                                .pushNamed(AppRoutes.nurseAppointment);
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  // Row 3: Ambulance & Records
                  Row(
                    children: [
                      Expanded(
                        child: QuickActionButtonWidget(
                          icon: 'emergency',
                          label: 'Ambulance',
                          color: Colors.red,
                          onTap: () {
                            Navigator.of(context, rootNavigator: true)
                                .pushNamed(AppRoutes.ambulance);
                          },
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: QuickActionButtonWidget(
                          icon: 'folder_open',
                          label: 'My Records',
                          color: Colors.indigo,
                          onTap: () {
                            // Ideally switch to Records tab
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text(
                                      'Use bottom navigation for Records')),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  // Row 4: About & Contact
                  Row(
                    children: [
                      Expanded(
                        child: QuickActionButtonWidget(
                          icon: 'info',
                          label: 'About Us',
                          color: Colors.blue,
                          onTap: () {
                            Navigator.of(context, rootNavigator: true)
                                .pushNamed('/about-us');
                          },
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: QuickActionButtonWidget(
                          icon: 'mail',
                          label: 'Contact Us',
                          color: Colors.orange,
                          onTap: () {
                            Navigator.of(context, rootNavigator: true)
                                .pushNamed('/contact-us');
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyAppointmentCard(ThemeData theme) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          CustomIconWidget(
            iconName: 'event_available',
            color: theme.colorScheme.primary.withValues(alpha: 0.5),
            size: 48,
          ),
          SizedBox(height: 2.h),
          Text(
            'No Upcoming Appointments',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Book your next appointment to stay on top of your health',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 2.h),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context, rootNavigator: true)
                  .pushNamed(AppRoutes.doctorAppointment);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
            ),
            child: const Text('Book Appointment'),
          ),
        ],
      ),
    );
  }
}
