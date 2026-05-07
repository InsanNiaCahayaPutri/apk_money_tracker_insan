# Product Requirements Document

## 1. Ringkasan Dokumen

**Nama Produk:** SanMoney Tracker  
**Package Name Android:** `com.ti24a6.app23`  
**Platform:** Android (Flutter)  
**Versi Dokumen:** 2.1  
**Tanggal Pembaruan:** 7 Mei 2026  
**Status Produk:** Sudah dirilis dan diunggah ke Google Play Console

Dokumen ini menggambarkan kondisi aplikasi SanMoney Tracker yang sudah dirilis saat ini. Fokus PRD ini adalah mendokumentasikan fitur yang benar-benar tersedia pada build sekarang, bukan rencana pengembangan jangka panjang.

## 2. Gambaran Produk Saat Ini

SanMoney Tracker adalah aplikasi pencatatan keuangan pribadi berbasis Flutter untuk membantu pengguna mencatat pemasukan dan pengeluaran, melihat ringkasan saldo, meninjau jurnal transaksi, membaca statistik sederhana, dan mengatur profil serta preferensi aplikasi.

Versi rilis saat ini menonjolkan UI Flutter yang fungsional, alur penggunaan yang lengkap dari onboarding sampai transaksi, serta navigasi yang seluruh tombol utamanya sudah aktif dan dapat digunakan. Tampilan aplikasi juga sudah memiliki efek visual dan animasi ringan yang mendukung kesan produk tanpa mengganggu alur penggunaan. Aplikasi berjalan tanpa database dan tanpa penyimpanan backend. Seluruh state dikelola di sisi aplikasi selama sesi berjalan.

## 3. Tujuan Produk Saat Ini

### Tujuan Pengguna

- Mencatat transaksi pemasukan dan pengeluaran dengan cepat.
- Menetapkan saldo awal sebelum mulai memakai aplikasi.
- Melihat saldo, total pemasukan, dan total pengeluaran secara langsung.
- Meninjau riwayat transaksi dalam bentuk jurnal.
- Melihat statistik keuangan sederhana berdasarkan transaksi yang sudah dimasukkan.
- Mengubah profil dan preferensi aplikasi dari dalam aplikasi.

### Tujuan Produk

- Menyediakan aplikasi money tracker Android dengan UI Flutter yang siap dipresentasikan dan dipublikasikan.
- Menyajikan pengalaman penggunaan yang utuh dan konsisten di seluruh halaman utama.
- Menjadi produk rilis yang stabil secara fungsional untuk kebutuhan demo, portofolio, dan distribusi awal.

## 4. Ruang Lingkup Rilis Saat Ini

### Fitur yang Tersedia

- Splash screen
- Onboarding
- Login
- Registrasi
- Pengaturan saldo awal
- Dashboard ringkasan keuangan
- Form tambah transaksi
- Jurnal transaksi
- Statistik keuangan
- Profil pengguna
- Pengaturan aplikasi
- Edit transaksi
- Hapus transaksi
- Edit profil
- Logout
- Pengaturan bahasa, mata uang, mode gelap, biometrik, saran pintar, dan frekuensi laporan
- Halaman bantuan/support di pengaturan
- Pilihan banyak bahasa pada aplikasi
- Efek animasi ringan pada splash screen dan beberapa elemen tampilan utama

### Kondisi Implementasi

- UI dibangun dengan Flutter dan seluruh alur utama sudah dapat dijalankan.
- Seluruh tombol utama pada halaman aplikasi sudah memiliki aksi dan berfungsi sesuai layar masing-masing.
- Data aplikasi tidak menggunakan database lokal maupun database online.
- Data tidak tersinkron ke server dan tidak memiliki mekanisme login backend.
- State aplikasi dikelola secara lokal di memori menggunakan Riverpod.
- Aset Play Store untuk kebutuhan publikasi dinyatakan lengkap: icon aplikasi, screenshot, dan banner.
- Label aplikasi Android sudah menggunakan nama produk `SanMoney Tracker`.

