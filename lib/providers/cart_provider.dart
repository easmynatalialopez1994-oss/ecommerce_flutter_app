import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  void addItem(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeItem(Product product) {
    _items.remove(product);
    notifyListeners();
  }
void clearCart() {
  _items.clear();
  notifyListeners();
}

  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + item.price);
  }
}