import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/transaction.dart';
import '../utils/formatters.dart';

/// Form Tambah / Edit Transaksi (PRD FR-02 & FR-04).
///
/// - Jika [initialTransaction] null  -> mode Tambah.
/// - Jika [initialTransaction] diisi -> mode Edit (form terisi data lama).
///
/// Hasil disimpan dikirim kembali ke halaman pemanggil lewat
/// `Navigator.pop(context, transaction)`.
class AddTransactionPage extends StatefulWidget {
  final Transaction? initialTransaction;
  final int nextId;

  const AddTransactionPage({
    super.key,
    this.initialTransaction,
    required this.nextId,
  });

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _amountController;
  late final TextEditingController _noteController;

  late String _type;
  String? _category;
  late DateTime _date;

  bool get _isEdit => widget.initialTransaction != null;

  List<String> get _categories =>
      _type == Transaction.income ? incomeCategories : expenseCategories;

  @override
  void initState() {
    super.initState();
    final t = widget.initialTransaction;
    _titleController = TextEditingController(text: t?.title ?? '');
    _amountController = TextEditingController(
      text: t == null ? '' : t.amount.round().toString(),
    );
    _noteController = TextEditingController(text: t?.note ?? '');
    _type = t?.type ?? Transaction.expense;
    _category = t?.category;
    _date = t?.date ?? DateTime.now();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      helpText: 'Pilih Tanggal Transaksi',
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Periksa kembali input yang belum valid.')),
      );
      return;
    }

    final note = _noteController.text.trim();
    final transaction = Transaction(
      id: widget.initialTransaction?.id ?? widget.nextId,
      title: _titleController.text.trim(),
      category: _category!,
      amount: double.parse(_amountController.text),
      type: _type,
      date: _date,
      note: note.isEmpty ? null : note,
    );

    Navigator.pop(context, transaction);
  }

  @override
  Widget build(BuildContext context) {
    final typeColor =
        _type == Transaction.income ? AppColors.income : AppColors.expense;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Transaksi' : 'Tambah Transaksi'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // ---------- Jenis Transaksi ----------
                  const Text(
                    'Jenis Transaksi',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: Transaction.income,
                        label: Text('Pemasukan'),
                        icon: Icon(Icons.arrow_downward),
                      ),
                      ButtonSegment(
                        value: Transaction.expense,
                        label: Text('Pengeluaran'),
                        icon: Icon(Icons.arrow_upward),
                      ),
                    ],
                    selected: {_type},
                    onSelectionChanged: (selection) {
                      setState(() {
                        _type = selection.first;
                        // Reset kategori bila tidak tersedia di jenis baru.
                        if (!_categories.contains(_category)) {
                          _category = null;
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 20),

                  // ---------- Nama Transaksi ----------
                  TextFormField(
                    controller: _titleController,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Nama Transaksi',
                      hintText: 'Contoh: Makan Siang',
                      prefixIcon: Icon(Icons.edit_note),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama transaksi wajib diisi';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // ---------- Kategori ----------
                  DropdownButtonFormField<String>(
                    // Key berubah saat jenis berubah agar daftar kategori
                    // & nilai awal dibangun ulang.
                    key: ValueKey(_type),
                    initialValue: _category,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Kategori',
                      prefixIcon: Icon(Icons.category_outlined),
                    ),
                    items: _categories
                        .map(
                          (c) => DropdownMenuItem(
                            value: c,
                            child: Row(
                              children: [
                                Icon(categoryIcon(c), size: 20),
                                const SizedBox(width: 10),
                                Text(c),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) => setState(() => _category = value),
                    validator: (value) =>
                        value == null ? 'Kategori wajib dipilih' : null,
                  ),
                  const SizedBox(height: 16),

                  // ---------- Nominal ----------
                  TextFormField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'Nominal',
                      prefixText: 'Rp ',
                      prefixIcon: Icon(Icons.payments_outlined),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nominal wajib diisi';
                      }
                      final amount = double.tryParse(value);
                      if (amount == null) {
                        return 'Nominal harus berupa angka';
                      }
                      if (amount <= 0) {
                        return 'Nominal harus lebih dari 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // ---------- Tanggal ----------
                  InkWell(
                    onTap: _pickDate,
                    borderRadius: BorderRadius.circular(12),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Tanggal',
                        prefixIcon: Icon(Icons.calendar_today_outlined),
                        suffixIcon: Icon(Icons.arrow_drop_down),
                      ),
                      child: Text(formatDate(_date)),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ---------- Catatan ----------
                  TextFormField(
                    controller: _noteController,
                    maxLines: 3,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Catatan (opsional)',
                      alignLabelWithHint: true,
                      prefixIcon: Icon(Icons.notes),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // ---------- Tombol Simpan ----------
                  SizedBox(
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: typeColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.save_outlined),
                      label: Text(
                        _isEdit ? 'Simpan Perubahan' : 'Simpan Transaksi',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
