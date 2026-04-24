# Product Requirements Document

## 1. Ringkasan Produk

**Nama Produk:** Insan Money Tracker  
**Platform:** Mobile app (Android sebagai prioritas awal)  
**Versi Dokumen:** 1.0  
**Tanggal:** 24 April 2026

Insan Money Tracker adalah aplikasi pencatatan keuangan pribadi yang membantu pengguna mencatat pemasukan dan pengeluaran harian, memantau kondisi keuangan, dan membangun kebiasaan finansial yang lebih sehat. Fokus utama produk adalah kemudahan input transaksi, visibilitas saldo dan pengeluaran, serta laporan sederhana yang mudah dipahami.

## 2. Latar Belakang

Banyak pengguna masih mencatat pengeluaran secara manual di catatan, spreadsheet, atau bahkan tidak mencatat sama sekali. Akibatnya, mereka sulit mengetahui ke mana uang mereka digunakan, kategori pengeluaran terbesar, dan apakah pengeluaran mereka sesuai anggaran.

Aplikasi ini dirancang untuk menyederhanakan proses pencatatan keuangan pribadi agar:

- pengguna dapat mencatat transaksi dalam beberapa langkah singkat,
- pengguna dapat melihat ringkasan kondisi keuangan secara cepat,
- pengguna dapat memahami pola pengeluaran bulanan,
- pengguna dapat mulai membangun kebiasaan budgeting yang konsisten.

## 3. Tujuan Produk

### Tujuan Bisnis

- Membangun aplikasi mobile keuangan pribadi yang sederhana dan mudah digunakan.
- Menyediakan fondasi produk yang dapat dikembangkan ke fitur budgeting, target tabungan, dan insight keuangan.
- Menjadi portofolio aplikasi mobile yang menunjukkan implementasi CRUD, visualisasi data, dan local persistence.

### Tujuan Pengguna

- Mencatat pemasukan dan pengeluaran dengan cepat.
- Mengetahui total saldo saat ini.
- Melihat riwayat transaksi secara rapi.
- Memahami kategori pengeluaran terbesar.
- Melihat ringkasan keuangan per hari, minggu, atau bulan.

## 4. Persona Pengguna

### Persona 1: Mahasiswa

- Usia 18-24 tahun
- Memiliki uang saku bulanan
- Ingin mengontrol pengeluaran harian seperti makan, transportasi, dan kebutuhan kuliah
- Membutuhkan aplikasi yang sederhana dan cepat

### Persona 2: Karyawan Pemula

- Usia 22-30 tahun
- Baru mulai mengatur gaji bulanan
- Ingin tahu apakah pengeluaran masih aman sebelum akhir bulan
- Membutuhkan ringkasan bulanan dan kategori pengeluaran

## 5. Problem Statement

Pengguna kesulitan mengelola keuangan pribadi karena pencatatan transaksi tidak konsisten, tidak ada visibilitas saldo yang jelas, dan tidak ada ringkasan yang membantu mereka memahami pola pengeluaran.

## 6. Value Proposition

Insan Money Tracker memberikan cara yang cepat, sederhana, dan terstruktur untuk mencatat transaksi serta memahami kondisi keuangan pribadi tanpa proses yang rumit.

## 7. Ruang Lingkup MVP

### Fitur Dalam Scope

- Registrasi lokal sederhana atau onboarding tanpa akun
- Tambah transaksi pemasukan
- Tambah transaksi pengeluaran
- Kategori transaksi
- Riwayat transaksi
- Ringkasan saldo
- Statistik total pemasukan dan pengeluaran
- Filter transaksi berdasarkan tanggal atau kategori
- Dashboard ringkas
- Penyimpanan data lokal

### Fitur Di Luar Scope MVP

- Sinkronisasi cloud
- Login dengan Google/Apple
- Multi-device sync
- Integrasi rekening bank atau e-wallet
- Notifikasi cerdas berbasis AI
- Split bill
- Ekspor PDF/Excel
- Multi-currency

## 8. User Journey Utama

