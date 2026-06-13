import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com/products';

  Future<List<Product>> fetchProducts({int skip = 0, int limit = 10}) async {
    final response = await http.get(
      Uri.parse('$baseUrl?limit=$limit&skip=$skip'),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['products'] as List)
          .map((p) => Product.fromJson(p))
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<List<Product>> searchProducts(String query) async {
    final response = await http.get(
      Uri.parse('$baseUrl/search?q=$query'),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['products'] as List)
          .map((p) => Product.fromJson(p))
          .toList();
    } else {
      throw Exception('Search failed');
    }
  }

  Future<List<Product>> fetchByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$baseUrl/category/$category'),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['products'] as List)
          .map((p) => Product.fromJson(p))
          .toList();
    } else {
      throw Exception('Category fetch failed');
    }
  }

  // ✅ NEW - Fetch single product by ID
  Future<Product?> fetchProductById(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/$id'),
    );
    if (response.statusCode == 200) {
      return Product.fromJson(json.decode(response.body));
    }
    return null;
  }
}