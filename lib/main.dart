import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'presentation/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NaveenPortfolioApp());
}

class NaveenPortfolioApp extends StatelessWidget {
  const NaveenPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NAVEEN PORTFOLIO | Creative Developer & Flutter Architect',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}
