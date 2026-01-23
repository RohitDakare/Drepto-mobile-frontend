import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/auth_provider.dart';
import '../../theme/app_colors.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: AppColors.primary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Navigate to manage medicines
              },
              child: const Text('Manage Medicines'),
            ),
            ElevatedButton(
              onPressed: () {
                // Navigate to manage lab tests
              },
              child: const Text('Manage Lab Tests'),
            ),
            ElevatedButton(
              onPressed: () {
                // Navigate to view transactions
              },
              child: const Text('View Transactions'),
            ),
          ],
        ),
      ),
    );
  }
}