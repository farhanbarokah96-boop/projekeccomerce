
import 'produkmodel.dart';
import 'produkservice.dart';

class ProductRepository {
  // Cache untuk mengurangi API calls
  static List<Product>? _cachedProducts;
  static DateTime? _cacheTimestamp;
  static const Duration _cacheDuration = Duration(minutes: 5);

  /// Mengambil semua produk dengan cache
  static Future<List<Product>> getAllProducts({bool forceRefresh = false}) async {
    // Cek apakah cache masih valid
    if (!forceRefresh &&
        _cachedProducts != null &&
        _cacheTimestamp != null &&
        DateTime.now().difference(_cacheTimestamp!) < _cacheDuration) {
      print('Returning cached products');
      return _cachedProducts ?? [];
    }

    // Fetch dari service
    print('Fetching products from service');
    final products = await ProductService.getAllProducts();
    
    // Update cache
    _cachedProducts = products;
    _cacheTimestamp = DateTime.now();
    
    return products;
  }

  /// Mengambil produk berdasarkan kategori
  static Future<List<Product>> getProductsByCategory(String category) async {
    final allProducts = await getAllProducts();
    return allProducts.where((p) => p.category == category).toList();
  }

  /// Cari produk
  static Future<List<Product>> searchProducts(String query) async {
    if (query.isEmpty) {
      return await getAllProducts();
    }
    return await ProductService.searchProducts(query);
  }

  /// Sorting produk
  static List<Product> sortProducts(List<Product> products, String sortBy) {
    final sorted = List<Product>.from(products);
    
    if (sortBy == 'Harga Terendah') {
      sorted.sort((a, b) => a.price.compareTo(b.price));
    } else if (sortBy == 'Harga Tertinggi') {
      sorted.sort((a, b) => b.price.compareTo(a.price));
    } else if (sortBy == 'Rating') {
      sorted.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (sortBy == 'Stok Tersedia') {
      sorted.sort((a, b) => b.stock.compareTo(a.stock));
    } else if (sortBy == 'Terbaru') {
      sorted.sort((a, b) {
        final dateA = a.createdAt ?? DateTime.now();
        final dateB = b.createdAt ?? DateTime.now();
        return dateB.compareTo(dateA);
      });
    }
    
    return sorted;
  }

  /// Tambah produk baru
  static Future<Product?> addProduct(Product product) async {
    final newProduct = await ProductService.createProduct(product);
    if (newProduct != null) {
      // Clear cache agar fetch data baru
      _cachedProducts = null;
      _cacheTimestamp = null;
    }
    return newProduct;
  }

  /// Update produk
  static Future<Product?> updateProduct(String id, Product product) async {
    final updated = await ProductService.updateProduct(id, product);
    if (updated != null) {
      // Update cache
      if (_cachedProducts != null) {
        final index = _cachedProducts!.indexWhere((p) => p.id == id);
        if (index != -1) {
          _cachedProducts![index] = updated;
        }
      }
    }
    return updated;
  }

  /// Hapus produk
  static Future<bool> deleteProduct(String id) async {
    final success = await ProductService.deleteProduct(id);
    if (success) {
      // Remove dari cache
      if (_cachedProducts != null) {
        _cachedProducts!.removeWhere((p) => p.id == id);
      }
    }
    return success;
  }

  /// Update stok produk
  static Future<bool> updateProductStock(String id, int newStock) async {
    final success = await ProductService.updateProductStock(id, newStock);
    if (success && _cachedProducts != null) {
      final index = _cachedProducts!.indexWhere((p) => p.id == id);
      if (index != -1) {
        final updated = _cachedProducts![index].copyWith(stock: newStock);
        _cachedProducts![index] = updated;
      }
    }
    return success;
  }

  /// Clear cache
  static void clearCache() {
    _cachedProducts = null;
    _cacheTimestamp = null;
  }

  /// Get cache status
  static bool get isCacheValid {
    return _cachedProducts != null &&
        _cacheTimestamp != null &&
        DateTime.now().difference(_cacheTimestamp!) < _cacheDuration;
  }

  /// Get total produk
  static Future<int> getTotalProductCount() async {
    final products = await getAllProducts();
    return products.length;
  }

  /// Get total stok
  static Future<int> getTotalStock() async {
    final products = await getAllProducts();
    return products.fold<int>(0, (sum, product) => sum + product.stock);
  }

  /// Get kategori yang tersedia
  static Future<List<String>> getCategories() async {
    final products = await getAllProducts();
    final categories = <String>{'Semua'};
    for (var product in products) {
      categories.add(product.category);
    }
    return categories.toList()..sort();
  }

  /// Get produk dengan stok tertinggi
  static Future<Product?> getProductWithHighestStock() async {
    final products = await getAllProducts();
    if (products.isEmpty) return null;
    return products.reduce((a, b) => a.stock > b.stock ? a : b);
  }

  /// Get produk dengan rating tertinggi
  static Future<Product?> getProductWithHighestRating() async {
    final products = await getAllProducts();
    if (products.isEmpty) return null;
    return products.reduce((a, b) => a.rating > b.rating ? a : b);
  }

  /// Get produk yang sedang diskon/promo
  static Future<List<Product>> getPromoProducts() async {
    final products = await getAllProducts();
    // Simulasi: produk dengan harga < 70000 dianggap promo
    return products.where((p) => p.price < 70000).toList();
  }
}