import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com';

  Future<Map<String, dynamic>> fetchProducts({
    int skip = 0,
    int limit = 30,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products?limit=$limit&skip=$skip'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<Product> products = (data['products'] as List)
            .map((productJson) => Product.fromJson(productJson))
            .toList();

        return {
          'products': products,
          'total': data['total'],
          'skip': data['skip'],
          'limit': data['limit'],
        };
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }
}
