import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../utils.dart';
import '../widgets/service_card.dart';
import '../widgets/state_views.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: cart.isEmpty
          ? const MessageView(
              icon: Icons.shopping_bag_outlined, message: 'Keranjang masih kosong.')
          : ListView(padding: const EdgeInsets.only(top: 6, bottom: 16), children: [
              for (final c in cart.items)
                Card(
                  elevation: 0,
                  color: Colors.white,
                  margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(color: cs.outlineVariant),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(children: [
                      ServiceImage(
                        url: c.service.imageUrl,
                        height: 76,
                        width: 76,
                        radius: BorderRadius.circular(12),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(c.service.name,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: tt.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 2),
                              Text('${rupiah(c.service.price)} × ${c.qty}',
                                  style: tt.bodySmall),
                              Text('Subtotal: ${rupiah(c.subtotal)}',
                                  style: tt.bodyMedium?.copyWith(
                                      color: cs.primary, fontWeight: FontWeight.w600)),
                              Row(children: [
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  icon: const Icon(Icons.remove_circle_outline),
                                  onPressed: () => cart.decrease(c.service.id),
                                ),
                                Text('${c.qty}',
                                    style: const TextStyle(fontWeight: FontWeight.bold)),
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  icon: const Icon(Icons.add_circle_outline),
                                  onPressed: () => cart.increase(c.service.id),
                                ),
                                const Spacer(),
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  icon: Icon(Icons.delete_outline, color: cs.error),
                                  onPressed: () => cart.remove(c.service.id),
                                ),
                              ]),
                            ]),
                      ),
                    ]),
                  ),
                ),
            ]),
      bottomNavigationBar: cart.isEmpty
          ? null
          : Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                  child: Row(children: [
                    Expanded(
                      child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Total'),
                            Text(rupiah(cart.total),
                                style: tt.titleLarge?.copyWith(
                                    color: cs.primary, fontWeight: FontWeight.bold)),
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
            ),
    );
  }
}
