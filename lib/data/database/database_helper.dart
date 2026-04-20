import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/transaction_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path   = join(dbPath, 'budgetwise.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE transactions (
            id       INTEGER PRIMARY KEY AUTOINCREMENT,
            title    TEXT    NOT NULL,
            amount   REAL    NOT NULL,
            type     TEXT    NOT NULL,
            category TEXT    NOT NULL,
            date     INTEGER NOT NULL,
            note     TEXT    DEFAULT ''
          )
        ''');
      },
    );
  }

  // ── CRUD ──────────────────────────────────────────────────────
  Future<int> insertTransaction(TransactionModel t) async {
    final db = await database;
    return db.insert('transactions', t.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<TransactionModel>> getAllTransactions() async {
    final db   = await database;
    final maps = await db.query('transactions', orderBy: 'date DESC');
    return maps.map(TransactionModel.fromMap).toList();
  }

  Future<double> getTotalByType(String type) async {
    final db     = await database;
    final result = await db.rawQuery(
      "SELECT COALESCE(SUM(amount),0) as total FROM transactions WHERE type=?",
      [type],
    );
    return (result.first['total'] as num).toDouble();
  }

  Future<int> updateTransaction(TransactionModel t) async {
    final db = await database;
    return db.update('transactions', t.toMap(),
        where: 'id = ?', whereArgs: [t.id]);
  }

  Future<int> deleteTransaction(int id) async {
    final db = await database;
    return db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }
}
