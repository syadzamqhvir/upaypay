// services/promo_service.dart
import '../models/promo.dart';

class PromoService {
  static final PromoService _i = PromoService._();
  PromoService._();
  factory PromoService() => _i;

  final _promos = <Promo>[
    Promo(
      id: 'p1',
      title: '50% Off Pizza',
      description: 'Diskon besar pizza di PizzaGo',
      category: PromoCategory.food,
      price: 50000,
      cashback: 5000,
      merchant: 'PizzaGo',
    ),
    Promo(
      id: 'p2',
      title: 'Spa Relax Deal',
      description: 'Paket spa 60 menit',
      category: PromoCategory.beauty,
      price: 120000,
      cashback: 12000,
      merchant: 'ZenSpa',
    ),
    Promo(
      id: 'p3',
      title: 'Movie Night 2D',
      description: 'Tiket nonton hemat',
      category: PromoCategory.entertainment,
      price: 40000,
      cashback: 3000,
      merchant: 'CineMax',
    ),
    Promo(
      id: 'p4',
      title: 'Hotel Staycation',
      description: '1 malam + breakfast',
      category: PromoCategory.travel,
      price: 550000,
      cashback: 50000,
      merchant: 'Urban Hotel',
    ),
  ];

  List<Promo> list({PromoCategory? category, String q = ''}) {
    return _promos.where((p) {
      final okCat = category == null || p.category == category;
      final okQ = q.isEmpty ||
          p.title.toLowerCase().contains(q.toLowerCase()) ||
          p.description.toLowerCase().contains(q.toLowerCase());
      return okCat && okQ;
    }).toList();
  }

  Promo? getById(String id) {
    try {
      return _promos.firstWhere((p) => p.id == id);
    } catch (e) {
      return null; // Aman jika id tidak ditemukan
    }
  }
}
