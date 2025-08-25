import '../models/payment_method.dart';

class PaymentService {
  Future<bool> pay({required double amount, required PaymentMethod method, double useCashback = 0}) async {
    // Demo: selalu sukses setelah “delay” singkat.
    await Future.delayed(const Duration(milliseconds: 600));
    return true;
  }
}
