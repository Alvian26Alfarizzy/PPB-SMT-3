/// Model data transaksi keuangan.
///
/// [type] hanya bernilai `'income'` (pemasukan) atau `'expense'` (pengeluaran).
class Transaction {
  final int id;
  final String title;
  final String category;
  final double amount;
  final String type;
  final DateTime date;
  final String? note;

  const Transaction({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.type,
    required this.date,
    this.note,
  });

  static const String income = 'income';
  static const String expense = 'expense';

  /// `true` jika transaksi merupakan pemasukan.
  bool get isIncome => type == income;

  /// Membuat salinan objek dengan sebagian nilai yang diubah (dipakai saat edit).
  Transaction copyWith({
    int? id,
    String? title,
    String? category,
    double? amount,
    String? type,
    DateTime? date,
    String? note,
  }) {
    return Transaction(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      date: date ?? this.date,
      note: note ?? this.note,
    );
  }

  /// Konversi ke Map untuk penyimpanan SQLite (tahap database PRD).
  Map<String, Object?> toMap() => {
        'id': id,
        'title': title,
        'category': category,
        'amount': amount,
        'type': type,
        'date': date.toIso8601String(),
        'note': note,
      };

  /// Membuat objek dari baris SQLite.
  factory Transaction.fromMap(Map<String, Object?> map) => Transaction(
        id: map['id'] as int,
        title: map['title'] as String,
        category: map['category'] as String,
        amount: (map['amount'] as num).toDouble(),
        type: map['type'] as String,
        date: DateTime.parse(map['date'] as String),
        note: map['note'] as String?,
      );
}
