import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/payment_method.dart';
import '../services/promo_service.dart';
import '../services/payment_service.dart';
import '../services/wallet_service.dart';
import '../services/voucher_service.dart';
import '../models/voucher.dart';
import '../models/promo.dart';

class PaymentPage extends StatefulWidget {
  final String promoId;
  const PaymentPage({super.key, required this.promoId});
  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  PaymentMethod method = PaymentMethod.ewallet;
  double useCashback = 0;
  double balance = 0;
  Promo? promo;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    balance = await WalletService().getBalance();
    promo = await PromoService().getById(widget.promoId);
    if (mounted) setState(() {});
  }

  Future<void> _pay() async {
    if (promo == null) return;
    double total = (promo!.price - useCashback).clamp(0, double.infinity).toDouble();

    if (useCashback > 0) {
      final ok = await WalletService().useCashback(useCashback);
      if (!ok) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Saldo cashback tidak cukup')),
        );
        return;
      }
    }

    final ok = await PaymentService().pay(amount: total, method: method, useCashback: useCashback);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pembayaran gagal')),
      );
      return;
    }

    await WalletService().addCashback(promo!.cashback);

    final v = Voucher(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      promoId: promo!.id,
      title: promo!.title,
      code: 'VC-${DateTime.now().millisecondsSinceEpoch}',
      merchant: promo!.merchant,
    );
    await VoucherService().add(v);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pembayaran sukses! Voucher dibuat.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    if (promo == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final total = (promo!.price - useCashback).clamp(0, double.infinity).toStringAsFixed(0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pembayaran'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEDE9FE), Color(0xFFD1C4E9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      promo!.title,
                      style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      promo!.merchant,
                      style: GoogleFonts.poppins(color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  Text(
                    'Metode Pembayaran',
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      children: [
                        RadioListTile(
                          value: PaymentMethod.card,
                          groupValue: method,
                          onChanged: (v) => setState(() => method = v!),
                          title: const Text('Kartu (Visa/Mastercard)'),
                        ),
                        RadioListTile(
                          value: PaymentMethod.ewallet,
                          groupValue: method,
                          onChanged: (v) => setState(() => method = v!),
                          title: const Text('E-Wallet'),
                        ),
                        RadioListTile(
                          value: PaymentMethod.bank,
                          groupValue: method,
                          onChanged: (v) => setState(() => method = v!),
                          title: const Text('Transfer Bank'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Cashback tersedia', style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                              TextButton(
                                onPressed: () => setState(() => useCashback = balance),
                                child: const Text('Gunakan semua'),
                              )
                            ],
                          ),
                          TextField(
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Pakai cashback (Rp)'),
                            onChanged: (v) => setState(() => useCashback = double.tryParse(v) ?? 0),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total bayar', style: GoogleFonts.poppins(color: Colors.white, fontSize: 18)),
                  Text('Rp$total', style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _pay,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(
                  'Bayar',
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
