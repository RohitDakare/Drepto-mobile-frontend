class Nurse {
  final String? firstName;
  final String? lastName;
  final int? mobileNumber;
  final String? gender;
  final String? licenseNumber;
  final String? role;
  final String? specification;
  final String? availability;
  final bool? isAvailable;
  final int? experienceYears;
  final String? password;
  final List<String>? serviceTypes;

  Nurse({
    this.firstName,
    this.lastName,
    this.mobileNumber,
    this.gender,
    this.licenseNumber,
    this.role,
    this.specification,
    this.availability,
    this.isAvailable,
    this.experienceYears,
    this.password,
    this.serviceTypes,
  });

  factory Nurse.fromJson(Map<String, dynamic> json) {
    return Nurse(
      firstName: json['firstName'],
      lastName: json['lastName'],
      mobileNumber: json['mobileNumber'],
      gender: json['gender'],
      licenseNumber: json['licenseNumber'],
      role: json['role'],
      specification: json['specification'],
      availability: json['availiability'], // Note: API says 'availiability'
      isAvailable: json['isAvailable'],
      experienceYears: json['experienceYears'],
      password: json['password'],
      serviceTypes: json['serviceTypes'] != null
          ? List<String>.from(json['serviceTypes'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'mobileNumber': mobileNumber,
      'gender': gender,
      'licenseNumber': licenseNumber,
      'role': role,
      'specification': specification,
      'availiability': availability,
      'isAvailable': isAvailable,
      'experienceYears': experienceYears,
      'password': password,
      'serviceTypes': serviceTypes,
    };
  }
}
