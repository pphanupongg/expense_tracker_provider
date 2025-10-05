import 'package:expense_tracker_provider/models/my_transaction.dart';
import 'package:expense_tracker_provider/providers/transaction_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddUpdateScreen extends StatefulWidget {
  static const routeName = '/add_update';
  final MyTransaction? transaction;

  const AddUpdateScreen({super.key, this.transaction});

  @override
  State<AddUpdateScreen> createState() => _AddUpdateScreenState();
}

class _AddUpdateScreenState extends State<AddUpdateScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  TransactionType _selectedType = TransactionType.income;

  @override
  void initState() {
    super.initState();
    if (widget.transaction != null) {
      _titleController.text = widget.transaction!.title;
      _amountController.text = widget.transaction!.amount.toString();
      _selectedType = widget.transaction!.type;
    }
  }

  Future<void> _save() async {
    final title = _titleController.text.trim();
    final amountText = _amountController.text.trim();
    final amount = double.tryParse(amountText);
    final provider = context.read<TransactionProvider>();

    final updatedTx = MyTransaction(
      id: widget.transaction!.id,
      title: title,
      amount: amount ?? 0.0,
      date: DateTime.now(),
      type: _selectedType,
    );
    await provider.updateTransaction(widget.transaction!.id!, updatedTx);

    await provider.fetchAndSetTransactions(); // รีเฟรชข้อมูล
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('แก้ไขข้อมูล')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: 'ชื่อรายการ'),
            ),
            TextField(
              controller: _amountController,
              decoration: InputDecoration(labelText: 'จำนวนเงิน'),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _save, child: Text('ปรับปรุงข้อมูล')),
          ],
        ),
      ),
    );
  }
}