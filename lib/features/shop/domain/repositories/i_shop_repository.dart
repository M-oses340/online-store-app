import '../entities/product.dart';

abstract class IShopRepository {

  Future<List<Product>> getProducts();

// Future tip: You can add methods for specific product details here
// Future<Product> getProductDetails(String id);
}