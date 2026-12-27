# Homeey Mobile

Aplikasi Flutter untuk penghuni, teknisi lapangan, dan petugas keamanan kawasan perumahan **Taman Lestari**. Aplikasi ini terhubung ke proyek Supabase bersama dan API produksi situs web [Homeey Website](https://homeey-website.vercel.app).

## Model Akun Per Rumah

Satu rumah memakai satu akun permanen dari pengelola, bukan akun per orang. Penghuni pertama mengisi data dirinya langsung di dalam aplikasi; saat rumah dijual atau berpindah tangan, pemilik baru meneruskan akun rumah yang sama lewat menu **Serah terima ke penghuni baru** di halaman Profil. Semua Rapor Rumah, laporan perbaikan, foto teknisi, dan status garansi sejak awal tetap tersimpan utuh di unit tersebut.

## Fitur Utama

- **Penghuni**: Rapor Rumah 4 area (Atap, Dinding, Air, Listrik), pelaporan kerusakan rumah, pemesanan jasa kawasan (Pesan Galon, Laundry, Bersih Rumah, Servis AC, Taman & Rumput, Cuci Kendaraan), garansi rumah, jadwal perawatan, panggilan darurat SOS, rekap WhatsApp, serta serah terima & riwayat penghuni rumah.
- **Teknisi**: daftar tugas lapangan, mode tanpa internet berbasis Hive dengan antrean sinkronisasi, wajib foto sebelum dan sesudah, serta 3 daftar pemeriksaan sebelum menyelesaikan perbaikan.
- **Keamanan**: pemantauan panggilan SOS realtime dan laporan pengamatan lingkungan dari warga.

## Konfigurasi Lingkungan

Salin `.env.example` menjadi `.env`, lalu isi kredensial Supabase proyek Anda:

```bash
cp .env.example .env
```

Nilai produksi `WEB_API_BASE_URL` diarahkan ke:

```env
WEB_API_BASE_URL=https://homeey-website.vercel.app
```

## Menjalankan & Build

```bash
flutter pub get
dart run build_runner build --force-jit
flutter analyze
flutter test
flutter build apk --release
```

Aset logo vektor HD bersama tersedia di `assets/branding/homeey_logo.svg` dan `assets/branding/homeey_logo.png`.
