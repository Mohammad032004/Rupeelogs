import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/mock_data.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  int _selectedMonthIndex = 5;

  @override
  Widget build(BuildContext context) {
    const double maxSpend = 5500;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          children: [
            Row(
              children: [
                Text('Insights', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: const [
                      Text('December 2026', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
                      SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down_rounded, size: 16),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Monthly spending', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14.5)),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 145,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(MockFinanceData.monthlySpending.length, (index) {
                          final item = MockFinanceData.monthlySpending[index];
                          final amount = item['amount'] as double;
                          final isSelected = index == _selectedMonthIndex;
                          final barHeight = (amount / maxSpend) * 100;

                          return GestureDetector(
                            onTap: () => setState(() => _selectedMonthIndex = index),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  item['label'] as String,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                    color: isSelected ? AppColors.primary : AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 220),
                                  width: 34,
                                  height: barHeight,
                                  decoration: BoxDecoration(
                                    color: isSelected ? AppColors.primary : const Color(0xFF93A8C8),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  item['month'] as String,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                    color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(color: AppColors.emeraldBg, borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.savings_rounded, color: AppColors.emerald, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Savings rate', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                          Text('Saved ₹13,010 of ₹15,000', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12)),
                        ],
                      ),
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: const [
                        SizedBox(
                          width: 38,
                          height: 38,
                          child: CircularProgressIndicator(
                            value: 0.87,
                            strokeWidth: 4,
                            backgroundColor: AppColors.border,
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                          ),
                        ),
                        Text('87%', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.checkroom_rounded, color: AppColors.primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Biggest expense', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                          Text('Winter hoodie', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12)),
                        ],
                      ),
                    ),
                    const Text('₹1,200', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(color: AppColors.amberBg, borderRadius: BorderRadius.circular(10)),
                      child: const Icon(Icons.warning_amber_rounded, color: AppColors.amber, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Watch out', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                          Text('Shopping budget used', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: AppColors.amberBg, borderRadius: BorderRadius.circular(12)),
                      child: const Text('80%', style: TextStyle(color: Color(0xFFB45309), fontWeight: FontWeight.w700, fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text('Upcoming bills', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15)),
            const SizedBox(height: 10),
            ...MockFinanceData.upcomingBills.map((bill) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: bill.iconBg, borderRadius: BorderRadius.circular(10)),
                          child: Icon(bill.icon, color: bill.iconColor, size: 18),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Text(bill.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14))),
                        Text('${bill.dueDate}  •  ', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12)),
                        Text(CurrencyFormatter.format(bill.amount), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
