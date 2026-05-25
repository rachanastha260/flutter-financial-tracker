import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/transaction.dart';
import '../providers/transaction_provider.dart';

class AddTransactionDialog extends StatefulWidget {
  final Transaction? transaction;

  const AddTransactionDialog({Key? key, this.transaction}) : super(key: key);

  @override
  State<AddTransactionDialog> createState() => _AddTransactionDialogState();
}

class _AddTransactionDialogState extends State<AddTransactionDialog> {
  late TextEditingController _titleController;
  late TextEditingController _amountController;
  late TextEditingController _descriptionController;
  late DateTime _selectedDate;
  late TransactionType _transactionType;
  late String _selectedCategory;
  late String _paymentMethod;

  @override
  void initState() {
    super.initState();
    if (widget.transaction != null) {
      _titleController = TextEditingController(text: widget.transaction!.title);
      _amountController = TextEditingController(
          text: widget.transaction!.amount.toString());
      _descriptionController = TextEditingController(
          text: widget.transaction!.description ?? '');
      _selectedDate = widget.transaction!.date;
      _transactionType = widget.transaction!.type;
      _selectedCategory = widget.transaction!.category;
      _paymentMethod = widget.transaction!.paymentMethod ?? 'Cash';
    } else {
      _titleController = TextEditingController();
      _amountController = TextEditingController();
      _descriptionController = TextEditingController();
      _selectedDate = DateTime.now();
      _transactionType = TransactionType.expense;
      _selectedCategory = 'Food & Dining';
      _paymentMethod = 'Cash';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categories = _transactionType == TransactionType.income
        ? incomeCategories
        : expenseCategories;

    return AlertDialog(
      title: Text(
          widget.transaction == null ? 'Add Transaction' : 'Edit Transaction'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Transaction Type
            SegmentedButton<TransactionType>(
              segments: const <ButtonSegment<TransactionType>>[
                ButtonSegment<TransactionType>(
                  value: TransactionType.income,
                  label: Text('Income'),
                ),
                ButtonSegment<TransactionType>(
                  value: TransactionType.expense,
                  label: Text('Expense'),
                ),
              ],
              selected: <TransactionType>{_transactionType},
              onChanged: (Set<TransactionType> newSelection) {
                setState(() {
                  _transactionType = newSelection.first;
                  _selectedCategory = categories.first;
                });
              },
            ),
            const SizedBox(height: 16),
            // Title
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: 'Enter title',
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            // Amount
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                hintText: 'Enter amount',
                labelText: 'Amount',
                prefixText: '\\$ ',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            // Category Dropdown
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              items: categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value ?? _selectedCategory;
                });
              },
            ),
            const SizedBox(height: 16),
            // Date Picker
            InkWell(
              onTap: () async {
                final selectedDate = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (selectedDate != null) {
                  setState(() {
                    _selectedDate = selectedDate;
                  });
                }
              },
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Date',
                  border: OutlineInputBorder(),
                ),
                child: Text(
                  _selectedDate.toString().split(' ')[0],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Payment Method
            DropdownButtonFormField<String>(
              value: _paymentMethod,
              decoration: const InputDecoration(
                labelText: 'Payment Method',
                border: OutlineInputBorder(),
              ),
              items: ['Cash', 'Card', 'Bank Transfer', 'Digital Wallet']
                  .map((method) {
                return DropdownMenuItem<String>(
                  value: method,
                  child: Text(method),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _paymentMethod = value ?? _paymentMethod;
                });
              },
            ),
            const SizedBox(height: 16),
            // Description
            TextField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Enter description (optional)',
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => _saveTransaction(context),
          child: const Text('Save'),
        ),
      ],
    );
  }

  void _saveTransaction(BuildContext context) {
    if (_titleController.text.isEmpty || _amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    final provider = context.read<TransactionProvider>();

    if (widget.transaction == null) {
      provider.addTransaction(
        title: _titleController.text,
        amount: double.parse(_amountController.text),
        date: _selectedDate,
        category: _selectedCategory,
        type: _transactionType,
        description: _descriptionController.text.isEmpty
            ? null
            : _descriptionController.text,
        paymentMethod: _paymentMethod,
      );
    } else {
      provider.updateTransaction(
        widget.transaction!.copyWith(
          title: _titleController.text,
          amount: double.parse(_amountController.text),
          date: _selectedDate,
          category: _selectedCategory,
          type: _transactionType,
          description: _descriptionController.text.isEmpty
              ? null
              : _descriptionController.text,
          paymentMethod: _paymentMethod,
        ),
      );
    }

    Navigator.pop(context);
  }
}
