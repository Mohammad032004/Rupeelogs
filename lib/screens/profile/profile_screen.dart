import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _hideBalances = false;
  bool _remindersOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          children: [
            Text('Profile', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22)),
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 22,
                      backgroundColor: Color(0xFFDBEAFE),
                      child: Text('IA', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Signed in as', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                          Text('Irfan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Edit profile', style: TextStyle(fontSize: 12.5, color: AppColors.textPrimary)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Money setup', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14.5)),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  _SettingsRow(
                    icon: Icons.account_balance_rounded,
                    title: 'Bank accounts',
                    trailing: const Text('4', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  const _SettingsRow(
                    icon: Icons.category_rounded,
                    title: 'Categories and budgets',
                    trailing: Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  const _SettingsRow(
                    icon: Icons.flag_rounded,
                    title: 'Savings goals',
                    trailing: Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text('App settings', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14.5)),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  const _SettingsRow(
                    icon: Icons.light_mode_outlined,
                    title: 'Theme',
                    trailing: Text('Light', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  _SettingsRow(
                    icon: Icons.visibility_off_outlined,
                    title: 'Hide balances',
                    trailing: Switch(
                      value: _hideBalances,
                      activeThumbColor: AppColors.primary,
                      onChanged: (val) => setState(() => _hideBalances = val),
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  const _SettingsRow(
                    icon: Icons.fingerprint_rounded,
                    title: 'App lock',
                    trailing: Text('Fingerprint', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  _SettingsRow(
                    icon: Icons.notifications_active_outlined,
                    title: 'Reminders',
                    trailing: Switch(
                      value: _remindersOn,
                      activeThumbColor: AppColors.primary,
                      onChanged: (val) => setState(() => _remindersOn = val),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text('Your data', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14.5)),
            const SizedBox(height: 8),
            Card(
              child: const _SettingsRow(
                icon: Icons.download_rounded,
                title: 'Export CSV / Backup data',
                trailing: Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget trailing;

  const _SettingsRow({required this.icon, required this.title, required this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500))),
          trailing,
        ],
      ),
    );
  }
}
