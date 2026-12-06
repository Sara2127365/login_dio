import 'package:flutter/material.dart';

import 'core/di/injection.dart';
import 'core/styles/color_manager.dart';
import 'features/auth/presentation/pages/login_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clean Architecture Login',
      theme: ThemeData(
        scaffoldBackgroundColor: ColorManager.scaffoldBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ColorManager.primary,
          primary: ColorManager.primary,
          onPrimary: ColorManager.onPrimary,
          primaryContainer: ColorManager.primaryContainer,
          onPrimaryContainer: ColorManager.onPrimaryContainer,
          error: ColorManager.error,
        ),
      ),
      home: const LoginPage(),
    );
  }
}
