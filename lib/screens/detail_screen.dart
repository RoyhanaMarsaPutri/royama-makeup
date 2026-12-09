import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/service_item.dart';
import '../providers/cart_provider.dart';
import '../utils.dart';
import '../widgets/service_card.dart';

class DetailScreen extends StatelessWidget {
  final ServiceItem item;
  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(item.name)),
        body: ListView(children: [
          ServiceImage(url: item.imageUrl, height: 220, width: double.infinity),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(item.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Wrap(spacing: 8, children: [
                Chip(label: Text(item.category)),
                Chip(avatar: const Icon(Icons.schedule, size: 16), label: Text(item.duration)),
              ]),
              Text(rupiah(item.price),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text(item.description),
              const SizedBox(height: 8),
              const Text('Catatan: harga final & jadwal dikonfirmasi melalui WhatsApp.',
                  style: TextStyle(fontStyle: FontStyle.italic)),
            ]),
          ),
        ]),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: FilledButton.icon(
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Tambah ke Keranjang'),
              onPressed: () {
                context.read<CartProvider>().add(item);
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${item.name} ditambahkan ke keranjang')));
              },
            ),
          ),
        ),
      );
}
