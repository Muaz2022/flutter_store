import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/api_client.dart';
import '../../domain/entities/product.dart';
import '../models/product_model.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
}

class ProductRepositoryImpl implements ProductRepository {
  @override
  Future<List<Product>> getProducts() async {
    final data = await ApiClient.get(AppConstants.productsEndpoint);
    return (data as List)
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
