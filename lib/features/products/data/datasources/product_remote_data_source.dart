import '../../../../core/network/dio_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final DioClient dioClient;

  ProductRemoteDataSource({required this.dioClient});

  Future<List<ProductModel>> getProducts({
    required int limit,
    required int skip,
  }) async {
    final response = await dioClient.dio.get(
      ApiConstants.products,
    queryParameters:{
        'limit': limit,
        'skip': skip,
    },
    );

    final List<dynamic> productsJson = response.data['products'];

    return productsJson.map((product) {
      return ProductModel.fromJson(
        product as Map<String, dynamic>,
      );
    }).toList();
  }

Future<List<ProductModel>> searchProducts(String query) async {
final response = await dioClient.dio.get(
'${ApiConstants.products}/search',
queryParameters: {
'q': query,
},
);
final List<dynamic> productsJson = response.data['products'];

return productsJson.map((product) {
  return ProductModel.fromJson(
    product as Map<String, dynamic>,
  );
}).toList();
}

Future<List<String>> getCategories() async {
  final response = await dioClient.dio.get(
    '${ApiConstants.products}/category-list',
  );

  return List<String>.from(response.data);
}


Future<List<ProductModel>> getProductsByCategory(
    String category) async {
  final response = await dioClient.dio.get(
    '${ApiConstants.products}/category/$category',
  );

  final List<dynamic> productsJson = response.data['products'];

  return productsJson.map((product) {
    return ProductModel.fromJson(
      product as Map<String, dynamic>,
    );
  }).toList();
}
}