## 5. Pengguna Sasaran

- Pengguna individu yang ingin mencoba aplikasi pencatatan keuangan sederhana.
- Mahasiswa atau pekerja yang membutuhkan simulasi pencatatan pemasukan dan pengeluaran harian.
- Reviewer, dosen, recruiter, atau pihak evaluasi yang menilai kualitas implementasi UI dan alur aplikasi Flutter.

## 6. Problem Statement

Pengguna membutuhkan aplikasi pencatatan keuangan yang sederhana, mudah dipahami, dan langsung dapat dipakai untuk mencoba alur pencatatan saldo awal, pemasukan, pengeluaran, jurnal, dan statistik tanpa konfigurasi teknis yang rumit.

## 7. Value Proposition

SanMoney Tracker menawarkan pengalaman pencatatan keuangan pribadi yang ringan dan langsung dapat digunakan melalui UI Flutter yang lengkap, navigasi yang aktif di seluruh fitur utama, dan tampilan statistik yang mudah dipahami.

## 8. Arsitektur Produk Saat Ini

### Teknologi

- Flutter
- Dart
- Riverpod untuk state management

### Model Data dan Penyimpanan

- Tidak menggunakan database.
- Tidak menggunakan API backend.
- Tidak menggunakan sinkronisasi cloud.
- Transaksi, profil, dan pengaturan dikelola pada state aplikasi selama sesi aktif.

## 9. Alur Pengguna Utama

1. Pengguna membuka aplikasi dan melihat splash screen.
2. Pengguna melewati onboarding.
3. Pengguna masuk melalui halaman login atau membuat akun melalui registrasi.
4. Pengguna mengisi saldo awal.
5. Pengguna masuk ke halaman utama dengan navigasi bawah.
6. Pengguna menambah transaksi pemasukan atau pengeluaran.
7. Pengguna melihat hasilnya pada dashboard, jurnal, dan statistik.
8. Pengguna dapat memperbarui transaksi, menghapus transaksi, memperbarui profil, membuka pengaturan, dan logout.

## 10. Struktur Halaman

### 10.1 Splash Screen

- Menampilkan identitas awal aplikasi sebelum alur masuk dimulai.
- Menggunakan efek visual ringan agar tampilan pembuka terasa lebih menarik dan modern.

### 10.2 Onboarding

- Menjelaskan manfaat aplikasi secara singkat.
- Dilanjutkan dengan pemilihan bahasa aplikasi sebelum masuk ke autentikasi.
- Tombol lanjut menuju proses autentikasi.

### 10.3 Login

- Input email
- Input password
- Checkbox remember me
- Tombol sign in
- Tombol continue with Google
- Tombol forgot password
- Tombol menuju registrasi

Catatan: autentikasi pada rilis saat ini bersifat lokal pada level state aplikasi dan belum terhubung ke layanan backend.

### 10.4 Registrasi

- Input nama lengkap
- Input email
- Input nomor HP
- Input password
- Tombol daftar
- Tombol kembali ke login

### 10.5 Initial Setup

- Input saldo awal
- Validasi nominal
- Tombol simpan saldo awal dan lanjutkan

Saldo awal disimpan sebagai transaksi pertama pada sesi aplikasi.

### 10.6 Dashboard

- Ringkasan saldo
- Ringkasan pemasukan dan pengeluaran
- Komponen promo/informasi dengan animasi ringan
- Quick action ke tambah transaksi
- Quick action ke statistik
- Daftar transaksi terbaru
- Aksi edit dan hapus transaksi dari daftar terbaru

### 10.7 Tambah Transaksi

- Input nominal
- Pilihan jenis transaksi: expense atau income
- Input nama transaksi
- Pilihan kategori transaksi
- Pilihan tanggal transaksi
- Input catatan
- Tombol simpan transaksi

