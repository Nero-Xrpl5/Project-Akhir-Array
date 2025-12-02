/*
  splash_screen.dart
  - Tampilan pembuka aplikasi (splash).
  - Biasanya digunakan untuk brand/logo dan inisialisasi singkat.
  - Disini kita menunggu 2 detik lalu pindah ke HomeView.
*/

import 'package:flutter/material.dart';
import 'pages/main_view.dart' as main_view;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Setelah 2 detik, pindah ke halaman utama (HomeView)
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const main_view.MainView()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // Halaman splash sederhana: background merah + ikon motor
    return Scaffold(
      backgroundColor: Colors.red.shade800,
      body: const Center(
        child: Icon(Icons.motorcycle, size: 120, color: Colors.white),
      ),
    );
  }
}
