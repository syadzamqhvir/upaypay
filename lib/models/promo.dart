enum PromoCategory { food, travel, beauty, entertainment }

class Promo {
  final String id;
  final String title;
  final String description;
  final PromoCategory category;
  final double price;
  final double cashback;
  final String merchant;

  Promo({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.cashback,
    required this.merchant,
  });

  factory Promo.fromJson(Map<String, dynamic> json) => Promo(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        category: PromoCategory.values.firstWhere(
            (e) => e.toString() == 'PromoCategory.${json['category']}'),
        price: (json['price'] as num).toDouble(),
        cashback: (json['cashback'] as num).toDouble(),
        merchant: json['merchant'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category.toString().split('.').last,
        'price': price,
        'cashback': cashback,
        'merchant': merchant,
      };
}
