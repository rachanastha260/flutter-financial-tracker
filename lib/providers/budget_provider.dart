import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/budget.dart';
import '../services/database_service.dart';

class BudgetProvider extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  List<Budget> _budgets = [];
  bool _isLoading = false;

  List<Budget> get budgets => _budgets;
  bool get isLoading => _isLoading;

  BudgetProvider() {
    loadBudgets();
  }

  Future<void> loadBudgets() async {
    _isLoading = true;
    notifyListeners();
    try {
      _budgets = await _dbService.getBudgets();
    } catch (e) {
      print('Error loading budgets: $e');
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addBudget({
    required String category,
    required double limit,
  }) async {
    final now = DateTime.now();
    final resetDate = DateTime(now.year, now.month + 1, 1);

    final budget = Budget(
      id: const Uuid().v4(),
      category: category,
      limit: limit,
      createdDate: now,
      resetDate: resetDate,
    );

    try {
      await _dbService.insertBudget(budget);
      _budgets.add(budget);
      notifyListeners();
    } catch (e) {
      print('Error adding budget: $e');
    }
  }

  Future<void> deleteBudget(String id) async {
    try {
      await _dbService.deleteBudget(id);
      _budgets.removeWhere((b) => b.id == id);
      notifyListeners();
    } catch (e) {
      print('Error deleting budget: $e');
    }
  }

  Future<void> updateBudget(Budget budget) async {
    try {
      await _dbService.updateBudget(budget);
      final index = _budgets.indexWhere((b) => b.id == budget.id);
      if (index != -1) {
        _budgets[index] = budget;
        notifyListeners();
      }
    } catch (e) {
      print('Error updating budget: $e');
    }
  }

  Budget? getBudgetForCategory(String category) {
    try {
      return _budgets.firstWhere((b) => b.category == category);
    } catch (e) {
      return null;
    }
  }
}
