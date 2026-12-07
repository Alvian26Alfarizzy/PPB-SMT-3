import 'package:flutter/material.dart';

/// Palet warna aplikasi sesuai Design Guidelines PRD.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF1D4ED8);
  static const Color income = Color(0xFF16A34A);
  static const Color expense = Color(0xFFDC2626);
  static const Color background = Color(0xFFF8FAFC);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textMuted = Color(0xFF64748B);
}

/// Format angka menjadi Rupiah, contoh: 2850000 -> `Rp 2.850.000`.
String formatRupiah(double value) {
  final isNegative = value < 0;
  final digits = value.abs().round().toString();
  final buffer = StringBuffer();

  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(digits[i]);
  }

  return '${isNegative ? '-' : ''}Rp ${buffer.toString()}';
}

const List<String> _monthNames = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

/// Format tanggal, contoh: `7 Des 2026`.
String formatDate(DateTime date) =>
    '${date.day} ${_monthNames[date.month - 1]} ${date.year}';

/// Daftar kategori per jenis transaksi.
const List<String> incomeCategories = [
  'Gaji',
  'Bonus',
  'Pendidikan',
  'Investasi',
  'Lainnya',
];

const List<String> expenseCategories = [
  'Makanan',
  'Transportasi',
  'Belanja',
  'Pendidikan',
  'Tagihan',
  'Hiburan',
  'Lainnya',
];

/// Ikon untuk setiap kategori transaksi.
IconData categoryIcon(String category) {
  switch (category) {
    case 'Gaji':
      return Icons.work_outline;
    case 'Bonus':
      return Icons.card_giftcard;
    case 'Pendidikan':
      return Icons.school_outlined;
    case 'Investasi':
      return Icons.trending_up;
    case 'Makanan':
      return Icons.restaurant;
    case 'Transportasi':
      return Icons.directions_bus_outlined;
    case 'Belanja':
      return Icons.shopping_cart_outlined;
    case 'Tagihan':
      return Icons.receipt_outlined;
    case 'Hiburan':
      return Icons.movie_outlined;
    default:
      return Icons.category_outlined;
  }
}
