import 'package:flutter/material.dart';

import '../../widgets/custom_bottom_bar.dart';
import './patient_dashboard_initial_page.dart';
import './pages/orders_page.dart';
import './pages/records_page.dart';
import './pages/profile_page.dart';

class PatientDashboard extends StatefulWidget {
  const PatientDashboard({super.key});

  @override
  PatientDashboardState createState() => PatientDashboardState();
}

class PatientDashboardState extends State<PatientDashboard> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const PatientDashboardInitialPage(), // Home
    const OrdersPage(), // Orders
    const RecordsPage(), // Records
    const ProfilePage(), // Profile
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
