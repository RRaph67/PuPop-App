// UserProfile: data akun pengguna (nama, email, HP, poin, total setor).
class UserProfile {
  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.pointsBalance,
    required this.totalWeightKg,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      pointsBalance: (json['points_balance'] as num?)?.toInt() ?? 0,
      totalWeightKg: (json['total_weight_kg'] as num?)?.toDouble() ?? 0,
    );
  }

  final String id;
  final String name;
  final String email;
  final String phone;
  final int pointsBalance;
  final double totalWeightKg;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'points_balance': pointsBalance,
      'total_weight_kg': totalWeightKg,
    };
  }
}
