import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/models/transaction_model.dart';

class TransactionTile extends StatelessWidget {
  final TransactionModel transaction;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const TransactionTile({
    super.key,
    required this.transaction,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isExpense = transaction.type == 'EXPENSE';
    final date = DateTime.fromMillisecondsSinceEpoch(transaction.date);
    return ListTile(
      onTap:   onTap,
      leading: CircleAvatar(
        backgroundColor: (isExpense ? Colors.red : Colors.green).withAlpha(38),
        child: Icon(
          isExpense ? Icons.arrow_upward : Icons.arrow_downward,
          color: isExpense ? Colors.red : Colors.green,
        ),
      ),
      title:    Text(transaction.title),
      subtitle: Text('${transaction.category} • ${DateFormat('dd MMM yyyy').format(date)}'),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(
          '${isExpense ? '-' : '+'}Rs. ${transaction.amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isExpense ? Colors.red : Colors.green,
          ),
        ),
        IconButton(
          icon:      const Icon(Icons.delete_outline, size: 20),
          color:     Colors.grey,
          onPressed: onDelete,
        ),
      ]),
    );
  }
}
