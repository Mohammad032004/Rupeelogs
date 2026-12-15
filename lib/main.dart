import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'navigation/main_shell.dart';
import 'state/finance_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = FinanceController();
  await controller.loadFromStorage();
  runApp(RupeeLogApp(controller: controller));
}

class RupeeLogApp extends StatelessWidget {
  final FinanceController controller;

  const RupeeLogApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RupeeLog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: MainShell(controller: controller),
    );
  }
}
