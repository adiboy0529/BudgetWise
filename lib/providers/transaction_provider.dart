import 'package:flutter/foundation.dart';
import '../data/models/transaction_model.dart';
import '../data/repositories/transaction_repository.dart';

class TransactionProvider extends ChangeNotifier {
  final _repo = TransactionRepository();

  List<TransactionModel> _transactions = [];
  double _totalIncome  = 0;
  double _totalExpense = 0;
  bool   _isLoading    = false;

  List<TransactionModel> get transactions  => _transactions;
  double get totalIncome                   => _totalIncome;
  double get totalExpense                  => _totalExpense;
  double get balance                       => _totalIncome - _totalExpense;
  bool   get isLoading                     => _isLoading;

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();
    _transactions  = await _repo.getAll();
    _totalIncome   = await _repo.totalIncome();
    _totalExpense  = await _repo.totalExpense();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTransaction(TransactionModel t) async {
    await _repo.add(t);
    await loadData();
  }

  Future<void> updateTransaction(TransactionModel t) async {
    await _repo.update(t);
    await loadData();
  }

  Future<void> deleteTransaction(int id) async {
    await _repo.delete(id);
    await loadData();
  }

  // Group expenses by category for pie chart
  Map<String, double> get expenseByCategory {
    final Map<String, double> map = {};
    for (final t in _transactions.where((t) => t.type == 'EXPENSE')) {
      map[t.category] = (map[t.category] ?? 0) + t.amount;
    }
    return map;
  }
}
