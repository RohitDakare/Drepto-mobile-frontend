class Appointment {
  final String? userId;
  final String? patientName;
  final String? address;
  final String? mobileNumber;
  final String? symptoms;
  final String? date;
  final String? time;
  final String? nurseId;
  final String? nurseName;
  final String? nurseSpecialization;
  final String? paymentMethod;
  final String? transactionId;
  final double? amount;
  final String? appointmentId;
  final String? status;

  Appointment({
    this.userId,
    this.patientName,
    this.address,
    this.mobileNumber,
    this.symptoms,
    this.date,
    this.time,
    this.nurseId,
    this.nurseName,
    this.nurseSpecialization,
    this.paymentMethod,
    this.transactionId,
    this.amount,
    this.appointmentId,
    this.status,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      userId: json['userId'],
      patientName: json['patientName'],
      address: json['address'],
      mobileNumber: json['mobileNumber'],
      symptoms: json['symptoms'],
      date: json['date'],
      time: json['time'],
      nurseId: json['nurseId'],
      nurseName: json['nurseName'],
      nurseSpecialization: json['nurseSpecialization'],
      paymentMethod: json['paymentMethod'],
      transactionId: json['transactionId'],
      amount: json['amount']?.toDouble(),
      appointmentId: json['appointmentId'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'patientName': patientName,
      'address': address,
      'mobileNumber': mobileNumber,
      'symptoms': symptoms,
      'date': date,
      'time': time,
      'nurseId': nurseId,
      'nurseName': nurseName,
      'nurseSpecialization': nurseSpecialization,
      'paymentMethod': paymentMethod,
      'transactionId': transactionId,
      'amount': amount,
      'appointmentId': appointmentId,
      'status': status,
    };
  }
}
