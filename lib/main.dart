import 'package:bottomnav_task/AccountPage.dart';
import 'package:bottomnav_task/HomePage.dart';
import 'package:bottomnav_task/SearchPage.dart';
import 'package:bottomnav_task/SettingsPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const NafisaApp());
}

class NafisaApp extends StatelessWidget {
  const NafisaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFE91E63);
    const Color bgColor = Color(0xFFFFF7FB);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "BottomNav Task - Nafisa",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        scaffoldBackgroundColor: bgColor,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainBottomNav(),
    );
  }
}

class MainBottomNav extends StatefulWidget {
  const MainBottomNav({super.key});

  @override
  State<MainBottomNav> createState() => _MainBottomNavState();
}

class _MainBottomNavState extends State<MainBottomNav> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    SearchPage(),
    SettingsPage(),
    AccountPage(),
  ];

  final List<String> _titles = const [
    'الصفحة الرئيسية',
    'صفحة البحث',
    'صفحة الإعدادات',
    'صفحة الحساب',
  ];

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFE91E63);

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex], textDirection: TextDirection.rtl),
        centerTitle: true,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey.shade700,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "الرئيسية",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "البحث"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: "الإعدادات",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "الحساب",
          ),
        ],
      ),
    );
  }
}
