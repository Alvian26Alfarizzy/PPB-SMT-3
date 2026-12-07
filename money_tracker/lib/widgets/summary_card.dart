import 'package:flutter/material.dart';

import '../utils/formatters.dart';

/// Kartu ringkasan reusable (Pemasukan / Pengeluaran).
///
/// Parameter baru (Tugas 2):
/// - [transactionCount] : jumlah transaksi pada kategori kartu.
/// - [percentage]       : porsi (0.0 – 1.0) terhadap total arus kas,
///                        ditampilkan sebagai teks & progress bar.
/// - [onTap]            : aksi ketika kartu ditekan.
///
/// Catatan: widget ini TIDAK membungkus dirinya dengan `Expanded`;
/// `Expanded` diletakkan oleh parent (`Row`) agar widget tetap reusable
/// di luar `Row`/`Column`.
class SummaryCard extends StatelessWidget {
  final String title;
  final String amount;
  final IconData icon;
  final Color color;
  final Color backgroundColor;
  final int? transactionCount;
  final double? percentage;
  final VoidCallback? onTap;

  const SummaryCard({
    super.key,
    required this.title,
    required this.amount,
    required this.icon,
    required this.color,
    required this.backgroundColor,
    this.transactionCount,
    this.percentage,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = percentage?.clamp(0.0, 1.0);

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color, size: 18),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  amount,
                  style: TextStyle(
                    color: color,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (transactionCount != null || ratio != null) ...[
                const SizedBox(height: 8),
                Text(
                  [
                    if (transactionCount != null) '$transactionCount transaksi',
                    if (ratio != null) '${(ratio * 100).toStringAsFixed(0)}%',
                  ].join(' • '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
              if (ratio != null) ...[
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 6,
                    color: color,
                    backgroundColor: color.withValues(alpha: 0.15),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
