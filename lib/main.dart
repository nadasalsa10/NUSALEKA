import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/favorite_provider.dart';
import 'screens/sign_in_screen.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const NusaLekaApp());
}

/// Widget akar aplikasi NUSALEKA yang mengatur tema dan halaman awal.
class NusaLekaApp extends StatelessWidget {
  const NusaLekaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'NUSALEKA',
        theme: ThemeData(
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: const Color(0xFFFFF9EF),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF8B5E3C),
            surface: const Color(0xFFFFF9EF),
          ),
        ),
        home: const AuthWrapper(),
      ),
    );
  }
}

/// Mengarahkan pengguna ke MainScreen jika sudah login, atau SignInScreen jika belum.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = context.watch<AuthProvider>().isLoggedIn;
    return isLoggedIn ? const MainScreen() : const SignInScreen();
  }
}