import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/currency_formatter.dart';
import '../../models/finance_models.dart';
import '../../state/finance_controller.dart';

class HomeScreen extends StatelessWidget {
  final FinanceController controller;
  final VoidCallback onSeeAllActivity;

  const HomeScreen({
    super.key,
    required this.controller,
    required this.onSeeAllActivity,
  });

  Color _budgetColor(int pct) {
    if (pct >= 90) return AppColors.coral;
    if (pct >= 70) return AppColors.amber;
    return AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final hide = controller.hideBalances;
        final recentTx = controller.transactions.take(3).toList();

        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: Color(0xFFDBEAFE),
                      child: Text('IA', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 13)),
                    ),
                    const SizedBox(width: 10),
                    Text('Hi Irfan 👋', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 18)),
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primaryDark, AppColors.primary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('Net worth', style: TextStyle(color: Colors.white70, fontSize: 13)),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text('↗ +5.7%', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            CurrencyFormatter.format(controller.netWorth, hideBalance: hide),
                            style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: () => controller.toggleHideBalances(),
                            child: Icon(
                              hide ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                              color: Colors.white70,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Bank & Cash: ${CurrencyFormatter.format(controller.bankAndCashTotal, hideBalance: hide)}   •   Investments: ${CurrencyFormatter.format(controller.investmentsTotal, hideBalance: hide)}',
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _SectionHeader(title: 'Accounts', actionLabel: 'See all', onTap: () {}),
                const SizedBox(height: 10),
                SizedBox(
                  height: 92,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.accounts.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final acc = controller.accounts[index];
                      return Container(
                        width: 118,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: acc.accentColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(acc.icon, size: 16, color: acc.accentColor),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(acc.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 11)),
                                const SizedBox(height: 2),
                                Text(
                                  CurrencyFormatter.format(acc.balance, hideBalance: hide),
                                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Text('Monthly Summary', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _SummaryPill(
                        label: 'Income',
                        amount: CurrencyFormatter.format(controller.monthlyIncome, hideBalance: hide),
                        bgColor: AppColors.emeraldBg,
                        textColor: const Color(0xFF047857),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _SummaryPill(
                        label: 'Spent',
                        amount: CurrencyFormatter.format(controller.monthlySpent, hideBalance: hide),
                        bgColor: AppColors.coralBg,
                        textColor: const Color(0xFFB91C1C),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _SummaryPill(
                        label: 'Saved',
                        amount: CurrencyFormatter.format(controller.monthlySaved, hideBalance: hide),
                        bgColor: const Color(0xFFEFF6FF),
                        textColor: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _SectionHeader(title: 'December Budgets', actionLabel: 'See all', onTap: () {}),
                const SizedBox(height: 10),
                ...controller.budgets.map((budget) {
                  final barColor = _budgetColor(budget.percentage);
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
                                  decoration: BoxDecoration(color: budget.iconBg, borderRadius: BorderRadius.circular(10)),
                                  child: Icon(budget.icon, color: budget.iconColor, size: 18),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(budget.category, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                      Text(
                                        '${CurrencyFormatter.format(budget.spent, hideBalance: hide)} of ${CurrencyFormatter.format(budget.limit, hideBalance: hide)}',
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                                Text('${budget.percentage}%', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5, color: barColor)),
                              ],
                            ),
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: LinearProgressIndicator(
                                value: budget.progress,
                                minHeight: 6,
                                backgroundColor: const Color(0xFFE2E8F0),
                                valueColor: AlwaysStoppedAnimation<Color>(barColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 10),
                _SectionHeader(title: 'Recent Activity', actionLabel: 'See all', onTap: onSeeAllActivity),
                const SizedBox(height: 10),
                ...recentTx.map((tx) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _TransactionTile(item: tx, hideBalance: hide),
                    )),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback onTap;

  const _SectionHeader({required this.title, required this.actionLabel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15)),
        const Spacer(),
        GestureDetector(
          onTap: onTap,
          child: Text(actionLabel, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 12.5)),
        ),
      ],
    );
  }
}

class _SummaryPill extends StatelessWidget {
  final String label;
  final String amount;
  final Color bgColor;
  final Color textColor;

  const _SummaryPill({required this.label, required this.amount, required this.bgColor, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10)),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text('$label: $amount', style: TextStyle(color: textColor, fontWeight: FontWeight.w700, fontSize: 11.5)),
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final TransactionItem item;
  final bool hideBalance;

  const _TransactionTile({required this.item, required this.hideBalance});

  @override
  Widget build(BuildContext context) {
    final isIncome = item.type == TransactionType.income;
    final amountColor = isIncome ? AppColors.emerald : AppColors.textPrimary;

    return Card(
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
                  Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  Text(item.subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12)),
                ],
              ),
            ),
            Text(
              CurrencyFormatter.format(
                item.amount,
                hideBalance: hideBalance,
                showSign: item.type != TransactionType.transfer,
              ),
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: amountColor),
            ),
          ],
        ),
      ),
    );
  }
}
