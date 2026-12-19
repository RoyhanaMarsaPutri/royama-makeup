import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/transaction_record.dart';
import '../providers/cart_provider.dart';
import '../services/db_service.dart';
import '../services/whatsapp_service.dart';
import '../utils.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  static const _methods = ['Tunai (bayar di tempat)', 'Transfer Bank', 'E-Wallet'];
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _loc = TextEditingController();
  final _note = TextEditingController();
  final _date = TextEditingController();
  final _time = TextEditingController();
  String? _pay;
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [_name, _phone, _loc, _note, _date, _time]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _required(String? v, String label) =>
      (v == null || v.trim().isEmpty) ? '$label wajib diisi' : null;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (d != null) _date.text = fmtDate(d);
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(
        context: context, initialTime: const TimeOfDay(hour: 8, minute: 0));
    if (t != null && mounted) _time.text = t.format(context);
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_form.currentState!.validate()) return;
    final cart = context.read<CartProvider>();
    final now = DateTime.now();
    final trx = TransactionRecord(
      id: 'RYM-${now.millisecondsSinceEpoch}',
      uid: FirebaseAuth.instance.currentUser?.uid ?? '',
      date: now.toIso8601String(),
      name: _name.text.trim(),
      phone: _phone.text.trim(),
      schedule: '${_date.text} ${_time.text}',
      location: _loc.text.trim(),
      note: _note.text.trim(),
      payment: _pay!,
      status: 'Menunggu Konfirmasi',
      items: [
        for (final c in cart.items)
          {'name': c.service.name, 'qty': c.qty, 'price': c.service.price}
      ],
      total: cart.total,
    );
    setState(() => _saving = true);
    await DbService.insert(trx);
    cart.clear();
    if (!mounted) return;
    await showDialog(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Pesanan Berhasil'),
        content: Text('Kode: ${trx.id}\nStatus: ${trx.status}\n\n'
            'Harga & jadwal akan dikonfirmasi oleh ROYAMA BEAUTY via WhatsApp.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d), child: const Text('Nanti')),
          FilledButton.icon(
            icon: const Icon(Icons.chat),
            label: const Text('Konfirmasi via WhatsApp'),
            onPressed: () {
              openWhatsApp(buildOrderMessage(trx));
              Navigator.pop(d);
            },
          ),
        ],
      ),
    );
    if (!mounted) return;
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final total = context.watch<CartProvider>().total;
    const border = OutlineInputBorder();
    const gap = SizedBox(height: 14);
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Form(
        key: _form,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          TextFormField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Nama Pemesan', border: border),
            validator: (v) => _required(v, 'Nama'),
          ),
          gap,
          TextFormField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
                labelText: 'Nomor HP / WhatsApp', hintText: '08xxxxxxxxxx', border: border),
            validator: (v) {
              final t = v?.trim() ?? '';
              if (t.isEmpty) return 'Nomor HP wajib diisi';
              if (!RegExp(r'^\d+$').hasMatch(t)) return 'Hanya boleh berisi angka';
              if (!RegExp(r'^(08|628)\d{8,12}$').hasMatch(t)) {
                return 'Format tidak valid (contoh: 081234567890)';
              }
              return null;
            },
          ),
          gap,
          TextFormField(
            controller: _date,
            readOnly: true,
            onTap: _pickDate,
            decoration: const InputDecoration(
                labelText: 'Tanggal Acara',
                suffixIcon: Icon(Icons.calendar_today),
                border: border),
            validator: (v) => _required(v, 'Tanggal'),
          ),
          gap,
          TextFormField(
            controller: _time,
            readOnly: true,
            onTap: _pickTime,
            decoration: const InputDecoration(
                labelText: 'Jam Mulai', suffixIcon: Icon(Icons.access_time), border: border),
            validator: (v) => _required(v, 'Jam'),
          ),
          gap,
          TextFormField(
            controller: _loc,
            maxLines: 2,
            decoration: const InputDecoration(labelText: 'Lokasi / Alamat Acara', border: border),
            validator: (v) => _required(v, 'Lokasi'),
          ),
          gap,
          TextFormField(
            controller: _note,
            decoration: const InputDecoration(
                labelText: 'Catatan (opsional)', hintText: 'mis. konsep makeup', border: border),
          ),
          gap,
          DropdownButtonFormField<String>(
            initialValue: _pay,
            decoration: const InputDecoration(labelText: 'Metode Pembayaran', border: border),
            items: [for (final m in _methods) DropdownMenuItem(value: m, child: Text(m))],
            onChanged: (v) => setState(() => _pay = v),
            validator: (v) => v == null ? 'Pilih metode pembayaran' : null,
          ),
          const SizedBox(height: 20),
          Text('Total: ${rupiah(total)}', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _saving ? null : _submit,
            child: _saving
                ? const SizedBox(
                    height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Pesan Sekarang'),
          ),
        ]),
      ),
    );
  }
}
