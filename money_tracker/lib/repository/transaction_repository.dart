import 'package:sqflite/sqflite.dart' hide Transaction;

import '../database/app_database.dart';
import '../models/transaction.dart';

/// Semua operasi transaksi disentralisasi di repository.
class TransactionRepository {
  TransactionRepository({AppDatabase? database})
    : _database = database ?? AppDatabase.instance;

  final AppDatabase _database;

  Future<List<Transaction>> getAll() async {
    final Database db = await _database.database;
    final rows = await db.query('transactions', orderBy: 'date DESC, id DESC');
    return rows.map(Transaction.fromMap).toList();
  }

  Future<int> insert(Transaction transaction) async {
    final Database db = await _database.database;
    return db.insert(
      'transactions',
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<int> update(Transaction transaction) async {
    final Database db = await _database.database;
    return db.update(
      'transactions',
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  Future<int> delete(int id) async {
    final Database db = await _database.database;
    return db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }
}
