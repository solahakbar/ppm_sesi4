import 'package:flutter/material.dart';

import '../models/book.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, Book> _items = {};
  final Map<String, int> _quantities = {};

  Map<String, Book> get items => _items;

  int get totalItems {
    return _quantities.values.fold(0, (total, quantity) => total + quantity);
  }

  double get totalPrice {
    double total = 0;

    _items.forEach((id, book) {
      total += book.price * _quantities[id]!;
    });

    return total;
  }

  int quantityOf(String id) {
    return _quantities[id] ?? 0;
  }

  void addItem(Book book) {
    if (_items.containsKey(book.id)) {
      _quantities[book.id] = _quantities[book.id]! + 1;
    } else {
      _items[book.id] = book;
      _quantities[book.id] = 1;
    }

    notifyListeners();
  }

  void removeItem(String id) {
    if (!_items.containsKey(id)) return;

    if (_quantities[id]! > 1) {
      _quantities[id] = _quantities[id]! - 1;
    } else {
      _items.remove(id);
      _quantities.remove(id);
    }

    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _quantities.clear();

    notifyListeners();
  }
}
