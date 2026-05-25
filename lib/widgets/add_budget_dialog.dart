import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/transaction.dart';
import '../providers/budget_provider.dart';

class AddBudgetDialog extends StatefulWidget {
  const AddBudgetDialog({Key? key}) : super(key: key);

  @override
  State<AddBudgetDialog> createState() => _AddBudgetDialogState();
}

class _AddBudgetDialogState extends State<AddBudgetDialog> {
  late String _selectedCategory;
  late TextEditingController _limitController;

  @override
  void initState() {
    super.initState();
    _selectedCategory = expenseCategories.first;
    _limitController = TextEditingController();
  }

  @override
  void dispose() {
    _limitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create Budget'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            value: _selectedCategory,
            decoration: const InputDecoration(
              labelText: 'Category',
              border: OutlineInputBorder(),
            ),
            items: expenseCategories.map((category) {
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
          TextField(
            controller: _limitController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              hintText: 'Enter budget limit',
              labelText: 'Budget Limit',
              prefixText: '\\$ ',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () => _saveBudget(context),
          child: const Text('Create'),
        ),
      ],
    );
  }

  void _saveBudget(BuildContext context) {
    if (_limitController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a budget limit')),
      );
      return;
    }

    context.read<BudgetProvider>().addBudget(
      category: _selectedCategory,
      limit: double.parse(_limitController.text),
    );

    Navigator.pop(context);
  }
}
