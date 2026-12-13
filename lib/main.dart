
import 'package:flutter/material.dart';
import 'screens/legend_list_screen.dart';

void main() {
  runApp(const NusaLekaApp());
}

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
      home: const LegendListScreen(),
    );
  }
}
