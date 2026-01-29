# SISTEM INFORMASI PUSKESMAS LIMPASU
## Website Terintegrasi dengan CRUD Database MySQL

---

## 📋 DESKRIPSI PROYEK

Sistem Informasi Manajemen Puskesmas Limpasu adalah aplikasi web berbasis PHP dan MySQL yang menggabungkan dua project:
1. **utsweb1** - Sistem data master dan transaksi Puskesmas
2. **profile_nanda** - Profile user sederhana

Website ini menyediakan:
- ✅ **8 Master Data** dengan CRUD lengkap
- ✅ **5 Transaksi Data** dengan CRUD lengkap
- ✅ **2 Laporan** dengan JOIN multi-tabel (2+ tabel)
- ✅ **Profile User** sederhana
- ✅ **Koneksi Database MySQL**

---

## 🗄️ STRUKTUR DATABASE

### **8 MASTER DATA:**

1. **master_user** - Data pengguna sistem
   - id_user, nama_lengkap, username, email, password, foto_profile, bio, telepon, alamat

2. **master_pasien** - Data pasien
   - id_pasien, nik, no_rm, nama_pasien, jenis_kelamin, tanggal_lahir, alamat, telepon, golongan_darah

3. **master_poli** - Data poli/klinik
   - id_poli, kode_poli, nama_poli, gedung, lantai, status

4. **master_tenaga_medis** - Data dokter/perawat
   - id_tenaga_medis, nip, nama, jabatan, spesialisasi, telepon, email, id_poli, status

5. **master_tindakan** - Data tindakan medis
   - id_tindakan, kode_tindakan, nama_tindakan, kategori, biaya, keterangan

6. **master_icdx** - Data diagnosa/penyakit (ICD-X)
   - id_icdx, kode_icd, nama_diagnosa, kategori, keterangan

7. **master_obat** - Data obat-obatan
   - id_obat, kode_obat, nama_obat, jenis_obat, satuan, harga_satuan, stok, keterangan

8. **master_asuransi** - Data asuransi kesehatan
   - id_asuransi, kode_asuransi, nama_asuransi, jenis_asuransi, persentase_cover, kontak, status

### **5 TRANSAKSI DATA:**

1. **transaksi_pendaftaran** - Pendaftaran pasien
   - id_pendaftaran, no_pendaftaran, id_pasien, id_poli, tanggal_daftar, jam_daftar, keluhan, status_daftar
   - **Relasi:** master_pasien, master_poli

2. **transaksi_kunjungan** - Kunjungan pasien
   - id_kunjungan, no_kunjungan, id_pendaftaran, id_pasien, id_poli, id_asuransi, tanggal_kunjungan, jam_kunjungan, status_kunjungan
   - **Relasi:** transaksi_pendaftaran, master_pasien, master_poli, master_asuransi

3. **transaksi_pemeriksaan** - Pemeriksaan medis
   - id_pemeriksaan, id_kunjungan, id_tenaga_medis, tekanan_darah, suhu_tubuh, berat_badan, tinggi_badan, keluhan_utama, anamnesa, pemeriksaan_fisik
   - **Relasi:** transaksi_kunjungan, master_tenaga_medis

4. **transaksi_diagnosa** - Diagnosa penyakit
   - id_diagnosa, id_pemeriksaan, id_icdx, jenis_diagnosa, keterangan
   - **Relasi:** transaksi_pemeriksaan, master_icdx

5. **transaksi_resep_obat** - Resep obat
   - id_resep, no_resep, id_pemeriksaan, id_obat, jumlah, dosis, aturan_pakai, keterangan, total_harga
   - **Relasi:** transaksi_pemeriksaan, master_obat

---

## 📊 LAPORAN DENGAN JOIN MULTI-TABEL

### **Laporan 1: Laporan Kunjungan Pasien**
File: `pages/laporan_kunjungan.php`

**JOIN 5 Tabel:**
- transaksi_kunjungan
- transaksi_pendaftaran
- master_pasien
- master_poli
- master_asuransi

**Fitur:**
- Filter berdasarkan periode tanggal
- Filter berdasarkan poli
- Statistik berdasarkan jenis kelamin, poli, dan asuransi
- Export/Print laporan

