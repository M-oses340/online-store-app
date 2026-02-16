import '../../domain/entities/product.dart';
import '../../domain/repositories/i_shop_repository.dart';
import '../datasources/shop_remote_datasource.dart';

class ShopRepositoryImpl implements IShopRepository {
  final IShopRemoteDataSource remoteDataSource;

  ShopRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Product>> getProducts() async {
    try {
      // In the future, you can add local caching logic here
      final productModels = await remoteDataSource.getProducts();
      return productModels; // Dart allows this because ProductModel extends Product
    } catch (e) {
      // Re-throw or map to a custom Failure class
      throw Exception("Repository Error: $e");
    }
  }
}