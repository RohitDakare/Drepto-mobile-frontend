enum HealthRecordType {
  prescription,
  labReport,
  medicalCertificate,
  xray,
  scan,
  vaccination,
  other,
}

extension HealthRecordTypeExtension on HealthRecordType {
  String get displayName {
    switch (this) {
      case HealthRecordType.prescription:
        return 'Prescription';
      case HealthRecordType.labReport:
        return 'Lab Report';
      case HealthRecordType.medicalCertificate:
        return 'Medical Certificate';
      case HealthRecordType.xray:
        return 'X-Ray';
      case HealthRecordType.scan:
        return 'Scan';
      case HealthRecordType.vaccination:
        return 'Vaccination';
      case HealthRecordType.other:
        return 'Other';
    }
  }

  String get value {
    return toString().split('.').last;
  }

  static HealthRecordType fromString(String type) {
    switch (type.toLowerCase()) {
      case 'prescription':
        return HealthRecordType.prescription;
      case 'labreport':
      case 'lab_report':
        return HealthRecordType.labReport;
      case 'medicalcertificate':
      case 'medical_certificate':
        return HealthRecordType.medicalCertificate;
      case 'xray':
      case 'x-ray':
        return HealthRecordType.xray;
      case 'scan':
        return HealthRecordType.scan;
      case 'vaccination':
        return HealthRecordType.vaccination;
      default:
        return HealthRecordType.other;
    }
  }
}

class HealthRecord {
  final String? id;
  final String userId;
  final HealthRecordType type;
  final String title;
  final String? description;
  final String? fileUrl;
  final String? doctorName;
  final String? hospitalName;
  final DateTime? recordDate;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Map<String, dynamic>? metadata;

  HealthRecord({
    this.id,
    required this.userId,
    required this.type,
    required this.title,
    this.description,
    this.fileUrl,
    this.doctorName,
    this.hospitalName,
    this.recordDate,
    this.createdAt,
    this.updatedAt,
    this.metadata,
  });

  factory HealthRecord.fromJson(Map<String, dynamic> json) {
    return HealthRecord(
      id: json['_id'] ?? json['id'],
      userId: json['userId'] ?? '',
      type: json['type'] != null
          ? HealthRecordTypeExtension.fromString(json['type'])
          : HealthRecordType.other,
      title: json['title'] ?? '',
      description: json['description'],
      fileUrl: json['fileUrl'],
      doctorName: json['doctorName'],
      hospitalName: json['hospitalName'],
      recordDate: json['recordDate'] != null
          ? DateTime.parse(json['recordDate'])
          : null,
      createdAt:
          json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) '_id': id,
      'userId': userId,
      'type': type.value,
      'title': title,
      if (description != null) 'description': description,
      if (fileUrl != null) 'fileUrl': fileUrl,
      if (doctorName != null) 'doctorName': doctorName,
      if (hospitalName != null) 'hospitalName': hospitalName,
      if (recordDate != null) 'recordDate': recordDate!.toIso8601String(),
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
      if (metadata != null) 'metadata': metadata,
    };
  }

  HealthRecord copyWith({
    String? id,
    String? userId,
    HealthRecordType? type,
    String? title,
    String? description,
    String? fileUrl,
    String? doctorName,
    String? hospitalName,
    DateTime? recordDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) {
    return HealthRecord(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      fileUrl: fileUrl ?? this.fileUrl,
      doctorName: doctorName ?? this.doctorName,
      hospitalName: hospitalName ?? this.hospitalName,
      recordDate: recordDate ?? this.recordDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      metadata: metadata ?? this.metadata,
    );
  }
}
