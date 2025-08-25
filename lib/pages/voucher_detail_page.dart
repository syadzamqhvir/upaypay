import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/voucher.dart';
import '../services/voucher_service.dart';

class VoucherDetailPage extends StatefulWidget {
  final Voucher voucher;
  const VoucherDetailPage({super.key, required this.voucher});
  @override
  State<VoucherDetailPage> createState() => _VoucherDetailPageState();
}

class _VoucherDetailPageState extends State<VoucherDetailPage> {
  late Voucher v;

  @override
  void initState() {
    super.initState();
    v = widget.voucher;
  }

  Future<void> _redeem() async {
    if (v.redeemed) return;
    v = Voucher(
      id: v.id,
      promoId: v.promoId,
      title: v.title,
      code: v.code,
      merchant: v.merchant,
      redeemed: true,
      createdAt: v.createdAt,
    );
    await VoucherService().update(v);
    if (!mounted) return;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Voucher berhasil diredeem')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Voucher', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF3E5F5), Color(0xFFEDE7F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 6,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(v.title,
                        style: GoogleFonts.poppins(
                            fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(16),
                      child: QrImageView(
                        data: v.code,
                        size: 180,
                        backgroundColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SelectableText('Kode: ${v.code}',
                        style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 6),
                    Text('Merchant: ${v.merchant}',
                        style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey.shade700)),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: v.redeemed ? null : _redeem,
                style: ElevatedButton.styleFrom(
                  backgroundColor: v.redeemed ? Colors.grey : Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(
                  v.redeemed ? 'Sudah Diredeem' : 'Redeem Sekarang',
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
