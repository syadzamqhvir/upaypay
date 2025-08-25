import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/voucher.dart';

class VoucherService {
  static final VoucherService _i = VoucherService._();
  VoucherService._();
  factory VoucherService() => _i;

  Future<List<Voucher>> list() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList('vouchers') ?? [];
    return raw.map((s) => Voucher.fromJson(jsonDecode(s))).toList();
  }

  Future<void> add(Voucher v) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await list(); // ✅ ganti nama
    items.add(v);
    await prefs.setStringList(
      'vouchers',
      items.map((e) => jsonEncode(e.toJson())).toList(),
    );
  }

  Future<void> update(Voucher v) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await list(); // ✅ ganti nama
    final idx = items.indexWhere((x) => x.id == v.id);
    if (idx >= 0) {
      items[idx] = v;
      await prefs.setStringList(
        'vouchers',
        items.map((e) => jsonEncode(e.toJson())).toList(),
      );
    }
  }
}
