import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/service_item.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();
  int get count => _items.values.fold(0, (s, e) => s + e.qty);
  int get total => _items.values.fold(0, (s, e) => s + e.subtotal);
  bool get isEmpty => _items.isEmpty;

  void add(ServiceItem s) {
    _items.update(s.id, (c) => c..qty += 1, ifAbsent: () => CartItem(s));
    notifyListeners();
  }

  void increase(String id) {
    _items[id]?.qty += 1;
    notifyListeners();
  }

  void decrease(String id) {
    final c = _items[id];
    if (c == null) return;
    if (c.qty > 1) {
      c.qty -= 1;
    } else {
      _items.remove(id);
    }
    notifyListeners();
  }

  void remove(String id) {
    _items.remove(id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