1. Pengguna membuka aplikasi untuk pertama kali.
2. Pengguna melihat onboarding singkat tentang manfaat aplikasi.
3. Pengguna masuk ke halaman dashboard.
4. Pengguna menambahkan transaksi pemasukan atau pengeluaran.
5. Pengguna melihat saldo otomatis diperbarui.
6. Pengguna membuka riwayat transaksi untuk meninjau catatan.
7. Pengguna membuka halaman statistik untuk melihat pola pengeluaran.

## 9. User Stories

### Dashboard

- Sebagai pengguna, saya ingin melihat saldo saat ini agar saya tahu kondisi keuangan saya secara cepat.
- Sebagai pengguna, saya ingin melihat total pemasukan dan pengeluaran bulan ini agar saya tahu ringkasan keuangan saya.

### Input Transaksi

- Sebagai pengguna, saya ingin menambahkan transaksi pemasukan agar pemasukan saya tercatat.
- Sebagai pengguna, saya ingin menambahkan transaksi pengeluaran agar saya bisa memantau uang yang saya keluarkan.
- Sebagai pengguna, saya ingin memilih kategori transaksi agar catatan keuangan lebih terorganisir.

### Riwayat

- Sebagai pengguna, saya ingin melihat daftar transaksi agar saya bisa meninjau transaksi sebelumnya.
- Sebagai pengguna, saya ingin memfilter transaksi berdasarkan kategori atau tanggal agar pencarian data lebih mudah.
- Sebagai pengguna, saya ingin mengedit atau menghapus transaksi jika terjadi kesalahan input.

### Statistik

- Sebagai pengguna, saya ingin melihat grafik pemasukan dan pengeluaran agar saya memahami pola keuangan saya.
- Sebagai pengguna, saya ingin melihat kategori pengeluaran terbesar agar saya tahu area pengeluaran yang perlu dikontrol.

## 10. Functional Requirements

### 10.1 Dashboard

- Sistem harus menampilkan total saldo pengguna.
- Sistem harus menampilkan total pemasukan dan total pengeluaran untuk periode aktif.
- Sistem harus menampilkan daftar transaksi terbaru.

### 10.2 Manajemen Transaksi

- Pengguna harus dapat menambahkan transaksi baru.
- Setiap transaksi harus memiliki jenis transaksi: pemasukan atau pengeluaran.
- Setiap transaksi harus memiliki nominal.
- Setiap transaksi harus memiliki tanggal.
- Setiap transaksi harus memiliki kategori.
- Transaksi dapat memiliki catatan opsional.
- Pengguna harus dapat mengedit transaksi.
- Pengguna harus dapat menghapus transaksi.

### 10.3 Kategori

- Sistem harus menyediakan kategori default seperti makan, transportasi, belanja, tagihan, hiburan, gaji, bonus, dan lainnya.
- Sistem sebaiknya mendukung penambahan kategori kustom pada iterasi berikutnya.

### 10.4 Riwayat dan Filter

- Sistem harus menampilkan riwayat transaksi dalam urutan terbaru ke terlama.
- Pengguna harus dapat memfilter transaksi berdasarkan rentang tanggal.
- Pengguna harus dapat memfilter transaksi berdasarkan kategori.
- Pengguna harus dapat memfilter transaksi berdasarkan jenis transaksi.

### 10.5 Statistik

- Sistem harus menampilkan ringkasan pemasukan dan pengeluaran per bulan.
- Sistem harus menampilkan visualisasi sederhana untuk distribusi kategori pengeluaran.
- Sistem harus menampilkan tren pengeluaran pada periode tertentu.

### 10.6 Data dan Penyimpanan

- Data transaksi harus tersimpan secara lokal pada perangkat.
- Data harus tetap tersedia setelah aplikasi ditutup dan dibuka kembali.
- Sistem harus menjaga integritas nominal dan tanggal transaksi.

## 11. Non-Functional Requirements

### Usability

- Pengguna harus dapat menambahkan transaksi dalam maksimal 3 langkah utama.
- Tampilan harus sederhana dan mudah dipahami pengguna baru.

### Performance

