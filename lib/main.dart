import 'package:bottom_nav_task2/AccountPage.dart';
import 'package:bottom_nav_task2/HomePage.dart';
import 'package:bottom_nav_task2/SearchPage.dart';
import 'package:bottom_nav_task2/SettingsPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const NafisaFinalApp());
}

class NafisaFinalApp extends StatefulWidget {
  const NafisaFinalApp({super.key});

  @override
  State<NafisaFinalApp> createState() => _NafisaFinalAppState();
}

class _NafisaFinalAppState extends State<NafisaFinalApp> {
  bool _isDarkMode = false;

  void _handleThemeChanged(bool isDark) {
    setState(() {
      _isDarkMode = isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF4AA3A2);
    const Color bgColor = Color(0xFFF4FBFB);

    final ThemeData lightTheme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
      scaffoldBackgroundColor: bgColor,
      useMaterial3: true,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
    );

    final ThemeData darkTheme = ThemeData(
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: const Color(0xFF101518),
      useMaterial3: true,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Nafisa Final BottomNav",
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: MainBottomNav(
        isDarkMode: _isDarkMode,
        onThemeChanged: _handleThemeChanged,
      ),
    );
  }
}

class MainBottomNav extends StatefulWidget {
  const MainBottomNav({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<MainBottomNav> createState() => _MainBottomNavState();
}

class _MainBottomNavState extends State<MainBottomNav> {
  int _currentIndex = 0;

  final List<String> _titles = const [
    'الصفحة الرئيسية',
    'صفحة البحث',
    'صفحة الإعدادات',
    'صفحة الحساب',
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const SearchPage(),
      SettingsPage(
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
      const AccountPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex], textDirection: TextDirection.rtl),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey.shade500,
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
