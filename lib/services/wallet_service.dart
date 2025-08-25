import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import 'auth_service.dart';

class WalletService {
  static final WalletService _i = WalletService._(); WalletService._(); factory WalletService()=>_i;

  Future<double> getBalance() async {
    final u = AuthService().currentUser;
    return u?.cashbackBalance ?? 0;
  }

  Future<void> addCashback(double amount) async {
    final auth = AuthService();
    final u = auth.currentUser;
    if (u == null) return;
    u.cashbackBalance += amount;
    await auth.updateUser(u);
  }

  Future<bool> useCashback(double amount) async {
    final auth = AuthService(); final u = auth.currentUser; if (u == null) return false;
    if (u.cashbackBalance + 1e-9 < amount) return false;
    u.cashbackBalance -= amount;
    await auth.updateUser(u);
    return true;
  }
}
