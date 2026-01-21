class User {
  final String? firstName;
  final String? lastName;
  final String? email;
  final int? age;
  final int? mobileNumber;
  final String? gender;
  final String? role;
  final String? password;

  User({
    this.firstName,
    this.lastName,
    this.email,
    this.age,
    this.mobileNumber,
    this.gender,
    this.role,
    this.password,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      age: json['age'],
      mobileNumber: json['mobileNumber'],
      gender: json['gender'],
      role: json['role'],
      password: json['password'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'age': age,
      'mobileNumber': mobileNumber,
      'gender': gender,
      'role': role,
      'password': password,
    };
  }
}
