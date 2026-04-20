import '../database/database_helper.dart';
import '../models/transaction_model.dart';

class TransactionRepository {
  final _db = DatabaseHelper.instance;

  Future<List<TransactionModel>> getAll()         => _db.getAllTransactions();
  Future<double> totalIncome()                    => _db.getTotalByType('INCOME');
  Future<double> totalExpense()                   => _db.getTotalByType('EXPENSE');
  Future<int> add(TransactionModel t)             => _db.insertTransaction(t);
  Future<int> update(TransactionModel t)          => _db.updateTransaction(t);
  Future<int> delete(int id)                      => _db.deleteTransaction(id);
}
