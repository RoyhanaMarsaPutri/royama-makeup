import 'package:sqflite/sqflite.dart';
import '../models/transaction_record.dart';
import 'db_open_stub.dart' if (dart.library.js_interop) 'db_open_web.dart';

class DbService {
  static Database? _db;

  static Future<Database> get db async => _db ??= await openRoyamaDb(_create);

  static Future<void> _create(Database d, int version) => d.execute(
        'CREATE TABLE transactions(id TEXT PRIMARY KEY, uid TEXT, date TEXT, name TEXT, '
        'phone TEXT, schedule TEXT, location TEXT, note TEXT, payment TEXT, status TEXT, '
        'items TEXT, total INTEGER)',
      );

  static Future<void> insert(TransactionRecord t) async {
    await (await db).insert('transactions', t.toMap());
  }

  static Future<List<TransactionRecord>> byUser(String uid) async {
    final rows = await (await db)
        .query('transactions', where: 'uid = ?', whereArgs: [uid], orderBy: 'date DESC');
    return rows.map(TransactionRecord.fromMap).toList();
  }
}
