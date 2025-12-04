import 'package:flutter/material.dart';
import 'package:textfield_task1/HomePage.dart';

void main() {
  runApp(const TextFieldTaskApp());
}

class TextFieldTaskApp extends StatelessWidget {
  const TextFieldTaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF00897B);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "TextField Task",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF2F4F5),
      ),
      home: const HomePage(),
    );
  }
}
