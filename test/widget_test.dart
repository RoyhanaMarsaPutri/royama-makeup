import 'package:flutter_test/flutter_test.dart';
import 'package:royama_beauty/models/service_item.dart';
import 'package:royama_beauty/providers/cart_provider.dart';
import 'package:royama_beauty/utils.dart';

void main() {
  const service = ServiceItem(
    id: '1',
    name: 'Party Makeup',
    category: 'Party Makeup',
    description: 'Riasan pesta',
    imageUrl: '',
    duration: '± 75 menit',
    price: 250000,
  );

  test('CartProvider: tambah, ubah kuantitas, hapus, dan total', () {
    final cart = CartProvider();
    cart.add(service);
    cart.add(service);
    expect(cart.count, 2);
    expect(cart.total, 500000);

    cart.decrease('1');
    expect(cart.count, 1);

    cart.decrease('1');
    expect(cart.isEmpty, true);
  });

  test('ServiceItem fromJson dan toJson', () {
    final item = ServiceItem.fromJson(service.toJson());
    expect(item.name, 'Party Makeup');
    expect(item.price, 250000);
  });

  test('Format rupiah', () {
    expect(rupiah(1200000), 'Rp1.200.000');
  });
}