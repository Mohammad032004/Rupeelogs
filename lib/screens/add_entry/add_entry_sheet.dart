import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../state/finance_controller.dart';

class AddEntrySheet extends StatefulWidget {
  final FinanceController controller;

  const AddEntrySheet({super.key, required this.controller});

  @override
  State<AddEntrySheet> createState() => _AddEntrySheetState();
}

class _AddEntrySheetState extends State<AddEntrySheet> {
  String _entryType = 'Expense';
  final TextEditingController _amountController = TextEditingController(text: '');
  final TextEditingController _noteController = TextEditingController(text: '');
  String _selectedCategory = 'Food';
  String _selectedAccount = 'UPI Lite';

  final List<String> _types = ['Expense', 'Income', 'Transfer', 'Invest'];
  final List<String> _categories = ['Food', 'Travel', 'Shopping', 'Bills', 'Freelance', 'SIP'];
  final List<String> _accounts = ['UPI Lite', 'HDFC Savings', 'SBI Account', 'Cash'];

  void _addQuickAmount(int delta) {
    final current = int.tryParse(_amountController.text.replaceAll(',', '')) ?? 0;
    setState(() {
      _amountController.text = (current + delta).toString();
    });
  }

  Future<void> _handleSave() async {
    final parsed = double.tryParse(_amountController.text.replaceAll(',', '')) ?? 0;
    if (parsed <= 0) return;

    await widget.controller.addEntry(
      entryType: _entryType,
      amount: parsed,
      category: _selectedCategory,
      accountName: _selectedAccount,
      note: _noteController.text,
    );
    if (mounted) Navigator.pop(context);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + bottomInset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(4)),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('Add entry', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 18)),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded, color: AppColors.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: _types.map((type) {
                final selected = _entryType == type;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: GestureDetector(
                      onTap: () => setState(() => _entryType = type),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected ? AppColors.primaryDark : AppColors.background,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          type,
                          style: TextStyle(
                            color: selected ? Colors.white : AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('₹', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                IntrinsicWidth(
                  child: TextField(
                    controller: _amountController,
                    autofocus: true,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                    decoration: const InputDecoration(
                      hintText: '0',
                      hintStyle: TextStyle(color: AppColors.textSecondary),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _PickerCard(
              label: 'Category',
              value: _selectedCategory,
              icon: Icons.category_rounded,
              iconColor: AppColors.emerald,
              onTap: () {
                final nextIdx = (_categories.indexOf(_selectedCategory) + 1) % _categories.length;
                setState(() => _selectedCategory = _categories[nextIdx]);
              },
            ),
            const SizedBox(height: 10),
            _PickerCard(
              label: _entryType == 'Income' ? 'Deposit to' : 'Paid from',
              value: _selectedAccount,
              icon: Icons.account_balance_wallet_rounded,
              iconColor: AppColors.primary,
              onTap: () {
                final nextIdx = (_accounts.indexOf(_selectedAccount) + 1) % _accounts.length;
                setState(() => _selectedAccount = _accounts[nextIdx]);
              },
            ),
            const SizedBox(height: 10),
            const _PickerCard(
              label: 'Date',
              value: '15 December 2026',
              icon: Icons.calendar_today_rounded,
              iconColor: AppColors.textSecondary,
              showChevron: false,
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Note', style: TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.edit_outlined, size: 16, color: AppColors.textSecondary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _noteController,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                          decoration: const InputDecoration(
                            hintText: 'Add a note (e.g., Zomato lunch)',
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [100, 500, 1000].map((amt) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    label: Text('+₹${amt == 1000 ? '1,000' : amt}'),
                    onPressed: () => _addQuickAmount(amt),
                    backgroundColor: AppColors.background,
                    labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5, color: AppColors.textPrimary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: AppColors.border),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _handleSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryDark,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Save entry', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PickerCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;
  final bool showChevron;

  const _PickerCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    this.onTap,
    this.showChevron = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(icon, size: 17, color: iconColor),
                      const SizedBox(width: 8),
                      Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
            if (showChevron) const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
