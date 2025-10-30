import 'package:flutter/material.dart';
import 'package:learn_provider/cartExample/item.dart';

class Cart with ChangeNotifier {
  List<Item> _items = [];
  double _totalPrice = 0;

  void add(Item item) {
    _items.add(item);
    _totalPrice += item.price;
    notifyListeners();
  }

  int get itemCount {
    return _items.length;
  }

  double get totalPrice {
    return _totalPrice;
  }

  List<Item> get basketItem {
    return _items;
  }

  void remove(Item item) {
    _items.remove(item);
    _totalPrice -= item.price;
    notifyListeners();
  }
}
