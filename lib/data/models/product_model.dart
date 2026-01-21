class Product {
  final String? name;
  final String? description;
  final String? detailedDescription;
  final double? price;
  final double? mrp;
  final List<String>? images;
  final String? category;
  final List<String>? ingredients;
  final List<String>? benefits;
  final List<String>? sideEffects;
  final String? developmentStory;

  Product({
    this.name,
    this.description,
    this.detailedDescription,
    this.price,
    this.mrp,
    this.images,
    this.category,
    this.ingredients,
    this.benefits,
    this.sideEffects,
    this.developmentStory,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'],
      description: json['description'],
      detailedDescription: json['detailedDescription'],
      price: json['price']?.toDouble(),
      mrp: json['mrp']?.toDouble(),
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      category: json['category'],
      ingredients: json['ingredients'] != null
          ? List<String>.from(json['ingredients'])
          : null,
      benefits:
          json['benefits'] != null ? List<String>.from(json['benefits']) : null,
      sideEffects: json['sideEffects'] != null
          ? List<String>.from(json['sideEffects'])
          : null,
      developmentStory: json['developmentStory'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'detailedDescription': detailedDescription,
      'price': price,
      'mrp': mrp,
      'images': images,
      'category': category,
      'ingredients': ingredients,
      'benefits': benefits,
      'sideEffects': sideEffects,
      'developmentStory': developmentStory,
    };
  }
}
