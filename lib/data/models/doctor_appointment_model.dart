class DoctorAppointment {
  final String? id;
  final String? doctorId;
  final String? doctorName;
  final String? specialization;
  final String? date;
  final String? time;
  final String? status; // "upcoming" | "past"
  final String? reminderText;

  DoctorAppointment({
    this.id,
    this.doctorId,
    this.doctorName,
    this.specialization,
    this.date,
    this.time,
    this.status,
    this.reminderText,
  });

  factory DoctorAppointment.fromJson(Map<String, dynamic> json) {
    return DoctorAppointment(
      id: json['id'],
      doctorId: json['doctorId'],
      doctorName: json['doctorName'],
      specialization: json['specialization'],
      date: json['date'],
      time: json['time'],
      status: json['status'],
      reminderText: json['reminderText'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'specialization': specialization,
      'date': date,
      'time': time,
      'status': status,
      'reminderText': reminderText,
    };
  }
}
