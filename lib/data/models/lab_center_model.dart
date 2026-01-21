class LabCenter {
  final String? id;
  final String? name;
  final String? location;
  final double? rating;
  final List<String>? categories;
  final String? nextAvailable;

  LabCenter({
    this.id,
    this.name,
    this.location,
    this.rating,
    this.categories,
    this.nextAvailable,
  });

  factory LabCenter.fromJson(Map<String, dynamic> json) {
    return LabCenter(
      id: json['id'],
      name: json['name'],
      location: json['location'],
      rating: json['rating']?.toDouble(),
      categories: json['categories'] != null
          ? List<String>.from(json['categories'])
          : null,
      nextAvailable: json['nextAvailable'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'rating': rating,
      'categories': categories,
      'nextAvailable': nextAvailable,
    };
  }
}
