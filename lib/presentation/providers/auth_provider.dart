import 'package:flutter/material.dart';
import '../../core/database/database_helper.dart';

class AuthProvider extends ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  bool _isLoggedIn = false;
  String? _userEmail;

  bool get isLoggedIn => _isLoggedIn;
  String? get userEmail => _userEmail;

  AuthProvider() {
    _loadAuthState();
  }

  Future<void> _loadAuthState() async {
    // For simplicity, we'll assume user stays logged in if we have a stored email
    // In a real app, you'd use secure storage or tokens
    // For now, just check if there's any user in DB (mock persistent login)
    _isLoggedIn = false; // Reset on app start for demo
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    final user = await _dbHelper.getUser(email, password);
    if (user != null) {
      _isLoggedIn = true;
      _userEmail = email;
      notifyListeners();
    } else {
      throw Exception('Email hoặc mật khẩu không đúng');
    }
  }

  Future<void> register(String email, String password, String confirmPassword) async {
    if (password != confirmPassword) {
      throw Exception('Mật khẩu xác nhận không khớp');
    }
    if (email.isNotEmpty && password.isNotEmpty) {
      final existingUser = await _dbHelper.getUserByEmail(email);
      if (existingUser != null) {
        throw Exception('Email đã được sử dụng');
      }
      await _dbHelper.insertUser(email, password);
      _isLoggedIn = true;
      _userEmail = email;
      notifyListeners();
    } else {
      throw Exception('Vui lòng điền đầy đủ thông tin');
    }
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _userEmail = null;
    notifyListeners();
  }
}
