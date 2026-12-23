# Architecture — Pupop

Aplikasi Pupop diimplementasikan dengan arsitektur 3 lapis, mengikuti pola yang diadopsi dari repo referensi Tilas.

## Batas Tegas 3 Lapis

```
lib/
├── domain/            # pure Dart, tanpa import package:flutter maupun paket eksternal (kecuali dart:)
│   ├── models/        # Story, UserProfile, dll (dengan fromJson/toJson)
│   ├── repositories/  # interface repository
│   └── use_cases/     # logika tanpa dependensi UI
├── data/              # implementasi domain + service
│   ├── repositories/  # implements domain repository
│   └── services/      # lokasi, penyimpanan, audio, dll
└── ui/
    ├── core/          # config, navigation, theme, widget bersama, cubit global
    └── features/      # satu folder per fitur: auth, home, setor_popok, penukaran, riwayat, profile
                        # (mitra untuk Tahap 2)
```

Aturan batas:

- `domain/` tidak mengikuti Flutter maupun paket eksternal; use case di dalamnya dapat diuji tanpa menjalankan aplikasi.
- `data/` menyediakan implementasi `domain` repository interface; error handling memakai `sealed class` dengan subklas konkret (mis. permission result), bukan `catch (e)` umum.
- `ui/core/` berisi cubit global, navigasi, tema, token desain, dan widget bersama.
- `ui/features/` berisi satu folder per fitur; setiap fitur punya `cubits/`, `views/`, dan `views/widgets/`.

## Aturan Import

`analysis_options.yaml` memuat `flutter_lints` dan menambahkan:

```yaml
linter:
  rules:
    always_use_package_imports: true
```

Kebijakan: semua import harus paket (`package:pupop/...`); tidak ada import relatif.

Contoh:

```dart
import 'package:pupop/domain/models/story.dart';
```

## Konstanta

Seluruh nilai desain (warna, spacing, radius, durasi gerak, skala tipografi, konstanta bisnis) ditumpuk di satu file:

`lib/ui/core/config/constants.dart`

Isi konstanta: `AppColors`, `AppSpacing`, `AppRadius`, `AppMotion`, `AppTypography`, `AppConstants`.

Aturan: satu-satunya tempat nilai desain ditulis; `views/` dan `widgets/` tidak menulis hex, `px`, atau nilai numerik kustom (lihat `docs/DESIGN_SYSTEM.md`).

## Format Penanda `TODO(Scope)`

Penanda tugas yang bukan bagian dari MVP ditulis:

```
TODO(Scope): <deskripsi singkat>
```

Contoh: `TODO(Scope): tambahkan dark mode`.

## Strategi Unit Test

- Test menggunakan **fake class** sederhana yang mengimplementasikan interface domain, bukan mock framework.
- Fakes cukup mencatat panggilan/return nilai; tidak perlu mocking library.
- Contoh pola di repo referensi Tilas (`test/manage_demo_content_use_case_test.dart`): kelas `_FakeStoryRepository implements StoryRepository`.

Perintah verifikasi: `flutter analyze`, `flutter test`.
