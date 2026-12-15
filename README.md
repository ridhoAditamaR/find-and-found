# FIND & FOUND

FIND & FOUND adalah aplikasi web berbasis PHP dan MySQL untuk membantu mahasiswa melaporkan, mencari, dan mengklaim barang hilang maupun barang temuan di lingkungan kampus.

README ini menjelaskan cara menjalankan aplikasi di komputer lokal agar mentor, dosen, atau penguji dapat mencoba fitur website.

## Fitur utama

- Login dan registrasi pengguna.
- Pencarian serta filter barang berdasarkan nama, kategori, lokasi, tanggal, dan status.
- Melihat detail barang dan informasi pengambilan.
- Membuat laporan kehilangan atau penemuan.
- Mengajukan klaim dengan bukti kepemilikan.
- Memantau status laporan dan klaim.
- Dashboard admin untuk memeriksa laporan/klaim dan memperbarui status.

## Tim Pengembang

| Peran | Tanggung jawab | Anggota |
| --- | --- | --- |
| Repo Maintainer | Mengelola repositori, pengaturan Git, dan struktur folder proyek | Ridho |
| PRD: Scope & User Flow | Menyusun ruang lingkup produk, kebutuhan pengguna, dan alur sistem | Alisyah |
| PRD: Tech & Components | Mendokumentasikan kebutuhan teknologi dan komponen sistem | Anjar |
| Quality Assurance & Usability Testing | Menyiapkan skenario pengujian, mengoordinasikan uji coba website, mencatat kendala pengguna, dan mendokumentasikan hasil evaluasi | Afdal |
| README & PR Reviewer | Memelihara dokumentasi README serta memeriksa perubahan dan Pull Request sebelum digabungkan | Barrie |

## Teknologi

- PHP 8.3 atau lebih baru
- MySQL 8.0 atau lebih baru
- HTML, CSS, dan JavaScript
- PDO untuk koneksi database
- Apache sebagai web server (misalnya melalui XAMPP atau Laragon)

Versi PHP dan MySQL tersebut mengikuti lingkungan yang tercatat pada file dump database proyek. Versi lain mungkin dapat digunakan, tetapi belum diverifikasi.

## Persiapan

Pastikan perangkat sudah memiliki:

