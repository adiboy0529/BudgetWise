import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';

class ChartsScreen extends StatelessWidget {
  const ChartsScreen({super.key});

  static const _colors = [
    Colors.blue, Colors.red, Colors.green,
    Colors.orange, Colors.purple, Colors.teal, Colors.pink,
  ];

  @override
  Widget build(BuildContext context) {
    final data = context.watch<TransactionProvider>().expenseByCategory;
    final entries = data.entries.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Spending by Category')),
      body: entries.isEmpty
          ? const Center(child: Text('No expense data yet.'))
          : Column(children: [
              SizedBox(
                height: 300,
                child: PieChart(PieChartData(
                  sections: List.generate(entries.length, (i) => PieChartSectionData(
                    value:     entries[i].value,
                    title:     entries[i].key,
                    color:     _colors[i % _colors.length],
                    radius:    90,
                    titleStyle: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                  )),
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                )),
              ),
              // Legend
              ...List.generate(entries.length, (i) => ListTile(
                leading: CircleAvatar(backgroundColor: _colors[i % _colors.length], radius: 8),
                title:   Text(entries[i].key),
                trailing: Text('Rs. ${entries[i].value.toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              )),
            ]),
    );
  }
}
