// SetorTicket: tiket setor (key JSON snake_case).
// status: PENDING | VERIFIED | CANCELLED.
class SetorTicket {
  SetorTicket({
    required this.id,
    required this.code,
    required this.status,
    required this.mitraId,
    required this.estimatedWeightKg,
    required this.finalWeightKg,
    required this.estimatedPoints,
    required this.finalPoints,
  });

  factory SetorTicket.fromJson(Map<String, dynamic> json) {
    return SetorTicket(
      id: json['id'] as String,
      code: json['code'] as String,
      status: json['status'] as String? ?? 'PENDING',
      mitraId: json['mitra_id'] as String,
      estimatedWeightKg: (json['estimated_weight_kg'] as num?)?.toDouble() ?? 0.0,
      finalWeightKg: (json['final_weight_kg'] as num?)?.toDouble() ?? 0.0,
      estimatedPoints: (json['estimated_points'] as num?)?.toInt() ?? 0,
      finalPoints: (json['final_points'] as num?)?.toInt() ?? 0,
    );
  }

  final String id;
  final String code;
  final String status;
  final String mitraId;
  final double estimatedWeightKg;
  final double finalWeightKg;
  final int estimatedPoints;
  final int finalPoints;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'code': code,
      'status': status,
      'mitra_id': mitraId,
      'estimated_weight_kg': estimatedWeightKg,
      'final_weight_kg': finalWeightKg,
      'estimated_points': estimatedPoints,
      'final_points': finalPoints,
    };
  }
}
