// RiwayatProfileRepository: antarmuka riwayat & profil (domain murni).
import 'package:pupop/domain/entities/address_record.dart';
import 'package:pupop/domain/entities/transaction_record.dart';
import 'package:pupop/domain/entities/user_profile.dart';

abstract class RiwayatProfileRepository {
  UserProfile getProfile();
  AddressRecord getAddress();
  List<TransactionRecord> getTransactions();
  void saveProfile(UserProfile profile);
  void saveAddress(AddressRecord address);
}