Kategori yang tersedia saat ini mencakup lebih dari set awal dan ditampilkan dalam bentuk daftar pilihan/dropdown agar tidak memakan banyak ruang.

Contoh kategori aktif saat ini:

- Expense: `food`, `transport`, `groceries`, `lifestyle`, `bills`, `shopping`, `health`, `education`, `entertainment`
- Income: `salary`, `freelance`, `bonus`, `investment`, `gift`, `opening_balance`

### 10.8 Jurnal Transaksi

- Daftar riwayat transaksi
- Filter `all`
- Filter `income`
- Filter `expense`
- Filter kategori dinamis berdasarkan transaksi yang sudah dibuat
- Aksi hapus transaksi

Catatan: pada kondisi aplikasi saat ini, halaman jurnal difokuskan untuk melihat dan memfilter riwayat, sedangkan aksi edit transaksi tidak menjadi fokus utama dari layar jurnal.

### 10.9 Statistik

- Ringkasan periode aktif
- Pilihan periode `weekly`, `monthly`, `yearly`
- Total pemasukan
- Total pengeluaran
- Arus kas bersih
- Progress indikator savings rate
- Grafik arus kas
- Laporan keuangan ringkas
- Tombol ekspor PDF dan CSV sebagai touchpoint UI laporan
- Insight keuangan berbasis data transaksi yang ada

Catatan: pilihan periode saat ini berfungsi pada level state/filter tampilan. Perhitungan statistik tetap berbasis transaksi yang tersimpan pada sesi aplikasi saat berjalan.

### 10.10 Profil

- Informasi akun
- Saldo saat ini
- Total transaksi
- Tombol update profile
- Tombol app settings
- Tombol sign out

### 10.11 Pengaturan Aplikasi

- Toggle biometric lock
- Toggle smart spending suggestions
- Toggle dark mode
- Pilihan mata uang: IDR, USD, SGD
- Pilihan bahasa: Indonesia, English, Melayu, Spanish, French, German, Arabic, Hindi, Japanese, Korean, Chinese, Thai
- Pilihan frekuensi laporan: weekly, monthly, yearly
- Halaman bantuan/support yang dapat dibuka dari pengaturan
- Informasi versi aplikasi `SanMoney Tracker 1.0.1+2`

## 11. Functional Requirements

### 11.1 Navigasi dan Alur

- Sistem harus menampilkan alur splash, onboarding, login/register, initial setup, lalu home.
- Sistem harus menyediakan bottom navigation dengan lima tab: dashboard, add transaction, journal, statistics, dan profile.
- Setiap tombol utama harus mengarah ke aksi atau perpindahan layar yang valid.

### 11.2 Autentikasi dan Setup

- Pengguna harus dapat masuk dari halaman login.
- Pengguna harus dapat mendaftar dari halaman registrasi.
- Pengguna harus dapat menetapkan saldo awal sebelum menggunakan halaman utama.
- Sistem harus membuat saldo awal sebagai transaksi pertama.

### 11.3 Manajemen Transaksi

- Pengguna harus dapat menambahkan transaksi baru.
- Transaksi harus memiliki jenis income atau expense.
- Transaksi harus memiliki nominal valid.
- Transaksi harus memiliki judul transaksi.
- Transaksi harus dapat diberi kategori.
- Transaksi harus dapat diberi tanggal.
- Transaksi dapat memiliki catatan opsional.
- Pengguna harus dapat mengedit transaksi.
- Pengguna harus dapat menghapus transaksi.

### 11.4 Dashboard dan Jurnal

- Sistem harus menampilkan ringkasan saldo saat ini.
- Sistem harus menampilkan daftar transaksi terbaru pada dashboard.
- Sistem harus menampilkan daftar riwayat transaksi pada jurnal.
- Sistem harus menyediakan filter jurnal berdasarkan jenis dan kategori yang tersedia pada transaksi aktif.

### 11.5 Statistik

