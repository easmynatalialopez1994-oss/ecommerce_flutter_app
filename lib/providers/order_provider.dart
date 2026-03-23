import 'package:flutter/material.dart';
import '../models/product.dart';

class OrderProvider with ChangeNotifier {
  final List<List<Product>> _orders = [];

  List<List<Product>> get orders => _orders;

  void addOrder(List<Product> products) {
    _orders.add(List.from(products));
    notifyListeners();
  }
}