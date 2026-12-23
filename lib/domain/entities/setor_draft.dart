// SetorDraft: draf setor yang belum dikirim ke mitra (key JSON snake_case).
class SetorDraft {
  SetorDraft({
    required this.id,
    required this.mitraId,
    required this.weightKg,
    required this.cleanlinessConfirmed,
    required this.estimatedPoints,
  });

  factory SetorDraft.fromJson(Map<String, dynamic> json) {
    return SetorDraft(
      id: json['id'] as String,
      mitraId: json['mitra_id'] as String,
      weightKg: (json['weight_kg'] as num?)?.toDouble() ?? 0.0,
      cleanlinessConfirmed: json['cleanliness_confirmed'] as bool? ?? false,
      estimatedPoints: (json['estimated_points'] as num?)?.toInt() ?? 0,
    );
  }

  final String id;
  final String mitraId;
  final double weightKg;
  final bool cleanlinessConfirmed;
  final int estimatedPoints;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'mitra_id': mitraId,
      'weight_kg': weightKg,
      'cleanliness_confirmed': cleanlinessConfirmed,
      'estimated_points': estimatedPoints,
    };
  }
}
