import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/mock_data.dart';
import '../models/finance_models.dart';

class FinanceController extends ChangeNotifier {
  static const String _txStorageKey = 'rupeelog_transactions_v1';
  static const String _accountsStorageKey = 'rupeelog_accounts_v1';
  static const String _hideBalanceKey = 'rupeelog_hide_balance_v1';

  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  List<AccountItem> _accounts = List.of(MockFinanceData.accounts);
  List<TransactionItem> _transactions = List.of(MockFinanceData.transactions);
  bool _hideBalances = false;

  List<AccountItem> get accounts => List.unmodifiable(_accounts);
  List<TransactionItem> get transactions => List.unmodifiable(_transactions);
  bool get hideBalances => _hideBalances;

  double get bankAndCashTotal =>
      _accounts.fold(0.0, (sum, item) => sum + item.balance);

  double get investmentsTotal => MockFinanceData.investmentsTotal;

  double get netWorth => bankAndCashTotal + investmentsTotal;

  double get monthlyIncome => _transactions
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (sum, t) => sum + t.amount.abs());

  double get monthlySpent => _transactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0.0, (sum, t) => sum + t.amount.abs());

  double get monthlySaved => (monthlyIncome - monthlySpent).clamp(0.0, double.infinity);

  List<BudgetItem> get budgets {
    return MockFinanceData.budgets.map((b) {
      final categorySpent = _transactions
          .where((t) =>
              t.type == TransactionType.expense &&
              t.subtitle.toLowerCase().contains(b.category.toLowerCase()))
          .fold(0.0, (sum, t) => sum + t.amount.abs());

      return BudgetItem(
        category: b.category,
        spent: categorySpent > 0 ? categorySpent : b.spent,
        limit: b.limit,
        icon: b.icon,
        iconBg: b.iconBg,
        iconColor: b.iconColor,
      );
    }).toList();
  }

  Future<void> loadFromStorage() async {
    try {
      final savedHide = await _prefs.getBool(_hideBalanceKey);
      if (savedHide != null) _hideBalances = savedHide;

      final savedAccountsJson = await _prefs.getString(_accountsStorageKey);
      if (savedAccountsJson != null) {
        final List decoded = jsonDecode(savedAccountsJson);
        _accounts = decoded.map((e) {
          final template = MockFinanceData.accounts.firstWhere(
            (a) => a.name == e['name'],
            orElse: () => MockFinanceData.accounts.first,
          );
          return AccountItem(
            name: e['name'] as String,
            balance: (e['balance'] as num).toDouble(),
            icon: template.icon,
            accentColor: template.accentColor,
          );
        }).toList();
      }

      final savedTxJson = await _prefs.getString(_txStorageKey);
      if (savedTxJson != null) {
        final List decoded = jsonDecode(savedTxJson);
        _transactions = decoded.map((e) {
          final type = TransactionType.values.firstWhere(
            (t) => t.name == e['type'],
            orElse: () => TransactionType.expense,
          );
          return TransactionItem(
            title: e['title'] as String,
            subtitle: e['subtitle'] as String,
            dateGroup: e['dateGroup'] as String,
            amount: (e['amount'] as num).toDouble(),
            type: type,
            icon: _iconForCategory(e['category'] as String? ?? 'Food', type),
            iconBg: _bgForType(type),
            iconColor: _colorForType(type),
          );
        }).toList();
      }
      notifyListeners();
    } catch (_) {
      // Fallback to default seed data on first run
    }
  }

  Future<void> toggleHideBalances([bool? value]) async {
    _hideBalances = value ?? !_hideBalances;
    notifyListeners();
    await _prefs.setBool(_hideBalanceKey, _hideBalances);
  }

  Future<void> addEntry({
    required String entryType,
    required double amount,
    required String category,
    required String accountName,
    required String note,
  }) async {
    if (amount <= 0) return;

    final TransactionType txType = switch (entryType) {
      'Income' => TransactionType.income,
      'Transfer' => TransactionType.transfer,
      _ => TransactionType.expense,
    };

    final signedAmount = txType == TransactionType.expense ? -amount : amount;
    final cleanTitle = note.trim().isEmpty ? category : note.trim();
    final subtitle = txType == TransactionType.expense
        ? 'Today, $category ($accountName)'
        : 'Today, $accountName';

    final newTx = TransactionItem(
      title: cleanTitle,
      subtitle: subtitle,
      dateGroup: 'TODAY',
      amount: signedAmount,
      type: txType,
      icon: _iconForCategory(category, txType),
      iconBg: _bgForType(txType),
      iconColor: _colorForType(txType),
    );

    _transactions = [newTx, ..._transactions];

    _accounts = _accounts.map((acc) {
      if (acc.name != accountName) return acc;
      final updatedBalance = txType == TransactionType.income
          ? acc.balance + amount
          : (acc.balance - amount).clamp(0.0, double.infinity);
      return AccountItem(
        name: acc.name,
        balance: updatedBalance,
        icon: acc.icon,
        accentColor: acc.accentColor,
      );
    }).toList();

    notifyListeners();
    await _persistAll();
  }

  Future<void> resetDemoData() async {
    _accounts = List.of(MockFinanceData.accounts);
    _transactions = List.of(MockFinanceData.transactions);
    _hideBalances = false;
    notifyListeners();
    await _prefs.clear(allowList: {_txStorageKey, _accountsStorageKey, _hideBalanceKey});
  }

  Future<void> _persistAll() async {
    final accPayload = _accounts
        .map((a) => {'name': a.name, 'balance': a.balance})
        .toList();
    final txPayload = _transactions
        .map((t) => {
              'title': t.title,
              'subtitle': t.subtitle,
              'dateGroup': t.dateGroup,
              'amount': t.amount,
              'type': t.type.name,
              'category': t.subtitle,
            })
        .toList();

    await _prefs.setString(_accountsStorageKey, jsonEncode(accPayload));
    await _prefs.setString(_txStorageKey, jsonEncode(txPayload));
  }

  static IconData _iconForCategory(String category, TransactionType type) {
    if (type == TransactionType.income) return Icons.work_rounded;
    if (type == TransactionType.transfer) return Icons.swap_horiz_rounded;
    final lower = category.toLowerCase();
    if (lower.contains('food')) return Icons.restaurant_rounded;
    if (lower.contains('travel')) return Icons.flight_takeoff_rounded;
    if (lower.contains('shop')) return Icons.shopping_bag_rounded;
    if (lower.contains('bill')) return Icons.receipt_rounded;
    return Icons.payments_rounded;
  }

  static Color _bgForType(TransactionType type) {
    return switch (type) {
      TransactionType.income => const Color(0xFFECFDF5),
      TransactionType.transfer => const Color(0xFFF1F5F9),
      TransactionType.expense => const Color(0xFFEFF6FF),
    };
  }

  static Color _colorForType(TransactionType type) {
    return switch (type) {
      TransactionType.income => const Color(0xFF059669),
      TransactionType.transfer => const Color(0xFF475569),
      TransactionType.expense => const Color(0xFF1D4ED8),
    };
  }
}
