// AddressRecord: alamat pengiriman (penerima, HP, alamat lengkap, catatan).
class AddressRecord {
  AddressRecord({
    required this.id,
    required this.recipient,
    required this.phone,
    required this.address,
    required this.notes,
  });

  factory AddressRecord.fromJson(Map<String, dynamic> json) {
    return AddressRecord(
      id: json['id'] as String,
      recipient: json['recipient'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      address: json['address'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
    );
  }

  final String id;
  final String recipient;
  final String phone;
  final String address;
  final String notes;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'recipient': recipient,
      'phone': phone,
      'address': address,
      'notes': notes,
    };
  }
}
