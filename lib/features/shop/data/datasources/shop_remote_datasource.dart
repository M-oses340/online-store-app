import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/product_model.dart';

abstract class IShopRemoteDataSource {
  Future<List<ProductModel>> getProducts();
}

class ShopRemoteDataSourceImpl implements IShopRemoteDataSource {
  // Use your DioClient wrapper to ensure the AuthInterceptor is active
  final DioClient dioClient;

  ShopRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      // Use dioClient.dio to execute the request with the attached Clerk JWT
      final response = await dioClient.dio.get('/products');

      if (response.statusCode == 200) {
        final List data = response.data;
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception("Server Error: ${response.statusCode}");
      }
    } on DioException catch (e) {
      // Log details for debugging connectivity (important for physical devices)
      print("RemoteDataSource Error: ${e.response?.statusCode} - ${e.message}");
      throw Exception("Network Failure: ${e.message}");
    }
  }
}