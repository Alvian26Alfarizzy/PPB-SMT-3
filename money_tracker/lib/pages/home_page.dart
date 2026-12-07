import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../utils/formatters.dart';
import '../widgets/header_dashboard.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_page.dart';
import 'transaction_list_page.dart';

/// Halaman utama aplikasi.
///
/// Menyimpan state daftar transaksi (`setState`) dan menampilkan 4 tab:
/// Beranda (Dashboard), Analitik, Transaksi, dan Profil.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  /// 8 data simulasi (Tugas 3: 3 transaksi baru + nominal diubah).
  ///
  /// Total pemasukan : Rp 3.650.000
  /// Total pengeluaran: Rp 800.000
  /// Saldo           : Rp 2.850.000
  final List<Transaction> transactions = [
    Transaction(
      id: 1,
      title: 'Belanja Bulanan',
      category: 'Belanja',
      amount: 350000,
      type: Transaction.expense,
      date: DateTime(2026, 12, 5),
    ),
    Transaction(
      id: 2,
      title: 'Makan Siang',
      category: 'Makanan',
      amount: 45000,
      type: Transaction.expense,
      date: DateTime(2026, 12, 7),
    ),
    Transaction(
      id: 3,
      title: 'Freelance Desain',
      category: 'Gaji',
      amount: 750000,
      type: Transaction.income,
      date: DateTime(2026, 12, 6),
      note: 'Desain logo UMKM',
    ),
    Transaction(
      id: 4,
      title: 'Transportasi',
      category: 'Transportasi',
      amount: 120000,
      type: Transaction.expense,
      date: DateTime(2026, 12, 4),
    ),
    Transaction(
      id: 5,
      title: 'Uang Saku',
      category: 'Pendidikan',
      amount: 2500000,
      type: Transaction.income,
      date: DateTime(2026, 12, 1),
    ),
    Transaction(
      id: 6,
      title: 'Beli Buku Kuliah',
      category: 'Pendidikan',
      amount: 185000,
      type: Transaction.expense,
      date: DateTime(2026, 12, 3),
    ),
    Transaction(
      id: 7,
      title: 'Bonus Proyek',
      category: 'Bonus',
      amount: 400000,
      type: Transaction.income,
      date: DateTime(2026, 12, 2),
    ),
    Transaction(
      id: 8,
      title: 'Kuota Internet',
      category: 'Tagihan',
      amount: 100000,
      type: Transaction.expense,
      date: DateTime(2026, 12, 6),
    ),
  ];

  // ===================== PERHITUNGAN =====================

  double get totalIncome => transactions
      .where((t) => t.isIncome)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense => transactions
      .where((t) => !t.isIncome)
      .fold(0.0, (sum, t) => sum + t.amount);

  /// Saldo = Total Pemasukan - Total Pengeluaran.
  double get balance => totalIncome - totalExpense;

  int get incomeCount => transactions.where((t) => t.isIncome).length;
  int get expenseCount => transactions.length - incomeCount;

  /// Porsi terhadap total arus kas (pemasukan + pengeluaran).
  double _share(double value) {
    final total = totalIncome + totalExpense;
    return total == 0 ? 0 : value / total;
  }

  /// Transaksi terbaru berdasarkan tanggal (maks. 5).
  List<Transaction> get recentTransactions {
    final sorted = [...transactions]
      ..sort((a, b) {
        final byDate = b.date.compareTo(a.date);
        return byDate != 0 ? byDate : b.id.compareTo(a.id);
      });
    return sorted.take(5).toList();
  }

  int get _nextId => transactions.isEmpty
      ? 1
      : transactions.map((t) => t.id).reduce((a, b) => a > b ? a : b) + 1;

  // ===================== CRUD =====================

  Future<void> _openForm([Transaction? transaction]) async {
    final result = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(
        builder: (_) => AddTransactionPage(
          initialTransaction: transaction,
          nextId: _nextId,
        ),
      ),
    );
    if (result == null || !mounted) return;

    setState(() {
      final index = transactions.indexWhere((t) => t.id == result.id);
      if (index >= 0) {
        transactions[index] = result; // Edit
      } else {
        transactions.add(result); // Tambah
      }
    });

    _showSnackBar(
      transaction == null
          ? 'Transaksi "${result.title}" berhasil ditambahkan'
          : 'Transaksi "${result.title}" berhasil diperbarui',
    );
  }

  Future<void> _confirmDelete(Transaction transaction) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.delete_outline, color: AppColors.expense),
        title: const Text('Hapus Transaksi?'),
        content: Text(
          'Transaksi "${transaction.title}" sebesar '
          '${formatRupiah(transaction.amount)} akan dihapus. '
          'Tindakan ini tidak dapat dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.expense),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => transactions.removeWhere((t) => t.id == transaction.id));
    _showSnackBar('Transaksi "${transaction.title}" dihapus');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // ===================== BUILD =====================

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildDashboard(),
      _buildAnalytics(),
      TransactionListPage(
        transactions: transactions,
        onEdit: _openForm,
        onDelete: _confirmDelete,
      ),
      _buildProfile(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Money Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Notifikasi',
            onPressed: () => _showSnackBar('Belum ada notifikasi baru'),
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          // Batasi lebar konten agar tetap rapi di tablet / layar lebar.
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: pages[selectedIndex],
          ),
        ),
      ),
      floatingActionButton: (selectedIndex == 0 || selectedIndex == 2)
          ? FloatingActionButton(
              tooltip: 'Tambah Transaksi',
              onPressed: () => _openForm(),
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Analitik',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Transaksi',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  // ---------------------- TAB BERANDA ----------------------

  Widget _buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HeaderDashboard(
            greeting: 'Halo, Alvian! 👋',
            subtitle: 'Kelola keuanganmu dengan lebih baik',
            avatarText: 'A',
          ),
          const SizedBox(height: 20),

          _buildBalanceCard(),
          const SizedBox(height: 16),

          // RINGKASAN: Row + Expanded
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SummaryCard(
                    title: 'Pemasukan',
                    amount: formatRupiah(totalIncome),
                    icon: Icons.arrow_downward,
                    color: AppColors.income,
                    backgroundColor: const Color(0xFFDCFCE7),
                    transactionCount: incomeCount,
                    percentage: _share(totalIncome),
                    onTap: () => setState(() => selectedIndex = 1),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SummaryCard(
                    title: 'Pengeluaran',
                    amount: formatRupiah(totalExpense),
                    icon: Icons.arrow_upward,
                    color: AppColors.expense,
                    backgroundColor: const Color(0xFFFEE2E2),
                    transactionCount: expenseCount,
                    percentage: _share(totalExpense),
                    onTap: () => setState(() => selectedIndex = 1),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              const Expanded(
                child: Text(
                  'Transaksi Terbaru',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => setState(() => selectedIndex = 2),
                child: const Text('Lihat Semua'),
              ),
            ],
          ),
          const SizedBox(height: 8),

          if (transactions.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(child: Text('Belum ada transaksi.')),
            )
          else
            ...recentTransactions.map(
              (t) => TransactionTile(
                key: ValueKey(t.id),
                transaction: t,
                onTap: () => _openForm(t),
              ),
            ),
        ],
      ),
    );
  }

  /// Kartu saldo utama dengan gradasi biru + ikon dompet (Tugas 1).
  Widget _buildBalanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Saldo Saat Ini',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              formatRupiah(balance),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${transactions.length} transaksi tercatat',
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // ---------------------- TAB ANALITIK ----------------------

  Widget _buildAnalytics() {
    // Ringkasan pengeluaran per kategori.
    final Map<String, double> byCategory = {};
    for (final t in transactions.where((t) => !t.isIncome)) {
      byCategory[t.category] = (byCategory[t.category] ?? 0) + t.amount;
    }
    final entries = byCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const HeaderDashboard(
          greeting: 'Analitik Keuangan',
          subtitle: 'Ringkasan pemasukan, pengeluaran, dan kategori',
        ),
        const SizedBox(height: 20),
        // Reuse SummaryCard (Tugas 2 poin 4).
        SummaryCard(
          title: 'Saldo Akhir',
          amount: formatRupiah(balance),
          icon: Icons.account_balance_wallet_outlined,
          color: AppColors.primary,
          backgroundColor: const Color(0xFFDBEAFE),
          transactionCount: transactions.length,
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SummaryCard(
                  title: 'Pemasukan',
                  amount: formatRupiah(totalIncome),
                  icon: Icons.arrow_downward,
                  color: AppColors.income,
                  backgroundColor: const Color(0xFFDCFCE7),
                  percentage: _share(totalIncome),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SummaryCard(
                  title: 'Pengeluaran',
                  amount: formatRupiah(totalExpense),
                  icon: Icons.arrow_upward,
                  color: AppColors.expense,
                  backgroundColor: const Color(0xFFFEE2E2),
                  percentage: _share(totalExpense),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Pengeluaran per Kategori',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 12),
        if (entries.isEmpty)
          const Text('Belum ada pengeluaran.')
        else
          ...entries.map(
            (e) => Card(
              elevation: 0,
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(categoryIcon(e.key), color: AppColors.expense),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            e.key,
                            overflow: TextOverflow.ellipsis,
                            style:
                                const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        Text(
                          formatRupiah(e.value),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: totalExpense == 0 ? 0 : e.value / totalExpense,
                        minHeight: 6,
                        color: AppColors.expense,
                        backgroundColor:
                            AppColors.expense.withValues(alpha: 0.12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  // ---------------------- TAB PROFIL ----------------------

  Widget _buildProfile() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Reuse HeaderDashboard dengan avatar.
        const HeaderDashboard(
          greeting: 'Mahasiswa',
          subtitle: 'Pengguna Money Tracker',
          avatarText: 'M',
        ),
        const SizedBox(height: 20),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.receipt_long_outlined),
                title: const Text('Jumlah Transaksi'),
                trailing: Text('${transactions.length}'),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.account_balance_wallet_outlined),
                title: const Text('Saldo'),
                trailing: Text(formatRupiah(balance)),
              ),
              const Divider(height: 1),
              const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('Versi Aplikasi'),
                trailing: Text('1.0.0'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
