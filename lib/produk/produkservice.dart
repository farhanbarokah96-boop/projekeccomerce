import 'dart:convert';
import 'package:http/http.dart' as http;
import 'produkmodel.dart';

class ProductService {
  static const String baseUrl =
      'http://192.168.9.50/api/products.php';

  static final http.Client _httpClient = http.Client();

  // ================= CREATE =================

  static Future<Product?> createProduct(Product product) async {
    try {
      final response = await _httpClient.post(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(product.toJson()),
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201) {
        final jsonResponse = jsonDecode(response.body);
        return Product.fromJson(
          jsonResponse['data'] ?? jsonResponse,
        );
      }

      return null;
    } catch (e) {
      print('createProduct Error: $e');
      return null;
    }
  }

  // ================= READ ALL =================

static Future<List<Product>> getAllProducts() async {
  try {
    final response = await _httpClient.get(
      Uri.parse(baseUrl),
      headers: {
        'Accept': 'application/json',
      },
    );

    print("STATUS : ${response.statusCode}");
    print("BODY   : ${response.body}");

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);

      final List products =
          jsonResponse['data'] ?? [];

      print("TOTAL DATA : ${products.length}");

      return products
          .map((e) => Product.fromJson(e))
          .toList();
    }

    return [];
  } catch (e) {
    print("ERROR getAllProducts : $e");
    return [];
  }
}

  // ================= READ BY ID =================

  static Future<Product?> getProductById(
      String id) async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl?id=$id'),
        headers: {
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        return Product.fromJson(
          jsonResponse['data'] ?? jsonResponse,
        );
      }

      return null;
    } catch (e) {
      print('getProductById Error: $e');
      return null;
    }
  }

  // ================= SEARCH =================

  static Future<List<Product>> searchProducts(
      String keyword) async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$baseUrl?search=$keyword'),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        final List products =
            jsonResponse['data'] ?? [];

        return products
            .map((e) => Product.fromJson(e))
            .toList();
      }

      return [];
    } catch (e) {
      print('searchProducts Error: $e');
      return [];
    }
  }

  // ================= CATEGORY =================

  static Future<List<Product>>
      getProductsByCategory(
    String category,
  ) async {
    try {
      final response = await _httpClient.get(
        Uri.parse(
          '$baseUrl?category=$category',
        ),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        final List products =
            jsonResponse['data'] ?? [];

        return products
            .map((e) => Product.fromJson(e))
            .toList();
      }

      return [];
    } catch (e) {
      print('getProductsByCategory Error: $e');
      return [];
    }
  }

  // ================= UPDATE =================

  static Future<Product?> updateProduct(
    String id,
    Product product,
  ) async {
    try {
      final response = await _httpClient.put(
        Uri.parse('$baseUrl?id=$id'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(product.toJson()),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        return Product.fromJson(
          jsonResponse['data'] ?? jsonResponse,
        );
      }

      return null;
    } catch (e) {
      print('updateProduct Error: $e');
      return null;
    }
  }

  // ================= UPDATE STOCK =================

  static Future<bool> updateProductStock(
    String id,
    int stock,
  ) async {
    try {
      final response = await _httpClient.patch(
        Uri.parse('$baseUrl?id=$id'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'stock': stock,
        }),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('updateProductStock Error: $e');
      return false;
    }
  }

  // ================= DELETE =================

  static Future<bool> deleteProduct(
      String id) async {
    try {
      final response = await _httpClient.delete(
        Uri.parse('$baseUrl?id=$id'),
      );

      return response.statusCode == 200 ||
          response.statusCode == 204;
    } catch (e) {
      print('deleteProduct Error: $e');
      return false;
    }
  }
}