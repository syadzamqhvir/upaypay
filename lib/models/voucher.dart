// models/voucher.dart
class Voucher {
  final String id;
  final String promoId;
  final String title;
  final String code;
  final String merchant;
  final bool redeemed;
  final DateTime createdAt;

  Voucher({
    required this.id,
    required this.promoId,
    required this.title,
    required this.code,
    required this.merchant,
    this.redeemed = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Voucher.fromJson(Map<String, dynamic> json) => Voucher(
        id: json['id'],
        promoId: json['promoId'],
        title: json['title'],
        code: json['code'],
        merchant: json['merchant'],
        redeemed: json['redeemed'] ?? false,
        createdAt: DateTime.parse(json['createdAt']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'promoId': promoId,
        'title': title,
        'code': code,
        'merchant': merchant,
        'redeemed': redeemed,
        'createdAt': createdAt.toIso8601String(),
      };

  Voucher copyWith({
    String? id,
    String? promoId,
    String? title,
    String? code,
    String? merchant,
    bool? redeemed,
    DateTime? createdAt,
  }) =>
      Voucher(
        id: id ?? this.id,
        promoId: promoId ?? this.promoId,
        title: title ?? this.title,
        code: code ?? this.code,
        merchant: merchant ?? this.merchant,
        redeemed: redeemed ?? this.redeemed,
        createdAt: createdAt ?? this.createdAt,
      );
}
