import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/promo.dart';
import '../services/promo_service.dart';
import '../services/wallet_service.dart';
import 'deal_detail_page.dart';
import 'vouchers_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  PromoCategory? selected;
  String q = '';
  double balance = 0;

  @override
  void initState() {
    super.initState();
    _loadBal();
  }

  Future<void> _loadBal() async {
    balance = await WalletService().getBalance();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final promos = PromoService().list(category: selected, q: q);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('Deals', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const VouchersPage()))
                  .then((_) => _loadBal());
            },
            icon: const Icon(Icons.confirmation_num_outlined, color: Colors.white),
            label: Text('Voucher', style: GoogleFonts.poppins(color: Colors.white)),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Text(
                'Cashback: Rp${balance.toStringAsFixed(0)}',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF3E5F5), Color(0xFFEDE7F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Cari promo...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  filled: true,
                  fillColor: Colors.white,
                ),
                onChanged: (v) => setState(() => q = v),
              ),
            ),
            // Category Chips
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _chip('Semua', selected == null, () => setState(() => selected = null)),
                  _chip('Food', selected == PromoCategory.food, () => setState(() => selected = PromoCategory.food)),
                  _chip('Travel', selected == PromoCategory.travel, () => setState(() => selected = PromoCategory.travel)),
                  _chip('Beauty', selected == PromoCategory.beauty, () => setState(() => selected = PromoCategory.beauty)),
                  _chip('Fun', selected == PromoCategory.entertainment, () => setState(() => selected = PromoCategory.entertainment)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Promo List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: promos.length,
                itemBuilder: (_, i) {
                  final p = promos[i];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: Text(p.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(p.merchant, style: GoogleFonts.poppins(color: Colors.grey.shade700)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade100,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text('Rp${p.price.toStringAsFixed(0)}',
                                    style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade100,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text('Cashback Rp${p.cashback.toStringAsFixed(0)}',
                                    style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => DealDetailPage(promoId: p.id)),
                        ).then((_) => _loadBal());
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, bool sel, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label, style: GoogleFonts.poppins(color: sel ? Colors.white : Colors.black87)),
        selected: sel,
        onSelected: (_) => onTap(),
        selectedColor: Colors.deepPurple,
        backgroundColor: Colors.grey.shade200,
      ),
    );
  }
}
