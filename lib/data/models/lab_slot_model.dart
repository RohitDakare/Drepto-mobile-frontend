class LabSlot {
  final String? id;
  final String? labId;
  final String? time;
  final String? date;
  final bool? isAvailable;

  LabSlot({
    this.id,
    this.labId,
    this.time,
    this.date,
    this.isAvailable,
  });

  factory LabSlot.fromJson(Map<String, dynamic> json) {
    return LabSlot(
      id: json['id'],
      labId: json['labId'],
      time: json['time'],
      date: json['date'],
      isAvailable: json['isAvailable'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'labId': labId,
      'time': time,
      'date': date,
      'isAvailable': isAvailable,
    };
  }
}