### **Laporan 2: Laporan Resep & Penggunaan Obat**
File: `pages/laporan_resep.php`

**JOIN 6 Tabel:**
- transaksi_resep_obat
- master_obat
- transaksi_pemeriksaan
- transaksi_kunjungan
- master_pasien
- master_tenaga_medis

**Fitur:**
- Filter berdasarkan periode tanggal
- Perhitungan total nilai resep
- Top 10 obat paling banyak digunakan
- Distribusi berdasarkan jenis obat
- Export/Print laporan

---

## 🚀 INSTALASI & KONFIGURASI

### **1. Persiapan Environment**

**Kebutuhan:**
- PHP 7.4 atau lebih tinggi
- MySQL/MariaDB 5.7 atau lebih tinggi
- Web Server (Apache/Nginx)
- XAMPP/WAMP/LAMP (recommended untuk development)

### **2. Import Database**

```bash
# 1. Buat database
CREATE DATABASE puskesmas_db;

# 2. Import file SQL
mysql -u root -p puskesmas_db < database.sql

# Atau melalui phpMyAdmin:
# - Buka phpMyAdmin
# - Buat database 'puskesmas_db'
# - Import file 'database.sql'
```

### **3. Konfigurasi Koneksi Database**

Edit file `config/database.php`:

```php
define('DB_HOST', 'localhost');
define('DB_USER', 'root');          // Sesuaikan dengan user MySQL Anda
define('DB_PASS', '');              // Sesuaikan dengan password MySQL Anda
define('DB_NAME', 'puskesmas_db');
```

### **4. Deploy ke Web Server**

```bash
# Copy folder puskesmas_webapp ke document root
# Untuk XAMPP: C:/xampp/htdocs/puskesmas_webapp
# Untuk Linux: /var/www/html/puskesmas_webapp

# Pastikan folder memiliki permission yang tepat
chmod -R 755 puskesmas_webapp/
```

### **5. Akses Website**

```
http://localhost/puskesmas_webapp/
```

---

## 📁 STRUKTUR FOLDER

```
puskesmas_webapp/
├── assets/               # CSS, JS, dan file assets
│   ├── css/
│   ├── js/
│   └── sass/
├── config/
│   └── database.php     # Konfigurasi database
├── images/              # Gambar dan foto
├── pages/               # Halaman aplikasi
│   ├── master_user.php
│   ├── master_pasien.php
│   ├── master_poli.php
│   ├── master_tenaga_medis.php
│   ├── master_tindakan.php
│   ├── master_icdx.php
│   ├── master_obat.php
│   ├── master_asuransi.php
│   ├── transaksi_pendaftaran.php
│   ├── transaksi_kunjungan.php
│   ├── transaksi_pemeriksaan.php
│   ├── transaksi_diagnosa.php
│   ├── transaksi_resep_obat.php
│   ├── laporan_kunjungan.php
│   ├── laporan_resep.php
│   ├── profile.php
│   └── sidebar.php
├── database.sql         # File SQL database
├── index.php           # Homepage
└── README.md           # Dokumentasi
```

---

## 🔧 FITUR UTAMA

### **1. Master Data (CRUD Lengkap)**
Setiap master data memiliki:
- ✅ Create (Tambah data baru)
- ✅ Read (Tampilkan data dalam tabel)
- ✅ Update (Edit data)
- ✅ Delete (Hapus data)
- ✅ Form validation
- ✅ Responsive design

### **2. Transaksi Data (CRUD Lengkap)**
Fitur tambahan:
- ✅ Relasi antar tabel (Foreign Key)
- ✅ Dropdown dinamis dari master data
- ✅ Auto-generate nomor transaksi
- ✅ Status tracking

### **3. Laporan dengan JOIN**
- ✅ Filter berdasarkan periode
- ✅ Filter berdasarkan kategori
- ✅ Statistik dan analisis data
- ✅ Export ke Print (PDF ready)

### **4. Profile User**
- ✅ Informasi user sederhana
- ✅ Edit profile
- ✅ Dashboard statistik
- ✅ Recent activity

---

## 💾 DATA DUMMY

