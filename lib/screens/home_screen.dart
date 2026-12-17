import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/brand_logo.dart';
import 'cart_screen.dart';
import 'catalog_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  static const _titles = ['Layanan Makeup', 'Riwayat Pesanan', 'Akun'];

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CartProvider>().count;
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          const BrandLogo(size: 34),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('ROYAMA BEAUTY',
                style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 1.6,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.primary)),
            Text(_titles[_tab],
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
          ]),
        ]),
        actions: [
          IconButton(
            tooltip: 'Keranjang',
            onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const CartScreen())),
            icon: Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
        ],
      ),
      // Riwayat dibuat ulang tiap tab dibuka agar data selalu terbaru.
      body: IndexedStack(index: _tab, children: [
        const CatalogScreen(),
        _tab == 1 ? const HistoryScreen() : const SizedBox.shrink(),
        const AccountTab(),
      ]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.spa_outlined), label: 'Layanan'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Riwayat'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Akun'),
        ],
      ),
    );
  }
}

class AccountTab extends StatelessWidget {
  const AccountTab({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final user = FirebaseAuth.instance.currentUser;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFD81B60), Color(0xFFF48FB1)],
            ),
          ),
          child: Column(children: [
            const BrandLogo(size: 84, ring: true),
            const SizedBox(height: 12),
            Text(user?.email ?? '-',
                style: const TextStyle(
                    color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            const Text('Member Royama Beauty',
                style: TextStyle(color: Colors.white70)),
          ]),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFF3D5DE)),
          ),
          child: Column(children: [
            ListTile(
              leading: Icon(Icons.receipt_long_outlined, color: cs.primary),
              title: const Text('Pesanan saya'),
              subtitle: const Text('Lihat di tab Riwayat'),
            ),
            const Divider(height: 1),
            ListTile(
              leading: Icon(Icons.chat_outlined, color: cs.primary),
              title: const Text('Konfirmasi via WhatsApp'),
              subtitle: const Text('Jadwal dan harga final dikonfirmasi admin'),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          icon: const Icon(Icons.logout),
          label: const Text('Logout'),
          onPressed: () {
            context.read<CartProvider>().clear();
            FirebaseAuth.instance.signOut();
          },
        ),
      ],
    );
  }
}
