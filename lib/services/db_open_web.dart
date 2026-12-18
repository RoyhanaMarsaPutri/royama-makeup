import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

/// Membuka database SQLite untuk web (disimpan di penyimpanan browser).
Future<Database> openRoyamaDb(OnDatabaseCreateFn onCreate) =>
    databaseFactoryFfiWebNoWebWorker.openDatabase(
      'royama.db',
      options: OpenDatabaseOptions(version: 1, onCreate: onCreate),
    );
