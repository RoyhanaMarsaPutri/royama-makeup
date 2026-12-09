import 'service_item.dart';

class CartItem {
  final ServiceItem service;
  int qty;
  CartItem(this.service, {this.qty = 1});
  int get subtotal => service.price * qty;
}
