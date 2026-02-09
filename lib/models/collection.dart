import 'product.dart';

/// Collection model representing a group of products
/// Collections can be expanded/collapsed in the UI
class Collection {
  final String id;
  final String title;
  final List<Product> products;
  bool isExpanded;

  Collection({
    required this.id,
    required this.title,
    required this.products,
    this.isExpanded = false,
  });

  // Factory constructor to create a Collection from JSON
  factory Collection.fromJson(Map<String, dynamic> json) {
    var productsList = json['products'] as List;
    List<Product> products = productsList.map((p) => Product.fromJson(p)).toList();

    return Collection(
      id: json['id'] as String,
      title: json['title'] as String,
      products: products,
      isExpanded: json['isExpanded'] as bool? ?? false,
    );
  }

  // Convert Collection to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'products': products.map((p) => p.toJson()).toList(),
      'isExpanded': isExpanded,
    };
  }

  // Helper method to get remaining products count
  int getRemainingCount(int visibleCount) {
    return products.length > visibleCount ? products.length - visibleCount : 0;
  }
}
