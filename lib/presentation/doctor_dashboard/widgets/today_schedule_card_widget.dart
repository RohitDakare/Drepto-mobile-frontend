import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Today's schedule card widget showing chronological appointment list
class TodayScheduleCardWidget extends StatefulWidget {
  const TodayScheduleCardWidget({super.key});

  @override
  State<TodayScheduleCardWidget> createState() =>
      _TodayScheduleCardWidgetState();
}

class _TodayScheduleCardWidgetState extends State<TodayScheduleCardWidget> {
  final List<Map<String, dynamic>> appointments = [
    {
      "id": 1,
      "patientName": "John Anderson",
      "patientImage":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "semanticLabel":
          "Professional headshot of a man with short brown hair wearing a blue shirt",
      "appointmentType": "Consultation",
      "chiefComplaint": "Chest pain and shortness of breath",
      "time": "09:00 AM",
      "duration": "30 min",
      "typeColor": 0xFF2E7D8F,
    },
    {
      "id": 2,
      "patientName": "Maria Garcia",
      "patientImage":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "semanticLabel":
          "Professional headshot of a woman with long dark hair wearing a white blouse",
      "appointmentType": "Follow-up",
      "chiefComplaint": "Post-surgery checkup",
      "time": "10:00 AM",
      "duration": "20 min",
      "typeColor": 0xFF4A9BAE,
    },
    {
      "id": 3,
      "patientName": "Robert Chen",
      "patientImage":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "semanticLabel":
          "Professional headshot of a man with black hair and glasses wearing a gray suit",
      "appointmentType": "Emergency",
      "chiefComplaint": "Severe chest pain",
      "time": "11:30 AM",
      "duration": "45 min",
      "typeColor": 0xFFDC2626,
    },
  ];

  void _showAppointmentDetails(Map<String, dynamic> appointment) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final theme = Theme.of(context);
        return Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 12.w,
                  height: 0.5.h,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurfaceVariant.withValues(
                      alpha: 0.3,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  Container(
                    width: 20.w,
                    height: 20.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: theme.colorScheme.primary,
                        width: 2,
                      ),
                    ),
                    child: ClipOval(
                      child: CustomImageWidget(
                        imageUrl: appointment["patientImage"] as String,
                        width: 20.w,
                        height: 20.w,
                        fit: BoxFit.cover,
                        semanticLabel: appointment["semanticLabel"] as String,
                      ),
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appointment["patientName"] as String,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          appointment["appointmentType"] as String,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Color(appointment["typeColor"] as int),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              _buildDetailRow(
                theme,
                'schedule',
                'Time',
                '${appointment["time"]} (${appointment["duration"]})',
              ),
              _buildDetailRow(
                theme,
                'medical_services',
                'Chief Complaint',
                appointment["chiefComplaint"] as String,
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('View Records'),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(
    ThemeData theme,
    String iconName,
    String label,
    String value,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: 1.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomIconWidget(
            iconName: iconName,
            color: theme.colorScheme.primary,
            size: 20,
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  value,
                  style: theme.textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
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
                  'Today\'s Schedule',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                CustomIconWidget(
                  iconName: 'calendar_today',
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
              ],
            ),
            SizedBox(height: 2.h),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: appointments.length,
              separatorBuilder: (context, index) => SizedBox(height: 1.h),
              itemBuilder: (context, index) {
                final appointment = appointments[index];
                return Slidable(
                  key: ValueKey(appointment["id"]),
                  endActionPane: ActionPane(
                    motion: const ScrollMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (context) {},
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        icon: Icons.play_arrow,
                        label: 'Start',
                      ),
                      SlidableAction(
                        onPressed: (context) {},
                        backgroundColor: const Color(0xFFD97706),
                        foregroundColor: Colors.white,
                        icon: Icons.schedule,
                        label: 'Reschedule',
                      ),
                      SlidableAction(
                        onPressed: (context) {},
                        backgroundColor: const Color(0xFF2D7A2D),
                        foregroundColor: Colors.white,
                        icon: Icons.note_add,
                        label: 'Notes',
                      ),
                    ],
                  ),
                  child: InkWell(
                    onTap: () => _showAppointmentDetails(appointment),
                    onLongPress: () => _showAppointmentDetails(appointment),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Color(
                            appointment["typeColor"] as int,
                          ).withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 15.w,
                            height: 15.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Color(appointment["typeColor"] as int),
                                width: 2,
                              ),
                            ),
                            child: ClipOval(
                              child: CustomImageWidget(
                                imageUrl: appointment["patientImage"] as String,
                                width: 15.w,
                                height: 15.w,
                                fit: BoxFit.cover,
                                semanticLabel:
                                    appointment["semanticLabel"] as String,
                              ),
                            ),
                          ),
                          SizedBox(width: 3.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  appointment["patientName"] as String,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                SizedBox(height: 0.5.h),
                                Text(
                                  appointment["chiefComplaint"] as String,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                                SizedBox(height: 0.5.h),
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 2.w,
                                        vertical: 0.5.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(
                                          appointment["typeColor"] as int,
                                        ).withValues(alpha: 0.1),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        appointment["appointmentType"]
                                            as String,
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                              color: Color(
                                                appointment["typeColor"] as int,
                                              ),
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                    ),
                                    SizedBox(width: 2.w),
                                    CustomIconWidget(
                                      iconName: 'schedule',
                                      color: theme.colorScheme.onSurfaceVariant,
                                      size: 14,
                                    ),
                                    SizedBox(width: 1.w),
                                    Text(
                                      '${appointment["time"]} (${appointment["duration"]})',
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(
                                            color: theme
                                                .colorScheme
                                                .onSurfaceVariant,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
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
