class Doctor {
  final String? id;
  final String? name;
  final String? specialization;
  final int? experienceYears;
  final double? rating;
  final String? nextAvailable;

  Doctor({
    this.id,
    this.name,
    this.specialization,
    this.experienceYears,
    this.rating,
    this.nextAvailable,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'],
      name: json['name'],
      specialization: json['specialization'],
      experienceYears: json['experienceYears'],
      rating: json['rating']?.toDouble(),
      nextAvailable: json['nextAvailable'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialization': specialization,
      'experienceYears': experienceYears,
      'rating': rating,
      'nextAvailable': nextAvailable,
    };
  }
}
