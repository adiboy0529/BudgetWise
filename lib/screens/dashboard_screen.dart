import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/transaction_provider.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionProvider>();
    final recent   = provider.transactions.take(5).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('BudgetWise'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () => context.push('/charts'),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed:  () => context.push('/add-edit'),
        icon:  const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SummaryCard(
                  label:  'Income',
                  amount: provider.totalIncome,
                  color:  Colors.green,
                  icon:   Icons.arrow_downward,
                ),
                SummaryCard(
                  label:  'Expenses',
                  amount: provider.totalExpense,
                  color:  Colors.red,
                  icon:   Icons.arrow_upward,
                ),
                SummaryCard(
                  label:  'Balance',
                  amount: provider.balance,
                  color:  Theme.of(context).colorScheme.primary,
                  icon:   Icons.account_balance_wallet,
                ),
                const SizedBox(height: 16),
                Text('Recent Transactions',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                ...recent.map((t) => TransactionTile(
                  transaction: t,
                  onDelete: () => provider.deleteTransaction(t.id!),
                  onTap: () => context.push('/add-edit?id=${t.id}'),
                )),
                TextButton(
                  onPressed: () => context.push('/transactions'),
                  child: const Text('View All Transactions'),
                ),
              ],
            ),
    );
  }
}
