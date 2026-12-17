# Sistem Informasi E-Commerce Toko Aidatul Akmal

Aplikasi E-Commerce berbasis web menggunakan framework **Laravel** untuk **Toko Aidatul Akmal** (Pusat Pakaian Anak & Perlengkapan Bayi). Sistem ini dirancang untuk mempermudah transaksi penjualan online, pengelolaan stok dan pesanan oleh admin, serta pemantauan laporan keuangan dan retensi pelanggan oleh pemilik toko (*owner*).

## ✨ Fitur Utama
- **Pelanggan (Front-Office):**
  - Katalog produk pakaian anak berdasarkan kategori & fitur pencarian.
  - Keranjang belanja, pemilihan kecamatan pengiriman, dan pilihan 4 kurir.
  - Pembayaran otomatis (QRIS / E-Wallet) terintegrasi **Midtrans Snap (Sandbox)**.
  - Riwayat pesanan, status pengiriman, dan fitur ulasan/rating produk.
- **Admin (Seller Centre):**
  - Manajemen kategori, produk, harga, dan stok barang.
  - Pengelolaan status pesanan pelanggan (*pending, processing, shipped, completed*).
  - Verifikasi pembayaran & manajemen transaksi.
- **Pemilik Toko (Owner):**
  - Dashboard ringkasan penjualan & laporan laba bersih.
  - Fitur **Retensi Pelanggan WhatsApp** untuk pelanggan yang pasif $\ge 30$ hari.

## 🛠️ Persyaratan Sistem
- PHP >= 8.1
- Composer
- XAMPP (Apache & MySQL)
- Browser modern

## 🚀 Cara Instalasi di Lokal (XAMPP)
1. **Clone repository ini** ke dalam folder `htdocs`:
   ```bash
   cd C:\xampp\htdocs
   git clone [https://github.com/arifwebcraft-alt/toko-aidatul-akmal.git](https://github.com/arifwebcraft-alt/toko-aidatul-akmal.git)
   cd toko-aidatul-akmal
   Install dependensi PHP:Bashcomposer install
Salin file environment & buat key aplikasi:Bashcopy .env.example .env
php artisan key:generate
Konfigurasi Database:Buka phpMyAdmin (http://localhost/phpmyadmin) dan buat database baru bernama db_aidatul_akmal.Sesuaikan pengaturan di file .env:Cuplikan kodeDB_DATABASE=db_aidatul_akmal
DB_USERNAME=root
DB_PASSWORD=
Import Database / Migrasi & Storage Link:Jalankan migrasi & seeder (atau import file db_aidatul_akmal.sql via phpMyAdmin):Bashphp artisan migrate:fresh --seed
Buat symbolic link untuk gambar produk:Bashphp artisan storage:link
Jalankan Aplikasi:Bashphp artisan serve
Akses aplikasi melalui browser di alamat: http://127.0.0.1:8000🔑 Akun Demo Uji CobaRoleEmailPasswordAdminadmin@aidatulakmal.com(sesuaikan password seeder)Ownerowner@aidatulakmal.com(sesuaikan password seeder)
### Cara Memasangnya ke GitHub:
1. Buka file **`README.md`** di dalam folder `C:\xampp\htdocs\aidatul-akmal\` menggunakan VS Code (kalau belum ada, buat file baru bernama `README.md`).
2. Hapus isinya, lalu *paste* teks di atas (jangan lupa sesuaikan bagian **Password** akun demo dengan password yang ada di `DatabaseSeeder.php` kamu).
3. Simpan (`Ctrl + S`), lalu jika repo sudah pernah di-*push*, tinggal jalankan perintah ini di terminal folder `aidatul-akmal`:
   ```bash
   git add README.md
   git commit -m "Update README.md Toko Aidatul Akmal"
   git push
