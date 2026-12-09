import 'dart:convert';

class TransactionRecord {
  final String id, uid, date, name, phone, schedule, location, note, payment, status;
  final List<Map<String, dynamic>> items;
  final int total;

  const TransactionRecord({
    required this.id,
    required this.uid,
    required this.date,
    required this.name,
    required this.phone,
    required this.schedule,
    required this.location,
    required this.note,
    required this.payment,
    required this.status,
    required this.items,
    required this.total,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'uid': uid,
        'date': date,
        'name': name,
        'phone': phone,
        'schedule': schedule,
        'location': location,
        'note': note,
        'payment': payment,
        'status': status,
        'items': jsonEncode(items),
        'total': total,
      };

  factory TransactionRecord.fromMap(Map<String, dynamic> m) => TransactionRecord(
        id: m['id'] as String,
        uid: m['uid'] as String,
        date: m['date'] as String,
        name: m['name'] as String,
        phone: m['phone'] as String,
        schedule: m['schedule'] as String,
        location: m['location'] as String,
        note: m['note'] as String,
        payment: m['payment'] as String,
        status: m['status'] as String,
        items: (jsonDecode(m['items'] as String) as List).cast<Map<String, dynamic>>(),
        total: m['total'] as int,
      );
}
