// TransactionRecord: transaksi setoran (kode tiket, status, mitra,
// berat & poin estimasi/final, waktu transaksi).
class TransactionRecord {
  TransactionRecord({
    required this.id,
    required this.code,
    required this.status,
    required this.mitraId,
    required this.createdAt,
    this.estimatedWeightKg,
    this.finalWeightKg,
    this.estimatedPoints,
    this.finalPoints,
  });

  factory TransactionRecord.fromJson(Map<String, dynamic> json) {
    return TransactionRecord(
      id: json['id'] as String,
      code: json['code'] as String,
      status: json['status'] as String? ?? 'PENDING',
      mitraId: json['mitra_id'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
      estimatedWeightKg: (json['estimated_weight_kg'] as num?)?.toDouble(),
      finalWeightKg: (json['final_weight_kg'] as num?)?.toDouble(),
      estimatedPoints: (json['estimated_points'] as num?)?.toInt(),
      finalPoints: (json['final_points'] as num?)?.toInt(),
    );
  }

  final String id;
  final String code;
  final String status;
  final String mitraId;
  final String createdAt;
  final double? estimatedWeightKg;
  final double? finalWeightKg;
  final int? estimatedPoints;
  final int? finalPoints;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'code': code,
      'status': status,
      'mitra_id': mitraId,
      'created_at': createdAt,
      'estimated_weight_kg': estimatedWeightKg,
      'final_weight_kg': finalWeightKg,
      'estimated_points': estimatedPoints,
      'final_points': finalPoints,
    };
  }
}
