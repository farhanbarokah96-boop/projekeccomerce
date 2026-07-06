import 'package:flutter/foundation.dart';

class CartItem {
  final String id;
  final String name;
  final String category;
  final int price;
  final String image;
  int quantity;
  final DateTime addedAt;

  CartItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    this.quantity = 1,
    DateTime? addedAt,
  }) : addedAt = addedAt ?? DateTime.now();

  int get subtotal => price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      name: name,
      category: category,
      price: price,
      image: image,
      quantity: quantity ?? this.quantity,
      addedAt: addedAt,
    );
  }
}

class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];
  final List<Map<String, dynamic>> _checkoutHistory = [];

  List<CartItem> get items => _items;
  List<Map<String, dynamic>> get checkoutHistory => _checkoutHistory;

  int get itemCount => _items.length;
  int get totalItems => _items.fold(0, (sum, item) => sum + item.quantity);
  int get totalPrice => _items.fold(0, (sum, item) => sum + item.subtotal);

  void addItem(CartItem item) {
    final existingIndex = _items.indexWhere((i) => i.id == item.id);
    
    if (existingIndex >= 0) {
      _items[existingIndex] = _items[existingIndex].copyWith(
        quantity: _items[existingIndex].quantity + item.quantity,
      );
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  void removeItem(String itemId) {
    _items.removeWhere((item) => item.id == itemId);
    notifyListeners();
  }

  void updateQuantity(String itemId, int quantity) {
    final index = _items.indexWhere((i) => i.id == itemId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index] = _items[index].copyWith(quantity: quantity);
      }
      notifyListeners();
    }
  }

  void checkout() {
    if (_items.isEmpty) return;

    final checkoutItem = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'timestamp': DateTime.now(),
      'items': _items.map((item) => {
        'name': item.name,
        'quantity': item.quantity,
        'price': item.price,
        'subtotal': item.subtotal,
        'category': item.category,
      }).toList(),
      'totalPrice': totalPrice,
      'totalItems': totalItems,
    };

    _checkoutHistory.insert(0, checkoutItem);
    _items.clear();
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  void clearCheckoutHistory() {
    _checkoutHistory.clear();
    notifyListeners();
  }
}