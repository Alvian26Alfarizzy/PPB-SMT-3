import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../utils/formatters.dart';
import '../widgets/transaction_tile.dart';

/// Daftar seluruh transaksi (PRD FR-03) dengan filter jenis.
///
/// Halaman ini ditampilkan sebagai tab "Transaksi" di dalam [HomePage].
/// Data & aksi (edit / hapus) dikelola oleh parent melalui callback,
/// sehingga saldo di Dashboard ikut diperbarui.
class TransactionListPage extends StatefulWidget {
  final List<Transaction> transactions;
  final ValueChanged<Transaction> onEdit;
  final ValueChanged<Transaction> onDelete;

  const TransactionListPage({
    super.key,
    required this.transactions,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<TransactionListPage> createState() => _TransactionListPageState();
}

class _TransactionListPageState extends State<TransactionListPage> {
  /// 'all', 'income', atau 'expense'.
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.transactions
        .where((t) => _filter == 'all' || t.type == _filter)
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: SizedBox(
            width: double.infinity,
            child: SegmentedButton<String>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: 'all', label: Text('Semua')),
                ButtonSegment(
                  value: Transaction.income,
                  label: Text('Pemasukan'),
                ),
                ButtonSegment(
                  value: Transaction.expense,
                  label: Text('Pengeluaran'),
                ),
              ],
              selected: {_filter},
              onSelectionChanged: (s) => setState(() => _filter = s.first),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                '${filtered.length} transaksi',
                style: const TextStyle(color: AppColors.textMuted),
              ),
              const Spacer(),
              const Text(
                'Ketuk untuk edit',
                style: TextStyle(color: AppColors.textMuted, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: filtered.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.inbox_outlined,
                          size: 56, color: AppColors.textMuted),
                      SizedBox(height: 8),
                      Text('Belum ada transaksi.'),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final transaction = filtered[index];
                    return TransactionTile(
                      key: ValueKey(transaction.id),
                      transaction: transaction,
                      onTap: () => widget.onEdit(transaction),
                      onDelete: () => widget.onDelete(transaction),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
