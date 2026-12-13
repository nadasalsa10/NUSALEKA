import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const NusaLekaApp());
}

/// Widget akar aplikasi NUSALEKA yang mengatur tema dan halaman awal.
class NusaLekaApp extends StatelessWidget {
  const NusaLekaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NUSALEKA',
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFFFF9EF),
      ),
      home: const MainScreen(),
    );
  }
}
