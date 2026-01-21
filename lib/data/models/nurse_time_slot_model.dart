class NurseTimeSlot {
  final String? nurseId;
  final String? serviceType; // "homeCare" | "followUp" | "specialty"
  final String? time;
  final String? date;
  final bool? isAvailable;

  NurseTimeSlot({
    this.nurseId,
    this.serviceType,
    this.time,
    this.date,
    this.isAvailable,
  });

  factory NurseTimeSlot.fromJson(Map<String, dynamic> json) {
    return NurseTimeSlot(
      nurseId: json['nurseId'],
      serviceType: json['serviceType'],
      time: json['time'],
      date: json['date'],
      isAvailable: json['isAvailable'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nurseId': nurseId,
      'serviceType': serviceType,
      'time': time,
      'date': date,
      'isAvailable': isAvailable,
    };
  }
}
