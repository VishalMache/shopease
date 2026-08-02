import '../models/product_model.dart';
import '../../core/network/dio_client.dart';
import '../../core/constants/app_constants.dart';
import '../../core/exceptions/server_exception.dart';

/// Repository responsible for fetching product data from FakeStoreAPI.
class ProductRepository {
  ProductRepository({DioClient? dioClient})
      : _dioClient = dioClient ?? DioClient();

  final DioClient _dioClient;

  /// Fetches all products from the API.
  ///
  /// Returns a [List<Product>] on success.
  /// Throws [ServerException] on network or parse failure.
  Future<List<Product>> fetchProducts() async {
    try {
      final response = await _dioClient.get(AppConstants.productsEndpoint);

      if (response.data is! List) {
        throw const ServerException(
          message: 'Unexpected response format from server.',
        );
      }

      final List<dynamic> jsonList = response.data as List<dynamic>;
      return jsonList
          .map((json) => Product.fromJson(json as Map<String, dynamic>))
          .toList();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(message: 'Failed to parse products: $e');
    }
  }

  /// Fetches a single product by [id].
  Future<Product> fetchProductById(int id) async {
    try {
      final response =
          await _dioClient.get('${AppConstants.productsEndpoint}/$id');
      return Product.fromJson(response.data as Map<String, dynamic>);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(message: 'Failed to fetch product $id: $e');
    }
  }

  /// Fetches available product categories.
  Future<List<String>> fetchCategories() async {
    try {
      final response =
          await _dioClient.get('${AppConstants.productsEndpoint}/categories');
      final List<dynamic> rawList = response.data as List<dynamic>;
      return rawList.map((c) => c.toString()).toList();
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(message: 'Failed to fetch categories: $e');
    }
  }
}
