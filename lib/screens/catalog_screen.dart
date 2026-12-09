import 'package:flutter/material.dart';
import '../models/service_item.dart';
import '../services/api_service.dart';
import '../widgets/service_card.dart';
import '../widgets/state_views.dart';
import 'detail_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  late Future<List<ServiceItem>> _future = ApiService().fetchServices();
  String _query = '';
  String _cat = 'Semua';

  void _retry() => setState(() => _future = ApiService().fetchServices());

  @override
  Widget build(BuildContext context) => Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Cari layanan makeup...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              isDense: true,
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<ServiceItem>>(
            future: _future,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snap.hasError) {
                return MessageView(
                  icon: Icons.wifi_off,
                  message: 'Gagal memuat layanan. Periksa koneksi internet kamu.',
                  onAction: _retry,
                );
              }
              final all = snap.data ?? [];
              if (all.isEmpty) {
                return const MessageView(
                  icon: Icons.inbox_outlined,
                  message: 'Belum ada layanan tersedia saat ini.',
                );
              }
              final cats = ['Semua', ...{for (final s in all) s.category}];
              final shown = all
                  .where((s) =>
                      (_cat == 'Semua' || s.category == _cat) &&
                      s.name.toLowerCase().contains(_query.toLowerCase()))
                  .toList();
              return Column(children: [
                SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    children: [
                      for (final c in cats)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ChoiceChip(
                            label: Text(c),
                            selected: _cat == c,
                            onSelected: (_) => setState(() => _cat = c),
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: shown.isEmpty
                      ? const MessageView(
                          icon: Icons.search_off,
                          message: 'Tidak ada layanan yang cocok dengan pencarianmu.')
                      : ListView.builder(
                          itemCount: shown.length,
                          itemBuilder: (_, i) => ServiceCard(
                            item: shown[i],
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => DetailScreen(item: shown[i])),
                            ),
                          ),
                        ),
                ),
              ]);
            },
          ),
        ),
      ]);
}
