import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../utils/formatters.dart';

/// Item daftar transaksi reusable (Card + ListTile).
///
/// - Hijau + ikon kategori untuk income, merah untuk expense.
/// - Menampilkan nama, kategori, **tanggal**, dan nominal.
/// - [onTap] dipakai untuk edit, [onDelete] (opsional) menampilkan
///   tombol hapus.
class TransactionTile extends StatelessWidget {
  final Transaction transaction;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const TransactionTile({
    super.key,
    required this.transaction,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.isIncome;
    final color = isIncome ? AppColors.income : AppColors.expense;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.only(left: 12, right: 8),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(categoryIcon(transaction.category), color: color),
        ),
        title: Text(
          transaction.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        subtitle: Row(
          children: [
            Flexible(
              child: Text(
                transaction.category,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text('•'),
            ),
            const Icon(Icons.calendar_today_outlined, size: 12),
            const SizedBox(width: 3),
            Text(formatDate(transaction.date)),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 120),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '${isIncome ? '+' : '-'} ${formatRupiah(transaction.amount)}',
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            if (onDelete != null)
              IconButton(
                tooltip: 'Hapus',
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.delete_outline),
                color: AppColors.textMuted,
                onPressed: onDelete,
              ),
          ],
        ),
      ),
    );
  }
}
