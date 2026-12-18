import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'models/transaction_record.dart';

/// Android: SQLite (sqflite). Web: penyimpanan browser (shared_preferences),
/// karena sqflite tidak berjalan di web.
class DbService {
  static Database? _db;
  static const _webKey = 'royama_transactions';

  static Future<Database> get db async => _db ??= await openDatabase(
        join(await getDatabasesPath(), 'royama.db'),
        version: 1,
        onCreate: (d, _) => d.execute(
          'CREATE TABLE transactions(id TEXT PRIMARY KEY, uid TEXT, date TEXT, name TEXT, '
          'phone TEXT, schedule TEXT, location TEXT, note TEXT, payment TEXT, status TEXT, '
          'items TEXT, total INTEGER)',
        ),
      );

  static Future<void> insert(TransactionRecord t) async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList(_webKey) ?? <String>[];
      list.add(jsonEncode(t.toMap()));
      await prefs.setStringList(_webKey, list);
      return;
    }
    await (await db).insert('transactions', t.toMap());
  }

  static Future<List<TransactionRecord>> byUser(String uid) async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      final rows = (prefs.getStringList(_webKey) ?? <String>[])
          .map((e) => Map<String, dynamic>.from(jsonDecode(e) as Map))
          .where((m) => m['uid'] == uid)
          .toList();
      rows.sort((a, b) => (b['date'] as String).compareTo(a['date'] as String));
      return rows.map(TransactionRecord.fromMap).toList();
    }
    final rows = await (await db)
        .query('transactions', where: 'uid = ?', whereArgs: [uid], orderBy: 'date DESC');
    return rows.map(TransactionRecord.fromMap).toList();
  }
}
