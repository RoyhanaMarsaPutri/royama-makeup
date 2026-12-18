import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Membuka database SQLite untuk Android/iOS.
Future<Database> openRoyamaDb(OnDatabaseCreateFn onCreate) async => openDatabase(
      join(await getDatabasesPath(), 'royama.db'),
      version: 1,
      onCreate: onCreate,
    );
