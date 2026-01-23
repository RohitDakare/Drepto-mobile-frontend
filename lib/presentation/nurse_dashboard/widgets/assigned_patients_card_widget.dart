import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Assigned patients card widget with swipeable actions
class AssignedPatientsCardWidget extends StatefulWidget {
  const AssignedPatientsCardWidget({super.key});

  @override
  State<AssignedPatientsCardWidget> createState() =>
      _AssignedPatientsCardWidgetState();
}

class _AssignedPatientsCardWidgetState
    extends State<AssignedPatientsCardWidget> {
  // TODO: Fetch assigned patients from a service
  final List<Map<String, dynamic>> _assignedPatients = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchAssignedPatients();
  }

  Future<void> _fetchAssignedPatients() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        // _assignedPatients.addAll([
        //   {
        //     "id": 1,
        //     "name": "Robert Johnson",
        //     "roomNumber": "302-B",
        //     "careLevel": "High",
        //     "lastUpdate": "15 min ago",
        //     "condition": "Post-operative monitoring",
        //     "vitalSigns": "Stable",
        //   },
        //   {
        //     "id": 2,
        //     "name": "Emily Davis",
        //     "roomNumber": "405-A",
        //     "careLevel": "Medium",
        //     "lastUpdate": "30 min ago",
        //     "condition": "Wound care required",
        //     "vitalSigns": "Normal",
        //   },
        // ]);
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Assigned Patients',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(onPressed: () {}, child: const Text('View All')),
            ],
          ),
          SizedBox(height: 1.h),
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else if (_assignedPatients.isEmpty)
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 4.h),
                child: Text(
                  'No patients assigned.',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _assignedPatients.length,
              separatorBuilder: (context, index) => SizedBox(height: 2.h),
              itemBuilder: (context, index) {
                final patient = _assignedPatients[index];
                return _buildPatientCard(patient, theme);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildPatientCard(Map<String, dynamic> patient, ThemeData theme) {
    Color careLevelColor;
    switch (patient["careLevel"]) {
      case "High":
        careLevelColor = Colors.red;
        break;
      case "Medium":
        careLevelColor = Colors.orange;
        break;
      case "Low":
        careLevelColor = Colors.green;
        break;
      default:
        careLevelColor = theme.colorScheme.onSurfaceVariant;
    }

    return Slidable(
      key: ValueKey(patient["id"]),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (context) {},
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: theme.colorScheme.onPrimary,
            icon: Icons.edit,
            label: 'Update\nStatus',
          ),
          SlidableAction(
            onPressed: (context) {},
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            icon: Icons.note_add,
            label: 'Add\nNotes',
          ),
          SlidableAction(
            onPressed: (context) {},
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            icon: Icons.medical_services,
            label: 'Request\nDoctor',
          ),
        ],
      ),
      child: Card(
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
                  Expanded(
                    child: Text(
                      patient["name"],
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
                      color: careLevelColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      patient["careLevel"],
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: careLevelColor,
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
                    'Room ${patient["roomNumber"]}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  CustomIconWidget(
                    iconName: 'access_time',
                    color: theme.colorScheme.onSurfaceVariant,
                    size: 16,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    patient["lastUpdate"],
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 0.5.h),
              Text(
                patient["condition"],
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 0.5.h),
              Row(
                children: [
                  CustomIconWidget(
                    iconName: 'favorite',
                    color: Colors.red,
                    size: 16,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Vitals: ${patient["vitalSigns"]}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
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
                        'Update',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
