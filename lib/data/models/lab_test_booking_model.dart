class LabTestBooking {
  final String? id;
  final String? labId;
  final String? labName;
  final String? testName;
  final String? category; // "blood" | "imaging" | "cardio" | "other"
  final String? date;
  final String? time;
  final String?
      status; // "scheduled" | "inProgress" | "completed" | "cancelled"
  final String? statusLabel;
  final bool? hasResult;
  final bool? requestAttached;

  LabTestBooking({
    this.id,
    this.labId,
    this.labName,
    this.testName,
    this.category,
    this.date,
    this.time,
    this.status,
    this.statusLabel,
    this.hasResult,
    this.requestAttached,
  });

  factory LabTestBooking.fromJson(Map<String, dynamic> json) {
    return LabTestBooking(
      id: json['id'],
      labId: json['labId'],
      labName: json['labName'],
      testName: json['testName'],
      category: json['category'],
      date: json['date'],
      time: json['time'],
      status: json['status'],
      statusLabel: json['statusLabel'],
      hasResult: json['hasResult'],
      requestAttached: json['requestAttached'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'labId': labId,
      'labName': labName,
      'testName': testName,
      'category': category,
      'date': date,
      'time': time,
      'status': status,
      'statusLabel': statusLabel,
      'hasResult': hasResult,
      'requestAttached': requestAttached,
    };
  }
}
