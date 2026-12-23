# Pupop

> **"Ubah Pupuk jadi Popok"**

## Ringkasan Produk

Pupop adalah aplikasi mobile untuk **setor Popok** (popok bekas), **tukar Poin**, dan kelola **lokasi mitra**.

Alur utama: pengguna mengumpulkan Popok di titik kumpul mitra, menerima Poin, lalu menukar Poin dengan produk (mis. Sabun Bayi). Mitra merekam setoran via kode QR, menimbang berat, menyetujui, dan meneruskan pencairan (bank / e-wallet).

## Tahap Transisi

Prototipe HTML/CSS (viewport mobile 390 × 844, `tokens.css` + `components.css`, 26 halaman) menjadi aplikasi Flutter MVP.

- Tahap 1 (berlaku): HTML/CSS prototipe di `/home/rafasya/.gemini/antigravity/scratch/pupop-home`.
- Tahap 2 (terkait): Flutter MVP dengan clean architecture, design token enforcement lewat test, dan adaptasi dari disiplin arsitektur repo referensi Tilas (3 lapis, token enforcement, `always_use_package_imports`, dokumentasi design-decision).

## Struktur Folder `pupop/`

```
pupop/
├── README.md
├── analysis_options.yaml
├── docs/
│   ├── DESIGN_SYSTEM.md
│   ├── APP_FLOW.md
│   └── ARCHITECTURE.md
├── domain/
│   ├── models/
│   ├── repositories/
│   └── use_cases/
├── data/
│   ├── repositories/
│   └── services/
└── ui/
    ├── core/
    │   ├── config/
    │   ├── navigation/
    │   ├── theme/
    │   └── widgets/
    └── features/
        ├── auth/
        ├── home/
        ├── setor_popok/
        ├── penukaran/
        ├── riwayat/
        ├── profile/
        └── mitra/   # Tahap 2
```

## Aturan Lint

`analysis_options.yaml` memuat `package:flutter_lints/flutter.yaml` dan menambahkan:

```yaml
linter:
  rules:
    always_use_package_imports: true
```

`always_use_package_imports: true` berarti semua import harus paket (`package:pupop/...`), tidak ada import relatif.

## Perintah Verifikasi

```bash
flutter analyze
flutter test
```

## Aturan Bahasa Komentar

- Penjelasan/alasan desain: Bahasa Indonesia.
- Istilah teknis/kode: tetap konsisten (`PascalCase`, `camelCase`, `snake_case`).

## Konvensi JSON

Kunci JSON menggunakan `snake_case` (mis. `full_text`, `ar_time_layers`).
