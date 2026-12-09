import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/transaction_record.dart';
import '../services/db_service.dart';
import '../utils.dart';
import '../widgets/state_views.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late final Future<List<TransactionRecord>> _future =
      DbService.byUser(FirebaseAuth.instance.currentUser?.uid ?? '');

  @override
  Widget build(BuildContext context) => FutureBuilder<List<TransactionRecord>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return const MessageView(
                icon: Icons.error_outline, message: 'Gagal membaca riwayat transaksi.');
          }
          final list = snap.data ?? [];
          if (list.isEmpty) {
            return const MessageView(
                icon: Icons.receipt_long_outlined, message: 'Belum ada riwayat pesanan.');
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (_, i) {
              final t = list[i];
              final d = DateTime.parse(t.date);
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ExpansionTile(
                  title: Text(t.id, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${fmtDate(d)} • ${rupiah(t.total)}\n${t.status}'),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final it in t.items)
                      Text('• ${it['name']} × ${it['qty']} (${rupiah(it['price'] as int)})'),
                    const SizedBox(height: 8),
                    Text('Pemesan: ${t.name} (${t.phone})'),
                    Text('Jadwal: ${t.schedule}'),
                    Text('Lokasi: ${t.location}'),
                    if (t.note.isNotEmpty) Text('Catatan: ${t.note}'),
                    Text('Pembayaran: ${t.payment}'),
                  ],
                ),
              );
            },
          );
        },
      );
}
