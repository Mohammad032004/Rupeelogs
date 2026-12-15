import 'package:flutter/material.dart';

class AccountItem {
  final String name;
  final double balance;
  final IconData icon;
  final Color accentColor;

  const AccountItem({
    required this.name,
    required this.balance,
    required this.icon,
    required this.accentColor,
  });
}

class BudgetItem {
  final String category;
  final double spent;
  final double limit;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;

  const BudgetItem({
    required this.category,
    required this.spent,
    required this.limit,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });

  double get progress => (spent / limit).clamp(0.0, 1.0);
  int get percentage => ((spent / limit) * 100).round();
}

enum TransactionType { expense, income, transfer }

class TransactionItem {
  final String title;
  final String subtitle;
  final String dateGroup;
  final double amount;
  final TransactionType type;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;

  const TransactionItem({
    required this.title,
    required this.subtitle,
    required this.dateGroup,
    required this.amount,
    required this.type,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });
}

class HoldingItem {
  final String name;
  final String subtitle;
  final double value;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;

  const HoldingItem({
    required this.name,
    required this.subtitle,
    required this.value,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });
}

class SavingsGoalItem {
  final String title;
  final double saved;
  final double target;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;

  const SavingsGoalItem({
    required this.title,
    required this.saved,
    required this.target,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });

  double get progress => (saved / target).clamp(0.0, 1.0);
  int get percentage => ((saved / target) * 100).round();
}

class UpcomingBillItem {
  final String title;
  final String dueDate;
  final double amount;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;

  const UpcomingBillItem({
    required this.title,
    required this.dueDate,
    required this.amount,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });
}
