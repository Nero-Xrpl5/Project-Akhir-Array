import 'package:flutter/material.dart';
import '../controllers/motor_controller.dart';
import '../controllers/news_controller.dart';
import '../controllers/theme_controller.dart';

import 'motor_view.dart';
import 'news_view.dart';
import 'profile_view.dart';

import 'package:provider/provider.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  int index = 0;

  late MotorController motorC;
  late NewsController newsC;

  @override
  void initState() {
    super.initState();
    motorC = MotorController();
    newsC = NewsController();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      MotorView(controller: motorC), // ← MotorView sekarang menerima controller
      NewsView(controller: newsC),
      const ProfileView(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: index,
        children: pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) {
          setState(() => index = i);
        },
        selectedItemColor: Colors.red.shade700,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.motorcycle), label: "Product"),
          BottomNavigationBarItem(
              icon: Icon(Icons.newspaper), label: "News"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}