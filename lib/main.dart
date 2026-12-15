import 'package:flutter/material.dart';
import 'Screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Batik Nusantara',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B2A4A),
          primary: const Color(0xFF1B2A4A),
          secondary: const Color(0xFFC88A36),
        ),
        scaffoldBackgroundColor: const Color(0xFFFAF6EE),
      ),
      home: const MainScreen(),
    );
  }
}