- Sistem harus menghitung total pemasukan.
- Sistem harus menghitung total pengeluaran.
- Sistem harus menghitung saldo bersih.
- Sistem harus menampilkan grafik arus kas sederhana.
- Sistem harus menampilkan insight teks berdasarkan transaksi yang tersedia.

### 11.6 Profil dan Pengaturan

- Pengguna harus dapat memperbarui nama, pekerjaan, nomor HP, dan domisili.
- Pengguna harus dapat mengubah pengaturan aplikasi yang tersedia pada halaman settings.
- Pengguna harus dapat membuka halaman bantuan/support dari pengaturan aplikasi.
- Pengguna harus dapat mengganti bahasa aplikasi dari pilihan bahasa yang tersedia.
- Pengguna harus dapat logout kembali ke halaman login.

## 12. Non-Functional Requirements

### Usability

- Antarmuka harus mudah dipahami untuk pengguna umum.
- Alur tombol utama harus jelas dan dapat diselesaikan tanpa kebingungan.
- Seluruh layar utama harus dapat digunakan sebagai demo aplikasi yang utuh.

### Performance

- Perpindahan antarhalaman harus responsif pada perangkat Android target.
- Penambahan, pengeditan, dan penghapusan transaksi harus langsung tercermin pada UI aktif.

### Reliability

- Validasi nominal dan judul transaksi harus mencegah input kosong atau tidak valid.
- Validasi saldo awal harus mencegah input non-numerik atau kurang dari sama dengan nol.
- Setiap aksi tombol utama harus memberikan hasil yang konsisten pada state aplikasi.

### Compatibility

- Aplikasi ditujukan untuk Android.
- Implementasi UI menggunakan Flutter sehingga codebase tetap berada pada jalur cross-platform, meskipun rilis saat ini difokuskan ke Android.

### Data Handling

- Aplikasi tidak menyimpan data ke database.
- Aplikasi tidak menyimpan data ke server.
- Data sesi tidak dirancang sebagai penyimpanan permanen pada versi rilis saat ini.

## 13. Batasan Produk Saat Ini

- Tidak ada database lokal.
- Tidak ada backend autentikasi.
- Tidak ada sinkronisasi cloud.
- Tidak ada backup dan restore.
- Tidak ada ekspor PDF atau Excel.
- Tidak ada integrasi bank atau e-wallet.
- Tidak ada persistence data lintas restart aplikasi yang dijamin pada PRD ini.

## 14. Status Aset Rilis

- Package Android sudah ditetapkan sebagai `com.ti24a6.app23`.
- Label aplikasi Android ditetapkan sebagai `SanMoney Tracker`.
- Icon launcher Android tersedia pada resource aplikasi.
- Aset Play Store untuk publikasi dinyatakan sudah lengkap, mencakup icon, screenshot, dan banner.
- Aplikasi sudah diunggah ke Google Play Console.

## 15. Definition of Done untuk Kondisi Rilis Saat Ini

Rilis SanMoney Tracker saat ini dianggap memenuhi target dokumen bila:

- UI Flutter seluruh halaman utama dapat dibuka dan digunakan,
- seluruh tombol utama pada aplikasi berfungsi,
- pengguna dapat login atau registrasi lalu melanjutkan ke saldo awal,
- pengguna dapat menambah, mengedit, dan menghapus transaksi,
- dashboard, jurnal, statistik, profil, dan pengaturan dapat diakses,
- aplikasi berjalan tanpa database,
- aset publikasi Play Store sudah tersedia lengkap untuk proses rilis.

## 16. Catatan Dokumentasi

- Dokumen ini diperbarui agar sesuai dengan kondisi aplikasi yang sudah dirilis, bukan lagi dokumen asumsi MVP awal.
- Informasi tentang kelengkapan aset Play Store mengikuti status rilis yang diberikan untuk aplikasi saat ini.
- Jika ada pengembangan lanjutan setelah rilis ini, PRD sebaiknya dipisahkan antara "kondisi rilis saat ini" dan "roadmap versi berikutnya".
