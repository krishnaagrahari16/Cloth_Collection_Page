/// Product model representing individual clothing items
/// Each product has an image URL and optional details
class Product {
  final String id;
  final String imageUrl;
  final String? name;
  final double? price;

  Product({
    required this.id,
    required this.imageUrl,
    this.name,
    this.price,
  });

  // Factory constructor to create a Product from JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      imageUrl: json['imageUrl'] as String,
      name: json['name'] as String?,
      price: json['price'] as double?,
    );
  }

  // Convert Product to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'imageUrl': imageUrl,
      'name': name,
      'price': price,
    };
  }
}
