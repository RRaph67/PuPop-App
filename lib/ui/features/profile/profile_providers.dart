// Dummy data & provider untuk fitur profil (Batch 4C).
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pupop/domain/entities/address_record.dart';
import 'package:pupop/domain/entities/user_profile.dart';

// Data pengguna default (mengacu profile.html).
UserProfile defaultUserProfile = UserProfile(
  id: 'user-1',
  name: 'Nadia Putri',
  email: 'nadia.putri@email.id',
  phone: '0812-3456-7890',
  pointsBalance: 8000,
  totalWeightKg: 10.0,
);

// Alamat pengiriman default (mengacu edit-alamat.html).
AddressRecord defaultAddress = AddressRecord(
  id: 'addr-1',
  recipient: 'Nadia Putri',
  phone: '0812-3456-7890',
  address: 'Jl. Kemang Raya No. 24, Jakarta Selatan',
  notes: 'Patokan: pastikan alamat tepat sebelum pengambilan produk',
);

class ProfileNotifier extends Notifier<UserProfile> {
  @override
  UserProfile build() => defaultUserProfile;

  void saveProfile(UserProfile profile) => state = profile;
}

final userProfileProvider = NotifierProvider<ProfileNotifier, UserProfile>(
  ProfileNotifier.new,
);

class AddressNotifier extends Notifier<AddressRecord> {
  @override
  AddressRecord build() => defaultAddress;

  void saveAddress(AddressRecord address) => state = address;
}

final addressProvider = NotifierProvider<AddressNotifier, AddressRecord>(
  AddressNotifier.new,
);
