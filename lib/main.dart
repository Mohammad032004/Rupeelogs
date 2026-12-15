import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'navigation/main_shell.dart';

void main() {
  runApp(const RupeeLogApp());
}

class RupeeLogApp extends StatelessWidget {
  const RupeeLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RupeeLog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainShell(),
    );
  }
}
