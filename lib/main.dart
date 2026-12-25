import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/welcome_screen.dart';

void main() => runApp(const MetroMnyApp());

class MetroMnyApp extends StatelessWidget {
  const MetroMnyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: AppTheme.appName,
    theme: AppTheme.light,
    home: const WelcomeScreen(),
  );
}
