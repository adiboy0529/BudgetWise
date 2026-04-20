import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../data/models/transaction_model.dart';
import '../providers/transaction_provider.dart';

class AddEditScreen extends StatefulWidget {
  final int? transactionId;
  const AddEditScreen({super.key, this.transactionId});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl  = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _noteCtrl   = TextEditingController();

  String _type     = 'EXPENSE';
  String _category = 'Food';

  static const _categories =
      ['Food','Transport','Rent','Shopping','Health','Entertainment','Other'];

  @override
  void initState() {
    super.initState();
    if (widget.transactionId != null) _loadExisting();
  }

  void _loadExisting() {
    final p = context.read<TransactionProvider>();
    final t = p.transactions.firstWhere((t) => t.id == widget.transactionId);
    _titleCtrl.text  = t.title;
    _amountCtrl.text = t.amount.toString();
    _noteCtrl.text   = t.note;
    setState(() { _type = t.type; _category = t.category; });
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final p = context.read<TransactionProvider>();
    final t = TransactionModel(
      id:       widget.transactionId,
      title:    _titleCtrl.text.trim(),
      amount:   double.parse(_amountCtrl.text),
      type:     _type,
      category: _category,
      date:     DateTime.now().millisecondsSinceEpoch,
      note:     _noteCtrl.text.trim(),
    );
    widget.transactionId == null ? p.addTransaction(t) : p.updateTransaction(t);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.transactionId != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Transaction' : 'New Transaction')),
      body: Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          // Type toggle
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'EXPENSE', label: Text('Expense'), icon: Icon(Icons.arrow_upward)),
              ButtonSegment(value: 'INCOME',  label: Text('Income'),  icon: Icon(Icons.arrow_downward)),
            ],
            selected: {_type},
            onSelectionChanged: (s) => setState(() => _type = s.first),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _titleCtrl,
            decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder()),
            validator: (v) => v!.trim().isEmpty ? 'Required' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _amountCtrl,
            decoration: const InputDecoration(labelText: 'Amount (Rs.)', border: OutlineInputBorder(), prefixText: 'Rs. '),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (v) => double.tryParse(v ?? '') == null || double.parse(v!) <= 0 ? 'Enter valid amount' : null,
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _category,
            decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
            items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
            onChanged: (v) => setState(() => _category = v!),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _noteCtrl,
            decoration: const InputDecoration(labelText: 'Note (optional)', border: OutlineInputBorder()),
            maxLines: 2,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _save,
            child: Text(isEdit ? 'Update' : 'Save Transaction'),
          ),
        ]),
      ),
    );
  }
}
