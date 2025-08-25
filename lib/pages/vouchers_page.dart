import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/voucher_service.dart';
import '../models/voucher.dart';
import 'voucher_detail_page.dart';

class VouchersPage extends StatefulWidget {
  const VouchersPage({super.key});
  @override
  State<VouchersPage> createState() => _VouchersPageState();
}

class _VouchersPageState extends State<VouchersPage> {
  List<Voucher> list = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    list = await VoucherService().list();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Voucher Saya', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF3E5F5), Color(0xFFEDE7F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: list.isEmpty
            ? Center(
                child: Text(
                  'Belum ada voucher',
                  style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey.shade700),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final v = list[i];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      title: Text(v.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                      subtitle: Row(
                        children: [
                          Text(v.merchant, style: GoogleFonts.poppins(color: Colors.grey.shade700)),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: v.redeemed ? Colors.grey.shade400 : Colors.green.shade300,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              v.redeemed ? 'Sudah ditukar' : 'Aktif',
                              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => VoucherDetailPage(voucher: v)),
                        ).then((_) => _load());
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
