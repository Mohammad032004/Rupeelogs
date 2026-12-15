import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../data/mock_data.dart';

class InvestScreen extends StatelessWidget {
  const InvestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          children: [
            Row(
              children: [
                Text('Investments', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22)),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.add_rounded)),
              ],
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Current value', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          CurrencyFormatter.format(MockFinanceData.investmentsTotal),
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 26),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: AppColors.emeraldBg, borderRadius: BorderRadius.circular(20)),
                          child: const Text(
                            '+₹2,860 (+11.0%)',
                            style: TextStyle(color: Color(0xFF047857), fontWeight: FontWeight.w700, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'On ${CurrencyFormatter.format(MockFinanceData.investedPrincipal)} invested',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
                    ),
                    const SizedBox(height: 14),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: SizedBox(
                        height: 8,
                        child: Row(
                          children: const [
                            Expanded(flex: 52, child: ColoredBox(color: AppColors.primary)),
                            SizedBox(width: 2),
                            Expanded(flex: 26, child: ColoredBox(color: AppColors.emerald)),
                            SizedBox(width: 2),
                            Expanded(flex: 4, child: ColoredBox(color: AppColors.amber)),
                            SizedBox(width: 2),
                            Expanded(flex: 18, child: ColoredBox(color: Color(0xFF64748B))),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        _LegendDot(color: AppColors.primary, label: 'MF'),
                        _LegendDot(color: AppColors.emerald, label: 'Stocks'),
                        _LegendDot(color: AppColors.amber, label: 'Gold'),
                        _LegendDot(color: Color(0xFF64748B), label: 'FD'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Text('Holdings', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15)),
                const Spacer(),
                const Text('See all', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 12.5)),
              ],
            ),
            const SizedBox(height: 10),
            ...MockFinanceData.holdings.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(color: item.iconBg, borderRadius: BorderRadius.circular(10)),
                          child: Icon(item.icon, color: item.iconColor, size: 18),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                              Text(item.subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12)),
                            ],
                          ),
                        ),
                        Text(CurrencyFormatter.format(item.value), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('Savings goals', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15)),
                const Spacer(),
                const Text('See all', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 12.5)),
              ],
            ),
            const SizedBox(height: 10),
            ...MockFinanceData.savingsGoals.map((goal) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: goal.iconBg, borderRadius: BorderRadius.circular(10)),
                              child: Icon(goal.icon, color: goal.iconColor, size: 18),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(goal.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                  Text(
                                    '${CurrencyFormatter.format(goal.saved)} of ${CurrencyFormatter.format(goal.target)}',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                            Text('${goal.percentage}%', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5, color: AppColors.primary)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: goal.progress,
                            minHeight: 6,
                            backgroundColor: AppColors.border,
                            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                          ),
                        ),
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

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
