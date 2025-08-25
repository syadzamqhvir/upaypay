class AppUser {
  final String id;
  final String name;
  final String email;
  double cashbackBalance; // saldo cashback

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.cashbackBalance = 0.0,
  });

  Map<String, dynamic> toJson() => {
        'id': id, 'name': name, 'email': email, 'cashbackBalance': cashbackBalance,
      };

  factory AppUser.fromJson(Map<String, dynamic> j) => AppUser(
        id: j['id'], name: j['name'], email: j['email'],
        cashbackBalance: (j['cashbackBalance'] ?? 0).toDouble(),
      );
}
