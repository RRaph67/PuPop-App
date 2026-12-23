// MitraPoint: titik kumpul mitra (entitas domain, key JSON snake_case).
class MitraPoint {
  MitraPoint({
    required this.id,
    required this.name,
    this.address,
    required this.distanceKm,
    required this.status,
    required this.openHour,
    required this.closeHour,
    required this.capacityTotal,
    required this.capacityUsed,
  });

  factory MitraPoint.fromJson(Map<String, dynamic> json) {
    return MitraPoint(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String?,
      distanceKm: (json['distance_km'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? 'Buka',
      openHour: (json['open_hour'] as num?)?.toInt() ?? 0,
      closeHour: (json['close_hour'] as num?)?.toInt() ?? 0,
      capacityTotal: (json['capacity_total'] as num?)?.toInt() ?? 0,
      capacityUsed: (json['capacity_used'] as num?)?.toInt() ?? 0,
    );
  }

  final String id;
  final String name;
  final String? address;
  final double distanceKm;
  final String status;
  final int openHour;
  final int closeHour;
  final int capacityTotal;
  final int capacityUsed;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'address': address,
      'distance_km': distanceKm,
      'status': status,
      'open_hour': openHour,
      'close_hour': closeHour,
      'capacity_total': capacityTotal,
      'capacity_used': capacityUsed,
    };
  }
}