Database sudah dilengkapi dengan data dummy untuk testing:
- ✅ 1 User (Username: nandasw)
- ✅ 4 Poli
- ✅ 5 Tenaga Medis
- ✅ 4 Pasien
- ✅ 5 Tindakan
- ✅ 5 Diagnosa (ICD-X)
- ✅ 5 Obat
- ✅ 3 Asuransi
- ✅ 4 Pendaftaran
- ✅ 3 Kunjungan
- ✅ 3 Pemeriksaan
- ✅ 3 Diagnosa
- ✅ 5 Resep Obat

---

## 🎯 CARA MENGGUNAKAN

### **1. Homepage**
- Akses `index.php`
- Navigasi menggunakan sidebar menu

### **2. Master Data**
- Pilih menu Master Data > [Pilih Tabel]
- Isi form untuk menambah data baru
- Klik tombol "Edit" untuk mengubah data
- Klik tombol "Hapus" untuk menghapus data

### **3. Transaksi**
- Pilih menu Transaksi Data > [Pilih Transaksi]
- Pilih data dari dropdown (relasi ke master)
- Simpan transaksi

### **4. Laporan**
- Pilih menu Laporan > [Pilih Laporan]
- Set filter periode dan kategori
- Klik "Filter" untuk menampilkan data
- Klik "Print" untuk mencetak laporan

### **5. Profile**
- Klik menu "Profile Saya"
- Edit informasi profile
- Lihat statistik aktivitas

---

## 🔐 LOGIN (Optional)

Sistem sudah menyediakan tabel user, namun untuk versi demo ini, login belum diimplementasikan secara penuh. User default sudah di-set di session untuk akses profile.

**Default User:**
- Username: nandasw
- Email: nanda.syalwa@email.com

---

## 📝 CATATAN PENTING

1. **Foreign Key Constraints**: Database menggunakan foreign key untuk menjaga integritas data. Hapus data master hanya jika tidak ada transaksi yang mengacu ke data tersebut.

2. **Validation**: Form sudah dilengkapi HTML5 validation. Untuk validasi yang lebih kompleks, dapat ditambahkan JavaScript custom.

3. **Security**: Untuk production, tambahkan:
   - Password hashing yang lebih kuat
   - Session management yang proper
   - Input sanitization yang lebih ketat
   - CSRF protection
   - SQL injection prevention (sudah menggunakan prepared statements)

4. **Responsive Design**: Website sudah responsive dan mobile-friendly menggunakan template Editorial.

5. **Browser Compatibility**: Tested di Chrome, Firefox, dan Edge modern browsers.

---

## 🛠️ TROUBLESHOOTING

### **Error: Connection refused**
```
Solution: Pastikan MySQL service running
- XAMPP: Start MySQL dari Control Panel
- Linux: sudo service mysql start
```

### **Error: Access denied**
```
Solution: Periksa username dan password di config/database.php
```

### **Error: Table doesn't exist**
```
Solution: Import ulang file database.sql
```

### **Error: Cannot insert/update**
```
Solution: Periksa foreign key constraints dan pastikan data master sudah ada
```

---

## 👨‍💻 DEVELOPER

**Nama:** Nanda Syalwa Nazella  
**NIM:** 2455201110016  
**Institusi:** Puskesmas Limpasu  

---

## 📄 LISENSI

Project ini dibuat untuk keperluan akademis dan pembelajaran.

---

## 📞 KONTAK & SUPPORT

Untuk pertanyaan dan dukungan:
- Email: nanda.syalwa@email.com
- Telepon: 081234567890
- Alamat: Banjarmasin, Kalimantan Selatan

---

## ✨ FITUR TAMBAHAN YANG BISA DIKEMBANGKAN

1. Sistem Login & Authentication lengkap
2. Role-based Access Control (Admin, Dokter, Perawat)
3. Upload foto profile
4. Export laporan ke PDF/Excel
5. Dashboard dengan grafik statistik
6. Notifikasi real-time
7. Backup & restore database
8. Pencarian & filter advanced
9. Audit trail/log aktivitas
10. Integrasi dengan API eksternal

---

**🎉 Selamat Menggunakan Sistem Informasi Puskesmas Limpasu! 🎉**
