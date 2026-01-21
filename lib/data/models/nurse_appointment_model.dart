class NurseAppointment {
  final String? nurseId;
  final String? nurseName;
  final String? serviceType; // "homeCare" | "followUp" | "specialty"
  final String? date;
  final String? time;
  final String?
      status; // "scheduled" | "inProgress" | "completed" | "cancelled"
  final String? statusLabel;

  NurseAppointment({
    this.nurseId,
    this.nurseName,
    this.serviceType,
    this.date,
    this.time,
    this.status,
    this.statusLabel,
  });

  factory NurseAppointment.fromJson(Map<String, dynamic> json) {
    return NurseAppointment(
      nurseId: json['nurseId'],
      nurseName: json['nurseName'],
      serviceType: json['serviceType'],
      date: json['date'],
      time: json['time'],
      status: json['status'],
      statusLabel: json['statusLabel'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nurseId': nurseId,
      'nurseName': nurseName,
      'serviceType': serviceType,
      'date': date,
      'time': time,
      'status': status,
      'statusLabel': statusLabel,
    };
  }
}
