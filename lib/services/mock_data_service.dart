import '../models/collection.dart';
import '../models/product.dart';

/// Mock data service to provide sample collections
/// In a real app, this would fetch from an API
class MockDataService {
  /// Returns a list of sample collections with placeholder images
  static List<Collection> getCollections() {
    return List.generate(6, (index) {
      final collectionNumber = index + 1;
      return Collection(
        id: 'collection_$collectionNumber',
        title: 'Collection $collectionNumber',
        products: _generateProducts(collectionNumber),
      );
    });
  }

  /// Generates products for a collection
  /// Uses actual product images from assets/images/
  static List<Product> _generateProducts(int collectionNumber) {
    // Different number of products per collection to show variety
    final productCounts = [6, 5, 5, 4, 7, 3];
    final count = productCounts[collectionNumber - 1];

    // Product images organized by collection (category)
    final assetImages = [
      // Collection 1: Hoodies
      [
        'assets/images/Hoodie-1.jpg',
        'assets/images/Hoodie-22.jpg',
        'assets/images/Hoodie-3.jpg',
        'assets/images/Hoodie-4.jpg',
        'assets/images/Hoodie-5.jpg',
        'assets/images/Hoodie-6.jpg',
      ],
      // Collection 2: T-shirts
      [
        'assets/images/T-shirt-1.jpg',
        'assets/images/T-shirt-2.jpg',
        'assets/images/T-shirt-3.jpg',
        'assets/images/Shirts-1.jpg',
        'assets/images/Shirts-2.jpg',
      ],
      // Collection 3: Shirts
      [
        'assets/images/Shirts-3.jpg',
        'assets/images/Shirts-4.jpg',
        'assets/images/Shirts-5.jpg',
        'assets/images/Jacket-1.jpg',
        'assets/images/Jacket-2.jpg',
      ],
      // Collection 4: Jackets
      [
        'assets/images/Jacket-3.jpg',
        'assets/images/Jacket-4.jpg',
        'assets/images/Jeans-1.jpg',
        'assets/images/Jeans-2.jpg',
      ],
      // Collection 5: Jeans
      [
        'assets/images/Jeans-3.jpg',
        'assets/images/Jeans-4.jpg',
        'assets/images/Jeans-5.jpg',
        'assets/images/Sweaters-1.jpg',
        'assets/images/Sweaters-2.jpg',
        'assets/images/Sweaters-3.jpg',
        'assets/images/Sweaters-4.jpg',
      ],
      // Collection 6: Sweaters
      [
        'assets/images/Sweaters-5.jpg',
        'assets/images/Sweaters-6.jpg',
        'assets/images/Sweaters-7.jpg',
      ],
    ];

    final collectionAssets = assetImages[collectionNumber - 1];

    return List.generate(count, (index) {
      final productNumber = index + 1;
      final assetPath = collectionAssets[index % collectionAssets.length];
      
      return Product(
        id: 'product_${collectionNumber}_$productNumber',
        imageUrl: assetPath,
        name: 'Product $productNumber',
        price: 29.99 + (index * 10),
      );
    });
  }
}
