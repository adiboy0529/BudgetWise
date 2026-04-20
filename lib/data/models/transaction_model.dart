class TransactionModel {
  final int?   id;
  final String title;
  final double amount;
  final String type;       // 'INCOME' or 'EXPENSE'
  final String category;
  final int    date;       // milliseconds since epoch
  final String note;

  const TransactionModel({
    this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.note = '',
  });

  // Convert object -> Map for database insertion
  Map<String, dynamic> toMap() => {
    'id':       id,
    'title':    title,
    'amount':   amount,
    'type':     type,
    'category': category,
    'date':     date,
    'note':     note,
  };

  // Convert Map from database -> object
  factory TransactionModel.fromMap(Map<String, dynamic> map) =>
      TransactionModel(
        id:       map['id'] as int,
        title:    map['title'] as String,
        amount:   map['amount'] as double,
        type:     map['type'] as String,
        category: map['category'] as String,
        date:     map['date'] as int,
        note:     map['note'] as String? ?? '',
      );

  // Create a modified copy
  TransactionModel copyWith({int? id, String? title, double? amount,
      String? type, String? category, int? date, String? note}) =>
    TransactionModel(
      id:       id       ?? this.id,
      title:    title    ?? this.title,
      amount:   amount   ?? this.amount,
      type:     type     ?? this.type,
      category: category ?? this.category,
      date:     date     ?? this.date,
      note:     note     ?? this.note,
    );
}
