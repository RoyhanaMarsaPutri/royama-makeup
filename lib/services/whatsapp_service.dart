import 'package:url_launcher/url_launcher.dart';
import '../models/transaction_record.dart';
import '../utils.dart';

/// Nomor WhatsApp ROYAMA BEAUTY (format internasional, tanpa +, tanpa 0 di depan).
const kWhatsappNumber = '6283173314678';

/// Membuka WhatsApp (aplikasi atau web) dengan pesan yang sudah terisi.
Future<bool> openWhatsApp(String message) {
  final uri = Uri.parse('https://wa.me/$kWhatsappNumber?text=${Uri.encodeComponent(message)}');
  return launchUrl(uri, mode: LaunchMode.externalApplication);
}

/// Menyusun pesan konfirmasi pesanan dari data transaksi.
String buildOrderMessage(TransactionRecord t) {
  final lines = [
    'Halo ROYAMA BEAUTY, saya ingin konfirmasi pesanan.',
    '',
    'Kode: ${t.id}',
    'Nama: ${t.name}',
    'No. HP: ${t.phone}',
    'Jadwal: ${t.schedule}',
    'Lokasi: ${t.location}',
    if (t.note.isNotEmpty) 'Catatan: ${t.note}',
    'Pembayaran: ${t.payment}',
    '',
    'Layanan:',
    for (final i in t.items) '- ${i['name']} x${i['qty']} (${rupiah(i['price'] as int)})',
    '',
    'Total: ${rupiah(t.total)}',
  ];
  return lines.join('\n');
}
