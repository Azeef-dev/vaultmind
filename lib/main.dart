import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/home_shell.dart';

void main() => runApp(const VaultMindApp());

class VaultMindApp extends StatelessWidget {
  const VaultMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VaultMind',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const HomeShell(),
    );
  }
}