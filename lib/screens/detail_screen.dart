import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/service_item.dart';
import '../providers/cart_provider.dart';
import '../services/whatsapp_service.dart';
import '../utils.dart';
import '../widgets/service_card.dart';

class DetailScreen extends StatelessWidget {
  final ServiceItem item;
  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 280,
          leading: Padding(
            padding: const EdgeInsets.all(8),
            child: CircleAvatar(
              backgroundColor: Colors.white70,
              child: IconButton(
                color: Colors.black87,
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
          flexibleSpace: FlexibleSpaceBar(
            background: ServiceImage(url: item.imageUrl, height: 280, width: double.infinity),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(spacing: 8, runSpacing: 4, children: [
                Chip(
                  label: Text(item.category),
                  backgroundColor: cs.primaryContainer,
                  side: BorderSide.none,
                ),
                Chip(
                  avatar: const Icon(Icons.schedule, size: 16),
                  label: Text(item.duration),
                  side: BorderSide(color: cs.outlineVariant),
                ),
              ]),
              const SizedBox(height: 8),
              Text(item.name,
                  style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(rupiah(item.price),
                  style: tt.headlineSmall
                      ?.copyWith(color: cs.primary, fontWeight: FontWeight.w800)),
              _Section(
                title: 'Tentang layanan',
                child: Text(item.detail.isEmpty ? item.description : item.detail,
                    style: tt.bodyMedium?.copyWith(height: 1.5)),
              ),
              if (item.includes.isNotEmpty)
                _Section(
                  title: 'Yang kamu dapatkan',
                  child: Column(children: [
                    for (final e in item.includes)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check_circle, size: 20, color: cs.primary),
                              const SizedBox(width: 10),
                              Expanded(child: Text(e)),
                            ]),
                      ),
                  ]),
                ),
              if (item.suitableFor.isNotEmpty)
                _Section(
                  title: 'Cocok untuk',
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: cs.primaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(children: [
                      Icon(Icons.celebration_outlined, color: cs.onPrimaryContainer),
                      const SizedBox(width: 10),
                      Expanded(
                          child: Text(item.suitableFor,
                              style: TextStyle(color: cs.onPrimaryContainer))),
                    ]),
                  ),
                ),
              if (item.preparation.isNotEmpty)
                _Section(
                  title: 'Tips persiapan',
                  child: Column(children: [
                    for (var i = 0; i < item.preparation.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 11,
                                backgroundColor: cs.primary,
                                child: Text('${i + 1}',
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.white)),
                              ),
                              const SizedBox(width: 10),
                              Expanded(child: Text(item.preparation[i])),
                            ]),
                      ),
                  ]),
                ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.chat_outlined),
                  label: const Text('Tanya layanan ini via WhatsApp'),
                  onPressed: () => openWhatsApp(
                      'Halo ROYAMA BEAUTY, saya ingin bertanya tentang layanan ${item.name} (${rupiah(item.price)}).'),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: cs.outlineVariant),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(children: [
                  Icon(Icons.info_outline, size: 18),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                        'Harga final dan jadwal dikonfirmasi oleh ROYAMA BEAUTY melalui WhatsApp.',
                        style: TextStyle(fontSize: 12)),
                  ),
                ]),
              ),
            ]),
          ),
        ),
      ]),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Row(children: [
              Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Harga', style: tt.bodySmall),
                    Text(rupiah(item.price),
                        style: tt.titleMedium
                            ?.copyWith(color: cs.primary, fontWeight: FontWeight.bold)),
                  ]),
              const SizedBox(width: 16),
              Expanded(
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
            ]),
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 22),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          child,
        ]),
      );
}
