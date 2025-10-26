class Product {
  final String id;
  final String name;
  final String category;
  final int price;
  final String color;
  final String description;
  final String imagePath;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.color,
    required this.description,
    required this.imagePath,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      price: json['price'] ?? 0,
      color: json['color'] ?? '',
      description: json['description'] ?? '',
      imagePath: json['imagePath'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'color': color,
      'description': description,
      'imagePath': imagePath,
    };
  }

  // Copy with method untuk update data
  Product copyWith({
    String? id,
    String? name,
    String? category,
    int? price,
    String? color,
    String? description,
    String? imagePath,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      color: color ?? this.color,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, category: $category, price: $price)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}