- Dashboard harus termuat dalam kurang dari 2 detik pada perangkat target.
- Penyimpanan dan pembacaan data lokal harus responsif untuk minimal 5.000 transaksi.

### Reliability

- Data transaksi tidak boleh hilang saat aplikasi ditutup normal.
- Validasi input harus mencegah nominal kosong atau tidak valid.

### Compatibility

- MVP diprioritaskan untuk Android.
- Struktur aplikasi sebaiknya disiapkan agar dapat dikembangkan ke iOS bila menggunakan framework cross-platform.

### Security

- Data disimpan lokal dan tidak dibagikan ke server pada fase MVP.
- Jika ada PIN atau biometrik pada iterasi lanjutan, data sensitif harus dilindungi dengan mekanisme keamanan perangkat.

## 12. Struktur Halaman

### 1. Onboarding

- Penjelasan singkat manfaat aplikasi
- Tombol mulai

### 2. Dashboard

- Kartu saldo utama
- Ringkasan pemasukan
- Ringkasan pengeluaran
- Transaksi terbaru
- Tombol tambah transaksi

### 3. Tambah/Edit Transaksi

- Input nominal
- Pilih jenis transaksi
- Pilih kategori
- Pilih tanggal
- Input catatan opsional
- Tombol simpan

### 4. Riwayat Transaksi

- List transaksi
- Filter tanggal
- Filter kategori
- Aksi edit dan hapus

### 5. Statistik

- Grafik pemasukan vs pengeluaran
- Grafik distribusi kategori pengeluaran
- Ringkasan periode

## 13. KPI dan Success Metrics

### KPI Produk

- 80% pengguna berhasil menambahkan transaksi pertama pada sesi pertama
- Rata-rata waktu input transaksi kurang dari 30 detik
- Minimal 60% transaksi memiliki kategori yang valid

### KPI Engagement

- Pengguna aktif mingguan kembali membuka aplikasi minimal 3 kali per minggu
- Pengguna mencatat minimal 10 transaksi pada bulan pertama

## 14. Risiko Produk

- Pengguna berhenti memakai aplikasi jika input terasa terlalu panjang
- Visualisasi data kurang berguna bila transaksi yang dicatat sedikit
- Penyimpanan lokal tanpa backup berisiko kehilangan data saat aplikasi dihapus

## 15. Mitigasi Risiko

- Sederhanakan form input transaksi
- Tampilkan empty state yang membantu saat data masih sedikit
- Rencanakan fitur backup/export pada fase berikutnya

## 16. Roadmap Bertahap

### Fase 1: MVP

- Dashboard
- CRUD transaksi
- Kategori default
- Riwayat transaksi
- Filter dasar
- Statistik sederhana
- Local storage

### Fase 2: Peningkatan Pengalaman

- Budget bulanan per kategori
- Target tabungan
- Kategori kustom
- PIN atau biometrik
- Pengingat pencatatan harian

### Fase 3: Pengembangan Lanjutan

- Sinkronisasi cloud
- Backup dan restore
- Ekspor laporan
- Insight keuangan otomatis
- Dukungan multi-device

## 17. Kebutuhan Teknis Awal

- Arsitektur aplikasi mobile yang modular
- State management yang konsisten
- Local database atau local persistence
- Komponen chart untuk statistik
- Validasi form transaksi

## 18. Definition of Done MVP

MVP dianggap selesai jika:

- pengguna dapat menambah, mengedit, dan menghapus transaksi,
- pengguna dapat melihat saldo dan ringkasan keuangan,
- pengguna dapat melihat riwayat transaksi,
- pengguna dapat memfilter transaksi,
- pengguna dapat melihat statistik sederhana,
- seluruh data tersimpan lokal dan tetap tersedia setelah aplikasi ditutup.

## 19. Catatan Asumsi

- PRD ini dibuat berdasarkan nama repository `apk_money_tracker_insan` karena repo belum memiliki source code atau dokumentasi tambahan.
- Target utama diasumsikan pengguna individu untuk pencatatan keuangan pribadi, bukan bisnis atau akuntansi perusahaan.
- Fokus platform awal diasumsikan Android karena penamaan proyek menggunakan istilah "apk".
