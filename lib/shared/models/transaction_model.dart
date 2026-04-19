/// Transaction Model for representing financial transactions
class TransactionModel {
  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final String type; // 'debit' or 'credit'
  final String? icon;
  final String? description;
  final String? status; // 'completed', 'pending', 'failed'

  TransactionModel({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.type,
    this.icon,
    this.description,
    this.status = 'completed',
  });

  /// Create a copy of this transaction with optional field replacements
  TransactionModel copyWith({
    String? id,
    String? title,
    String? category,
    double? amount,
    DateTime? date,
    String? type,
    String? icon,
    String? description,
    String? status,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      type: type ?? this.type,
      icon: icon ?? this.icon,
      description: description ?? this.description,
      status: status ?? this.status,
    );
  }

  @override
  String toString() =>
      'TransactionModel(id: $id, title: $title, category: $category, amount: $amount, type: $type)';
}
