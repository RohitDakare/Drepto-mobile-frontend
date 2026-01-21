class DoctorTimeSlot {
  final String? id;
  final String? doctorId;
  final String? time;
  final String? date;
  final bool? isAvailable;

  DoctorTimeSlot({
    this.id,
    this.doctorId,
    this.time,
    this.date,
    this.isAvailable,
  });

  factory DoctorTimeSlot.fromJson(Map<String, dynamic> json) {
    return DoctorTimeSlot(
      id: json['id'],
      doctorId: json['doctorId'],
      time: json['time'],
      date: json['date'],
      isAvailable: json['isAvailable'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'doctorId': doctorId,
      'time': time,
      'date': date,
      'isAvailable': isAvailable,
    };
  }
}
