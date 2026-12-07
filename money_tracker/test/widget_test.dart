import 'package:flutter_test/flutter_test.dart';

import 'package:money_tracker/main.dart';
import 'package:money_tracker/models/transaction.dart';
import 'package:money_tracker/utils/formatters.dart';

void main() {
  group('Transaction model', () {
    test('isIncome dan konversi toMap/fromMap', () {
      final original = Transaction(
        id: 1,
        title: 'Uang Saku',
        category: 'Pendidikan',
        amount: 1500000,
        type: Transaction.income,
        date: DateTime(2026, 12, 1),
        note: 'Bulanan',
      );
      final restored = Transaction.fromMap(original.toMap());
      expect(restored.isIncome, isTrue);
      expect(restored.title, original.title);
      expect(restored.amount, original.amount);
      expect(restored.date, original.date);
      expect(restored.note, original.note);
    });
  });

  group('Formatter', () {
    test('formatRupiah', () {
      expect(formatRupiah(2850000), 'Rp 2.850.000');
      expect(formatRupiah(500), 'Rp 500');
      expect(formatRupiah(-45000), '-Rp 45.000');
    });

    test('formatDate', () {
      expect(formatDate(DateTime(2026, 12, 7)), '7 Des 2026');
    });
  });

  testWidgets('Dashboard menampilkan ringkasan yang benar', (tester) async {
    await tester.pumpWidget(const MoneyTrackerApp());

    expect(find.text('Money Tracker'), findsOneWidget);
    expect(find.text('Halo, Mahasiswa! 👋'), findsOneWidget);
    expect(find.text('Rp 2.850.000'), findsOneWidget); // Saldo
    expect(find.text('Rp 3.650.000'), findsOneWidget); // Pemasukan
    expect(find.text('Rp 800.000'), findsOneWidget); // Pengeluaran
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
  });

  testWidgets('Validasi form tambah transaksi', (tester) async {
    await tester.pumpWidget(const MoneyTrackerApp());

    await tester.tap(find.byTooltip('Tambah Transaksi'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Simpan Transaksi'));
    await tester.tap(find.text('Simpan Transaksi'));
    await tester.pump();

    expect(find.text('Nama transaksi wajib diisi'), findsOneWidget);
    expect(find.text('Nominal wajib diisi'), findsOneWidget);
  });

  testWidgets('Hapus transaksi memperbarui saldo', (tester) async {
    await tester.pumpWidget(const MoneyTrackerApp());

    await tester.tap(find.text('Transaksi'));
    await tester.pumpAndSettle();

    // Transaksi terbaru di daftar: Makan Siang (Rp 45.000, expense).
    await tester.tap(find.byTooltip('Hapus').first);
    await tester.pumpAndSettle();
    expect(find.text('Hapus Transaksi?'), findsOneWidget);

    await tester.tap(find.text('Hapus'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();
    expect(find.text('Rp 2.895.000'), findsOneWidget);
  });
}
