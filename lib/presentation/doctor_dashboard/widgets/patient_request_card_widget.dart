import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Patient request card widget displaying new appointment requests
class PatientRequestCardWidget extends StatefulWidget {
  const PatientRequestCardWidget({super.key});

  @override
  State<PatientRequestCardWidget> createState() =>
      _PatientRequestCardWidgetState();
}

class _PatientRequestCardWidgetState extends State<PatientRequestCardWidget> {
  final List<Map<String, dynamic>> requests = [
    {
      "id": 1,
      "patientName": "Emily Thompson",
      "patientImage":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1b032f6ab-1763294605043.png",
      "semanticLabel":
          "Professional headshot of a woman with blonde hair wearing a green sweater",
      "requestType": "New Consultation",
      "preferredDate": "Jan 22, 2026",
      "preferredTime": "02:00 PM",
      "reason": "Irregular heartbeat and fatigue",
    },
    {
      "id": 2,
      "patientName": "David Martinez",
      "patientImage":
          "https://img.rocket.new/generatedImages/rocket_gen_img_1dd403be1-1763296623392.png",
      "semanticLabel":
          "Professional headshot of a man with dark hair and beard wearing a black shirt",
      "requestType": "Follow-up",
      "preferredDate": "Jan 23, 2026",
      "preferredTime": "10:30 AM",
      "reason": "Blood pressure monitoring",
    },
  ];

  void _handleAccept(Map<String, dynamic> request) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Appointment accepted for ${request["patientName"]}'),
        backgroundColor: const Color(0xFF2D7A2D),
      ),
    );
    setState(() {
      requests.removeWhere((r) => r["id"] == request["id"]);
    });
  }

  void _handleDecline(Map<String, dynamic> request) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Appointment declined for ${request["patientName"]}'),
        backgroundColor: const Color(0xFFDC2626),
      ),
    );
    setState(() {
      requests.removeWhere((r) => r["id"] == request["id"]);
    });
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
                  'Patient Requests',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${requests.length} New',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            requests.isEmpty
                ? Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 3.h),
                      child: Column(
                        children: [
                          CustomIconWidget(
                            iconName: 'check_circle_outline',
                            color: theme.colorScheme.primary,
                            size: 48,
                          ),
                          SizedBox(height: 1.h),
                          Text(
                            'No pending requests',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: requests.length,
                    separatorBuilder: (context, index) => SizedBox(height: 1.h),
                    itemBuilder: (context, index) {
                      final request = requests[index];
                      return Container(
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: theme.colorScheme.outline
                                .withValues(alpha: 0.2),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 15.w,
                                  height: 15.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: theme.colorScheme.primary,
                                      width: 2,
                                    ),
                                  ),
                                  child: ClipOval(
                                    child: CustomImageWidget(
                                      imageUrl:
                                          request["patientImage"] as String,
                                      width: 15.w,
                                      height: 15.w,
                                      fit: BoxFit.cover,
                                      semanticLabel:
                                          request["semanticLabel"] as String,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 3.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        request["patientName"] as String,
                                        style: theme.textTheme.titleMedium
                                            ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 0.5.h),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 2.w, vertical: 0.5.h),
                                        decoration: BoxDecoration(
                                          color: theme.colorScheme.primary
                                              .withValues(alpha: 0.1),
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          request["requestType"] as String,
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                            color: theme.colorScheme.primary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 1.h),
                            Row(
                              children: [
                                CustomIconWidget(
                                  iconName: 'calendar_today',
                                  color: theme.colorScheme.onSurfaceVariant,
                                  size: 16,
                                ),
                                SizedBox(width: 1.w),
                                Text(
                                  '${request["preferredDate"]} at ${request["preferredTime"]}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 0.5.h),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomIconWidget(
                                  iconName: 'medical_services',
                                  color: theme.colorScheme.onSurfaceVariant,
                                  size: 16,
                                ),
                                SizedBox(width: 1.w),
                                Expanded(
                                  child: Text(
                                    request["reason"] as String,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 1.h),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () => _handleAccept(request),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF2D7A2D),
                                      foregroundColor: Colors.white,
                                      padding:
                                          EdgeInsets.symmetric(vertical: 1.5.h),
                                    ),
                                    child: const Text('Accept'),
                                  ),
                                ),
                                SizedBox(width: 2.w),
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () => _handleDecline(request),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: const Color(0xFFDC2626),
                                      side: const BorderSide(
                                          color: Color(0xFFDC2626)),
                                      padding:
                                          EdgeInsets.symmetric(vertical: 1.5.h),
                                    ),
                                    child: const Text('Decline'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}

