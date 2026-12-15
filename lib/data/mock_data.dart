import 'package:flutter/material.dart';
import '../models/finance_models.dart';

class MockFinanceData {
  static const double netWorth = 53860;
  static const double bankAndCashTotal = 25000;
  static const double investmentsTotal = 28860;
  static const double investedPrincipal = 26000;
  static const double investmentGain = 2860;
  static const double monthlyIncome = 15000;
  static const double monthlySpent = 1990;
  static const double monthlySaved = 13010;

  static const List<AccountItem> accounts = [
    AccountItem(
      name: 'HDFC Savings',
      balance: 16500,
      icon: Icons.account_balance_rounded,
      accentColor: Color(0xFF1D4ED8),
    ),
    AccountItem(
      name: 'SBI Account',
      balance: 6350,
      icon: Icons.account_balance_wallet_rounded,
      accentColor: Color(0xFF0284C7),
    ),
    AccountItem(
      name: 'Cash',
      balance: 1450,
      icon: Icons.payments_rounded,
      accentColor: Color(0xFF10B981),
    ),
    AccountItem(
      name: 'UPI Lite',
      balance: 700,
      icon: Icons.bolt_rounded,
      accentColor: Color(0xFF7C3AED),
    ),
  ];

  static const List<BudgetItem> budgets = [
    BudgetItem(
      category: 'Food',
      spent: 340,
      limit: 2000,
      icon: Icons.restaurant_rounded,
      iconBg: Color(0xFFECFDF5),
      iconColor: Color(0xFF059669),
    ),
    BudgetItem(
      category: 'Travel',
      spent: 450,
      limit: 1000,
      icon: Icons.flight_takeoff_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: Color(0xFF2563EB),
    ),
    BudgetItem(
      category: 'Shopping',
      spent: 1200,
      limit: 1500,
      icon: Icons.shopping_bag_rounded,
      iconBg: Color(0xFFFFFBEB),
      iconColor: Color(0xFFD97706),
    ),
  ];

  static const List<TransactionItem> transactions = [
    TransactionItem(
      title: 'Zomato lunch',
      subtitle: 'Today, UPI Lite',
      dateGroup: 'TODAY',
      amount: -340,
      type: TransactionType.expense,
      icon: Icons.restaurant_rounded,
      iconBg: Color(0xFFECFDF5),
      iconColor: Color(0xFF059669),
    ),
    TransactionItem(
      title: 'Freelance payout',
      subtitle: 'Yesterday, HDFC',
      dateGroup: 'YESTERDAY',
      amount: 10000,
      type: TransactionType.income,
      icon: Icons.work_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: Color(0xFF1D4ED8),
    ),
    TransactionItem(
      title: 'HDFC to SBI',
      subtitle: '4 Dec, Transfer',
      dateGroup: '4 DEC',
      amount: 5000,
      type: TransactionType.transfer,
      icon: Icons.swap_horiz_rounded,
      iconBg: Color(0xFFF1F5F9),
      iconColor: Color(0xFF475569),
    ),
    TransactionItem(
      title: 'Metro recharge',
      subtitle: '3 Dec, Travel',
      dateGroup: '3 DEC',
      amount: -450,
      type: TransactionType.expense,
      icon: Icons.directions_subway_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: Color(0xFF2563EB),
    ),
    TransactionItem(
      title: 'Winter hoodie',
      subtitle: '2 Dec, Shopping',
      dateGroup: '2 DEC',
      amount: -1200,
      type: TransactionType.expense,
      icon: Icons.checkroom_rounded,
      iconBg: Color(0xFFFFFBEB),
      iconColor: Color(0xFFD97706),
    ),
    TransactionItem(
      title: 'Internship stipend',
      subtitle: '1 Dec, SBI',
      dateGroup: '1 DEC',
      amount: 5000,
      type: TransactionType.income,
      icon: Icons.business_center_rounded,
      iconBg: Color(0xFFECFDF5),
      iconColor: Color(0xFF059669),
    ),
  ];

  static const List<HoldingItem> holdings = [
    HoldingItem(
      name: 'Flexi Cap SIP',
      subtitle: '₹1,500 monthly',
      value: 15000,
      icon: Icons.show_chart_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: Color(0xFF1D4ED8),
    ),
    HoldingItem(
      name: 'Stocks',
      subtitle: 'Tata Motors, Infosys',
      value: 7500,
      icon: Icons.candlestick_chart_rounded,
      iconBg: Color(0xFFECFDF5),
      iconColor: Color(0xFF059669),
    ),
    HoldingItem(
      name: 'Digital gold',
      subtitle: '0.145 g',
      value: 1150,
      icon: Icons.monetization_on_rounded,
      iconBg: Color(0xFFFFFBEB),
      iconColor: Color(0xFFD97706),
    ),
    HoldingItem(
      name: 'Fixed deposit',
      subtitle: '7.10% a year',
      value: 5210,
      icon: Icons.account_balance_rounded,
      iconBg: Color(0xFFF1F5F9),
      iconColor: Color(0xFF475569),
    ),
  ];

  static const List<SavingsGoalItem> savingsGoals = [
    SavingsGoalItem(
      title: 'Emergency fund',
      saved: 13000,
      target: 20000,
      icon: Icons.health_and_safety_rounded,
      iconBg: Color(0xFFFEF2F2),
      iconColor: Color(0xFFDC2626),
    ),
    SavingsGoalItem(
      title: 'Laptop',
      saved: 15000,
      target: 50000,
      icon: Icons.laptop_mac_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: Color(0xFF1D4ED8),
    ),
  ];

  static const List<Map<String, dynamic>> monthlySpending = [
    {'month': 'Jul', 'amount': 4200.0, 'label': '4.2k'},
    {'month': 'Aug', 'amount': 3800.0, 'label': '3.8k'},
    {'month': 'Sep', 'amount': 5100.0, 'label': '5.1k'},
    {'month': 'Oct', 'amount': 3600.0, 'label': '3.6k'},
    {'month': 'Nov', 'amount': 4400.0, 'label': '4.4k'},
    {'month': 'Dec', 'amount': 2000.0, 'label': '2.0k'},
  ];

  static const List<UpcomingBillItem> upcomingBills = [
    UpcomingBillItem(
      title: 'Flexi Cap SIP',
      dueDate: '15 Dec',
      amount: 1500,
      icon: Icons.trending_up_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: Color(0xFF1D4ED8),
    ),
    UpcomingBillItem(
      title: 'Phone recharge',
      dueDate: '18 Dec',
      amount: 299,
      icon: Icons.smartphone_rounded,
      iconBg: Color(0xFFF1F5F9),
      iconColor: Color(0xFF475569),
    ),
    UpcomingBillItem(
      title: 'Internet',
      dueDate: '22 Dec',
      amount: 599,
      icon: Icons.wifi_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: Color(0xFF0284C7),
    ),
  ];
}