1. [Git](https://git-scm.com/downloads)
2. [XAMPP](https://www.apachefriends.org/) atau [Laragon](https://laragon.org/) yang menyediakan Apache, PHP, dan MySQL.
3. Browser web modern.

## Instalasi dan menjalankan secara lokal

### 1. Clone repository

Buka Terminal, PowerShell, atau Git Bash. Masuk ke folder web server:

- XAMPP: `C:\xampp\htdocs`
- Laragon: `C:\laragon\www`

Kemudian jalankan:

```bash
git clone https://github.com/ridhoAditamaR/find-and-found.git
```

Struktur folder aplikasi berada di dalam folder repository, yaitu `find-and-found/Find-and-Found/`.

### 2. Jalankan Apache dan MySQL

Buka XAMPP Control Panel atau Laragon, lalu jalankan layanan **Apache** dan **MySQL**.

### 3. Buat database

1. Buka phpMyAdmin melalui [http://localhost/phpmyadmin](http://localhost/phpmyadmin).
2. Buat database baru dengan nama `find_found_db`.
3. Gunakan collation `utf8mb4_unicode_ci` jika diminta memilih collation.
4. Pilih database `find_found_db`, buka tab **Import**, lalu pilih file `find_found_db (2).sql` yang berada di folder utama repository.
5. Jalankan proses import dan pastikan tidak ada pesan error.

> File SQL tersebut merupakan dump database proyek dan berisi beberapa data contoh. Gunakan database lokal khusus untuk pengujian, bukan database produksi.

### 4. Periksa konfigurasi database

Buka file:

```
Find-and-Found/config/database.php
```

Konfigurasi bawaan proyek:

```php
$host = 'localhost';
$dbname = 'find_found_db';
$username = 'root';
$password = '';
```

Konfigurasi tersebut sesuai dengan pengaturan MySQL default pada instalasi XAMPP tertentu. Jika MySQL lokal menggunakan username atau password berbeda, sesuaikan nilai `$username` dan `$password` dengan konfigurasi komputer masing-masing.

Jangan unggah password database pribadi ke repository publik.

### 5. Buka website

Jika repository di-clone ke folder web server dengan nama `find-and-found`, buka alamat berikut:

[http://localhost/find-and-found/Find-and-Found/](http://localhost/find-and-found/Find-and-Found/)

Jika nama folder hasil clone atau lokasi instalasi berbeda, sesuaikan alamat URL dengan lokasi folder tersebut.

### 6. Uji koneksi database jika diperlukan

Buka alamat berikut di browser:

[http://localhost/find-and-found/Find-and-Found/test_koneksi.php](http://localhost/find-and-found/Find-and-Found/test_koneksi.php)

Jika berhasil, halaman akan menampilkan pesan **Koneksi Database Berhasil!** beserta nama database. Setelah pengujian, hapus atau nonaktifkan file `test_koneksi.php` dari lingkungan yang dapat diakses publik.

## Membuat akun administrator lokal

Repository menyediakan file `Find-and-Found/buat_admin.php` untuk membuat akun administrator lokal.

1. Pastikan database sudah berhasil diimpor dan koneksi database berjalan.
2. Buka alamat berikut satu kali:

   `http://localhost/find-and-found/Find-and-Found/buat_admin.php`

3. Jika berhasil, file akan menampilkan pesan bahwa akun admin berhasil dibuat.
4. Setelah akun berhasil dibuat, segera hapus atau ubah nama file `buat_admin.php` agar tidak dapat dijalankan kembali oleh pengunjung.

**Kredensial administrator yang ditetapkan oleh script saat ini:**

| Kolom | Nilai |
| --- | --- |
| Email | `admin@bsi.ac.id` |
| Password | `Admin12345` |

Script membuat password menggunakan `password_hash()`. Kredensial di atas hanya untuk pengujian lokal. Ganti password untuk penggunaan selain pengujian dan jangan gunakan akun ini pada server publik.

Jika script menampilkan kegagalan karena email sudah terdaftar, jangan jalankan berulang kali. Periksa tabel pengguna di database dan gunakan akun admin yang sudah tersedia.

## Catatan untuk pengujian

- Gunakan data contoh atau data dummy saat demonstrasi.
- Jangan masukkan password pribadi, data mahasiswa asli, atau informasi sensitif ke lingkungan demo.
- Fitur yang memerlukan layanan eksternal seperti pengiriman email mungkin memerlukan konfigurasi tambahan. Konfigurasi layanan tersebut tidak disediakan dalam panduan ini.
- Jika halaman tidak dapat dibuka, pastikan Apache aktif dan URL mengarah ke folder `Find-and-Found`.
- Jika muncul pesan koneksi database gagal, periksa apakah MySQL aktif, nama database benar, dan username/password pada `config/database.php` sesuai.
- Jika gambar unggahan tidak muncul, periksa izin tulis folder `Find-and-Found/uploads/` dan pastikan folder tersebut tersedia.

## Struktur repository

```
find-and-found/
├── Find-and-Found/
│   ├── admin/                 # Halaman dan proses administrator
│   ├── assets/                # Asset tampilan
│   ├── auth/                  # Login, registrasi, dan logout
│   ├── config/
│   │   └── database.php       # Konfigurasi koneksi database
│   ├── mahasiswa/             # Halaman dan proses pengguna
│   ├── uploads/               # Berkas unggahan
│   ├── index.html             # Halaman awal
│   ├── buat_admin.php         # Script pembuatan admin lokal
│   └── test_koneksi.php       # Script uji koneksi database
├── docs/                      # Dokumentasi proyek
├── find_found_db (2).sql      # Dump database
├── PRD.md                     # Product Requirements Document
└── README.md
```

## Dokumentasi

- [Product Requirements Document](PRD.md)
- [Panduan Git dan pembagian branch](docs/git-workflow.md)

## Repository

[https://github.com/ridhoAditamaR/find-and-found](https://github.com/ridhoAditamaR/find-and-found)
