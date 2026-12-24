// Riverpod providers untuk repository data layer (Batch 6).
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pupop/data/repositories/auth_repository_impl.dart';
import 'package:pupop/data/repositories/penukaran_repository_impl.dart';
import 'package:pupop/data/repositories/riwayat_profile_repository_impl.dart';
import 'package:pupop/data/repositories/setor_repository_impl.dart';
import 'package:pupop/domain/repositories/penukaran_repository.dart';
import 'package:pupop/domain/repositories/riwayat_profile_repository.dart';
import 'package:pupop/domain/repositories/auth_repository.dart';
import 'package:pupop/domain/repositories/setor_repository.dart';

final authRepositoryProvider =
    Provider<AuthRepository>((ref) => AuthRepositoryImpl());

final setorRepositoryProvider =
    Provider<SetorRepository>((ref) => SetorRepositoryImpl());

final penukaranRepositoryProvider =
    Provider<PenukaranRepository>((ref) => PenukaranRepositoryImpl());

final riwayatProfileRepositoryProvider =
    Provider<RiwayatProfileRepository>((ref) => RiwayatProfileRepositoryImpl());
