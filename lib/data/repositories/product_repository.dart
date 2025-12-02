import '../datasources/product_remote_data_source.dart';
import '../models/product_model.dart';

class ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepository({required this.remoteDataSource});

  Future<List<ProductModel>> getProducts() async {
    return await remoteDataSource.getProducts();
  }

  Future<List<String>> getCategories() async {
    return await remoteDataSource.getCategories();
  }

  Future<List<ProductModel>> getProductsByCategory(String category) async {
    return await remoteDataSource.getProductsByCategory(category);
  }
}
