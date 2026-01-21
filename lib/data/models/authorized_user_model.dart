class AuthorizedUser {
  final String? firstName;
  final String? lastName;
  final String? gender;
  final String? role;
  final int? mobileNumber;
  final String? roleTitle;
  final String? password;

  AuthorizedUser({
    this.firstName,
    this.lastName,
    this.gender,
    this.role,
    this.mobileNumber,
    this.roleTitle,
    this.password,
  });

  factory AuthorizedUser.fromJson(Map<String, dynamic> json) {
    return AuthorizedUser(
      firstName: json['firstName'],
      lastName: json['lastName'],
      gender: json['gender'],
      role: json['role'],
      mobileNumber: json['mobileNumber'],
      roleTitle: json['roleTitle'],
      password: json['password'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'gender': gender,
      'role': role,
      'mobileNumber': mobileNumber,
      'roleTitle': roleTitle,
      'password': password,
    };
  }
}
