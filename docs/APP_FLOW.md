# Alur Aplikasi — Pupop

Alur berdasarkan 26 halaman prototipe (`*.html`) dari `/home/rafasya/.gemini/antigravity/scratch/pupop-home`.

## Alur Auth: `splash` -> onboarding -> `login` -> `register`

```
splash
  └── (aktivasi/area splash)--> onboarding
onboarding (3 slide, ada skip ke slide 2)
  slide 1: "Kumpul Popok Bekas Lebih Rapi, Tidak Lagi Menumpuk"
  slide 2: "Pengelolaan Sampah Lebih Terukur & Tercatat Transparan"
  slide 3: "Wujudkan Aksi Bersih Bersama untuk Lingkungan Lebih Sehat"
  CTA: "Selanjutnya" (slide 1-2), "Mulai Sekarang" (slide 3) --> login
login
  form: Email atau Nomor HP, Kata Sandi
  opsi: "Ingat saya", "Lupa kata sandi?", divider "atau", Google
  aksi: "Masuk" --> index (dengan auth gate)
register
  tablist: [User] [Mitra]
  - Tab User: 1 form (Nama Lengkap, Nomor HP/Email, Kata Sandi, "Buat Akun User")
  - Tab Mitra: multi-step 1/3 -> 2/3 -> 3/3
        Step 1/3 "Akun & Penanggung Jawab": Nama Penanggung Jawab, Email, Nomor HP WhatsApp, Kata Sandi,
              checkbox Syarat & Ketentuan Mitra, callout, "Lanjut ke Titik Kumpul"
        Step 2/3 "Titik Kumpul": Nama Titik Kumpul, Alamat Lengkap, Pin Lokasi (tombol "Ambil Lokasi / Atur Pin"),
              Jam Operasional (buka/tutup), Kapasitas Maksimal
        Step 3/3 "Pencairan": Metode (Bank/E-Wallet), Nama Bank/E-Wallet, Nomor Rekening/Akun, Nama Pemilik Rekening
        Aturan lock: pada step 2/3 tab User di-disable (opacity 0.45, cursor not-allowed) supaya tab User
              tidak dapat berpindah sambil draft Mitra hilang.
        Tombol "Kembali": step 2 --> step 1; step 3 --> step 2; step 1 tidak memiliki "Kembali"
        (aksi utama: "Lanjut ke Titik Kumpul").
  Setelah submit Mitra: status "Menunggu Verifikasi Admin".
index
  TODO [AUTH]: wajib ada auth gate sebelum menampilkan konten.
```

## Bottom Nav (role User) — 4 tab

| Tab | Halaman |
| --- | --- |
| Beranda | `index` |
| Tukar | `penukaran` |
| Riwayat | `riwayat-setor` |
| Profil | `profile` |

Navigasi utama di `index`, `penukaran`, dan halaman dengan bottom nav; halaman tanpa bottom nav (mis. `login`, `register`, `tiket-setor`, `onboarding`, `splash`, `bayar-tagihan`) menggunakan `app-content--no-nav`.

## Flow Setor Popok

```
setor-popok
  (input berat: preset 5/15/25/30 Kg, syarat kebersihan, lokasi mitra)
  └── pilih-mitra
       └── detail-mitra
            └── tiket-setor (status "Menunggu Verifikasi Mitra" / PENDING)
                 └── bukti-setor
                      └── riwayat-setor
                           └── detail-transaksi
```

Catatan: `detail-transaksi-mitra.html` adalah **referensi lintas-role** (dari perspektif Mitra), bukan rute klik langsung dari role `User`.

Aliran isi:

- `setor-popok`: input berat, syarat kebersihan (bersihkan kotoran padat, gulung rapi & rekatkan, kemas dalam kantong plastik tertutup), info lokasi mitra, perkiraan poin (mis. 250 Poin untuk 5 kg).
- `pilih-mitra`: pilih mitra tujuan.
- `detail-mitra`: detail mitra (alamat, jam operasional).
- `tiket-setor`: menampilkan kode transaksi dan kode QR; status PENDING sampai mitra memverifikasi.
- `bukti-setor`: status setoran (verifikasi oleh mitra di lokasi, berat final, Poin masuk saldomu).
- `riwayat-setor`: riwayat setoran dengan filter status (Semua / Menunggu / Terverifikasi / Ditolak).
- `detail-transaksi`: rincian setoran.

## Flow Penukaran & Pembayaran

```
penukaran
  (Points Banner: poin tersedia, kedaluwarsa)
  └── detail-produk
       └── keranjang
            └── bayar-tagihan
                 ├── sukses-pembayaran
                 └── sukses-toko
                      └── pesanan-saya
                           └── rincian-pesanan
```

Aliran isi:

- `penukaran`: daftar produk tukar poin (grid 2 kolom, badge "Populer"/"Baru", tombol tambah +).
- `detail-produk`: galeri, info produk, mitra mini, sticky bottom CTA (tambah ke keranjang / checkout).
- `keranjang`: daftar item, pilihan (checkbox/radio), stepper jumlah, aksi hapus.
- `bayar-tagihan`: alamat rumah, opsi pengiriman, ringkasan pesanan, langkah pembayaran (QR payment, sukses pembayaran/toko).
- `pesanan-saya`: daftar pesanan dengan aksi "Konfirmasi Barang Diterima".
- `rincian-pesanan`: detail pesanan.

## Flow Profil & Info

```
notifikasi
analisis-dampak
edit-profile
edit-alamat
faq
logout (dari profile, dengan bottom sheet konfirmasi "Keluar dari Akun?")
```

- `notifikasi`: daftar notifikasi.
- `analisis-dampak`: chart dampak (statistik, bar chart, circular impact).
- `edit-profile`: avatar, informasi pengguna, preferensi notifikasi, "Ganti Akun / Peran".
- `edit-alamat`: edit alamat.
- `faq`: pertanyaan sering diajukan.
- `profile`: data pengguna, keluar (logout) dengan konfirmasi bottom sheet.

## Edge Cases

- **Empty state**: setiap list (riwayat setor, keranjang, notifikasi, analisis dampak, pilih mitra) menampilkan empty state yang jelas ketika tidak ada data.
- **Loading/offline**: state loading dan fallback saat data tidak tersedia; aksi yang memerlukan jaringan menampilkan empty/error state, bukan gagal diam-diam.
- **Konfirmasi batal tiket `PENDING`**: tiket dengan status "Menunggu Verifikasi Mitra" (PENDING) dapat dibatalkan melalui tombol "Batalkan Setoran" dengan konfirmasi. Setelah tiket terverifikasi, tiket tidak dapat dibatalkan.
