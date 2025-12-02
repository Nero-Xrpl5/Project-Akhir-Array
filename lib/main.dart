import 'package:flutter/material.dart';
import 'package:project_array/pages/main_view.dart';
import 'package:project_array/pages/profile_view.dart';
import 'package:project_array/pages/splash_view.dart';
import 'package:provider/provider.dart';
import 'controllers/theme_controller.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeController>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme.isDark ? ThemeData.dark() : ThemeData.light(),
      home: const SplashView(), // ← Tidak perlu controller di sini
      routes: {
        '/main': (context) => const MainView(), // ← Tidak perlu controller di sini
        '/profile': (context) => const ProfileView(), // ← Tidak perlu controller di sini
      },
    );
  }
}