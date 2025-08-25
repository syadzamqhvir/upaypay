import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  // Singleton
  static final AuthService _instance = AuthService._();
  AuthService._();
  factory AuthService() => _instance;

  AppUser? _current;
  AppUser? get currentUser => _current;

  /// Simpan user ke SharedPreferences
  Future<void> _saveUser(AppUser user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('current_user', jsonEncode(user.toJson()));
  }

  /// Load session dari SharedPreferences
  Future<AppUser?> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('current_user');
    if (raw == null) return null;
    _current = AppUser.fromJson(jsonDecode(raw));
    return _current;
  }

  /// Login user
  Future<bool> login(String email, String password) async {
    if (password.length < 6) return false;

    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('registered_user_$email');

    if (raw != null) {
      _current = AppUser.fromJson(jsonDecode(raw));
    } else {
      // Buat user dummy jika belum register
      _current = AppUser(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: email.split('@').first,
        email: email,
      );
    }

    await _saveUser(_current!);
    return true;
  }

  /// Register user baru
  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    if (name.isEmpty || email.isEmpty || password.length < 6) return false;

    final newUser = AppUser(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      cashbackBalance: 0,
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('registered_user_$email', jsonEncode(newUser.toJson()));

    _current = newUser;
    await _saveUser(newUser);
    return true;
  }

  /// Logout user
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_user');
    _current = null;
  }

  /// Update data user saat ini
  Future<void> updateUser(AppUser user) async {
    _current = user;
    await _saveUser(user);
  }
}
