import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _userName = '';
  String _userEmail = '';

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;

  AuthProvider() {
    _loadSession();
  }

  Future<void> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('is_logged_in') ?? false;
    _userName = prefs.getString('user_name') ?? '';
    _userEmail = prefs.getString('user_email') ?? '';
    notifyListeners();
  }

  Future<String?> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    if (name.trim().isEmpty || email.trim().isEmpty || password.isEmpty) {
      return 'Semua kolom wajib diisi.';
    }
    if (!email.contains('@')) {
      return 'Format email tidak valid.';
    }
    if (password.length < 6) {
      return 'Kata sandi minimal 6 karakter.';
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('registered_name', name.trim());
    await prefs.setString('registered_email', email.trim().toLowerCase());
    await prefs.setString('registered_password', password);

    await prefs.setBool('is_logged_in', true);
    await prefs.setString('user_name', name.trim());
    await prefs.setString('user_email', email.trim().toLowerCase());

    _isLoggedIn = true;
    _userName = name.trim();
    _userEmail = email.trim().toLowerCase();
    notifyListeners();
    return null;
  }

  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    if (email.trim().isEmpty || password.isEmpty) {
      return 'Email dan kata sandi wajib diisi.';
    }

    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('registered_email');
    final savedPassword = prefs.getString('registered_password');
    final savedName = prefs.getString('registered_name') ?? 'Pengguna Nusaleka';

    if (savedEmail == null) {
      return 'Akun belum terdaftar. Silakan daftar terlebih dahulu.';
    }

    if (email.trim().toLowerCase() != savedEmail || password != savedPassword) {
      return 'Email atau kata sandi salah.';
    }

    await prefs.setBool('is_logged_in', true);
    await prefs.setString('user_name', savedName);
    await prefs.setString('user_email', savedEmail);

    _isLoggedIn = true;
    _userName = savedName;
    _userEmail = savedEmail;
    notifyListeners();
    return null;
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);
    _isLoggedIn = false;
    notifyListeners();
  }
}