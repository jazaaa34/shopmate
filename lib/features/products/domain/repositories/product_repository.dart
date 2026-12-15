
import '../entities/product.dart';

abstract class ProductRepository {

  Future<List<Product>> getProducts({
    required int limit,
    required int skip,
  });


  Future<List<Product>> searchProducts(String query);


  Future<List<String>> getCategories();


  Future<List<Product>> getProductsByCategory(String category);
}
