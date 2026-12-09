import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../utils.dart';
import '../widgets/state_views.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: cart.isEmpty
          ? const MessageView(
              icon: Icons.shopping_bag_outlined, message: 'Keranjang masih kosong.')
          : ListView(children: [
              for (final c in cart.items)
                Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(c.service.name),
                    subtitle: Text('${rupiah(c.service.price)} × ${c.qty} orang\n'
                        'Subtotal: ${rupiah(c.subtotal)}'),
                    isThreeLine: true,
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () => cart.decrease(c.service.id),
                      ),
                      Text('${c.qty}'),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () => cart.increase(c.service.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => cart.remove(c.service.id),
                      ),
                    ]),
                  ),
                ),
            ]),
      bottomNavigationBar: cart.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Total'),
                      Text(rupiah(cart.total),
                          style: Theme.of(context).textTheme.titleLarge),
                    ]),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const CheckoutScreen())),
                    child: const Text('Checkout'),
                  ),
                ]),
              ),
            ),
    );
  }
}
