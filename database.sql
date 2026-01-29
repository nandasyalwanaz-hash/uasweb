-- Database: puskesmas_db
CREATE DATABASE IF NOT EXISTS puskesmas_db;
USE puskesmas_db;

-- ========================================
-- MASTER DATA (8 Tables)
-- ========================================

-- 1. Master User (untuk profile)
CREATE TABLE master_user (
    id_user INT AUTO_INCREMENT PRIMARY KEY,
    nama_lengkap VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    foto_profile VARCHAR(255),
    bio TEXT,
    telepon VARCHAR(20),
    alamat TEXT,
    tanggal_dibuat TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Master Pasien
CREATE TABLE master_pasien (
    id_pasien INT AUTO_INCREMENT PRIMARY KEY,
    nik VARCHAR(16) UNIQUE NOT NULL,
    no_rm VARCHAR(20) UNIQUE NOT NULL,
    nama_pasien VARCHAR(100) NOT NULL,
    jenis_kelamin ENUM('Laki-laki', 'Perempuan') NOT NULL,
    tanggal_lahir DATE NOT NULL,
    alamat TEXT,
    telepon VARCHAR(20),
    golongan_darah VARCHAR(5),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Master Poli
CREATE TABLE master_poli (
    id_poli INT AUTO_INCREMENT PRIMARY KEY,
    kode_poli VARCHAR(10) UNIQUE NOT NULL,
    nama_poli VARCHAR(100) NOT NULL,
    gedung VARCHAR(50),
    lantai VARCHAR(10),
    status ENUM('Aktif', 'Nonaktif') DEFAULT 'Aktif',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. Master Tenaga Medis
CREATE TABLE master_tenaga_medis (
    id_tenaga_medis INT AUTO_INCREMENT PRIMARY KEY,
    nip VARCHAR(20) UNIQUE NOT NULL,
    nama VARCHAR(100) NOT NULL,
    jabatan VARCHAR(50) NOT NULL,
    spesialisasi VARCHAR(100),
    telepon VARCHAR(20),
    email VARCHAR(100),
    id_poli INT,
    status ENUM('Aktif', 'Nonaktif') DEFAULT 'Aktif',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_poli) REFERENCES master_poli(id_poli) ON DELETE SET NULL
);

-- 5. Master Tindakan
CREATE TABLE master_tindakan (
    id_tindakan INT AUTO_INCREMENT PRIMARY KEY,
    kode_tindakan VARCHAR(20) UNIQUE NOT NULL,
    nama_tindakan VARCHAR(200) NOT NULL,
    kategori VARCHAR(50),
    biaya DECIMAL(15,2) NOT NULL,
    keterangan TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6. Master ICDX (Diagnosa)
CREATE TABLE master_icdx (
    id_icdx INT AUTO_INCREMENT PRIMARY KEY,
    kode_icd VARCHAR(10) UNIQUE NOT NULL,
    nama_diagnosa VARCHAR(200) NOT NULL,
    kategori VARCHAR(100),
    keterangan TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 7. Master Obat
CREATE TABLE master_obat (
    id_obat INT AUTO_INCREMENT PRIMARY KEY,
    kode_obat VARCHAR(20) UNIQUE NOT NULL,
    nama_obat VARCHAR(200) NOT NULL,
    jenis_obat VARCHAR(50),
    satuan VARCHAR(20),
    harga_satuan DECIMAL(15,2) NOT NULL,
    stok INT DEFAULT 0,
    keterangan TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 8. Master Asuransi
CREATE TABLE master_asuransi (
    id_asuransi INT AUTO_INCREMENT PRIMARY KEY,
    kode_asuransi VARCHAR(20) UNIQUE NOT NULL,
    nama_asuransi VARCHAR(100) NOT NULL,
    jenis_asuransi VARCHAR(50),
    persentase_cover DECIMAL(5,2),
    kontak VARCHAR(100),
    status ENUM('Aktif', 'Nonaktif') DEFAULT 'Aktif',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ========================================
-- TRANSAKSI DATA (5 Tables)
-- ========================================

-- 1. Transaksi Pendaftaran
CREATE TABLE transaksi_pendaftaran (
    id_pendaftaran INT AUTO_INCREMENT PRIMARY KEY,
    no_pendaftaran VARCHAR(30) UNIQUE NOT NULL,
    id_pasien INT NOT NULL,
    id_poli INT NOT NULL,
    tanggal_daftar DATE NOT NULL,
    jam_daftar TIME NOT NULL,
    keluhan TEXT,
    status_daftar ENUM('Menunggu', 'Dipanggil', 'Selesai', 'Batal') DEFAULT 'Menunggu',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_pasien) REFERENCES master_pasien(id_pasien),
    FOREIGN KEY (id_poli) REFERENCES master_poli(id_poli)
);

-- 2. Transaksi Kunjungan
CREATE TABLE transaksi_kunjungan (
    id_kunjungan INT AUTO_INCREMENT PRIMARY KEY,
    no_kunjungan VARCHAR(30) UNIQUE NOT NULL,
    id_pendaftaran INT NOT NULL,
    id_pasien INT NOT NULL,
    id_poli INT NOT NULL,
    id_asuransi INT,
    tanggal_kunjungan DATE NOT NULL,
    jam_kunjungan TIME NOT NULL,
    status_kunjungan ENUM('Terdaftar', 'Sedang Diperiksa', 'Selesai') DEFAULT 'Terdaftar',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_pendaftaran) REFERENCES transaksi_pendaftaran(id_pendaftaran),
    FOREIGN KEY (id_pasien) REFERENCES master_pasien(id_pasien),
    FOREIGN KEY (id_poli) REFERENCES master_poli(id_poli),
    FOREIGN KEY (id_asuransi) REFERENCES master_asuransi(id_asuransi) ON DELETE SET NULL
);

-- 3. Transaksi Pemeriksaan
CREATE TABLE transaksi_pemeriksaan (
    id_pemeriksaan INT AUTO_INCREMENT PRIMARY KEY,
    id_kunjungan INT NOT NULL,
    id_tenaga_medis INT NOT NULL,
    tekanan_darah VARCHAR(20),
    suhu_tubuh DECIMAL(4,2),
    berat_badan DECIMAL(5,2),
    tinggi_badan DECIMAL(5,2),
    keluhan_utama TEXT,
    anamnesa TEXT,
    pemeriksaan_fisik TEXT,
    tanggal_pemeriksaan DATETIME DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_kunjungan) REFERENCES transaksi_kunjungan(id_kunjungan),
    FOREIGN KEY (id_tenaga_medis) REFERENCES master_tenaga_medis(id_tenaga_medis)
);

-- 4. Transaksi Diagnosa
CREATE TABLE transaksi_diagnosa (
    id_diagnosa INT AUTO_INCREMENT PRIMARY KEY,
    id_pemeriksaan INT NOT NULL,
    id_icdx INT NOT NULL,
    jenis_diagnosa ENUM('Primer', 'Sekunder') DEFAULT 'Primer',
    keterangan TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_pemeriksaan) REFERENCES transaksi_pemeriksaan(id_pemeriksaan),
    FOREIGN KEY (id_icdx) REFERENCES master_icdx(id_icdx)
);

-- 5. Transaksi Resep Obat
CREATE TABLE transaksi_resep_obat (
    id_resep INT AUTO_INCREMENT PRIMARY KEY,
    no_resep VARCHAR(30) UNIQUE NOT NULL,
    id_pemeriksaan INT NOT NULL,
    id_obat INT NOT NULL,
    jumlah INT NOT NULL,
    dosis VARCHAR(100),
    aturan_pakai TEXT,
    keterangan TEXT,
    total_harga DECIMAL(15,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_pemeriksaan) REFERENCES transaksi_pemeriksaan(id_pemeriksaan),
    FOREIGN KEY (id_obat) REFERENCES master_obat(id_obat)
);

-- ========================================
-- DATA DUMMY
-- ========================================

-- Data User
INSERT INTO master_user (nama_lengkap, username, email, password, bio, telepon, alamat) VALUES
('Nanda Syalwa Nazella', 'nandasw', 'nanda.syalwa@email.com', MD5('password123'), 'Admin Puskesmas Limpasu', '081234567890', 'Banjarmasin, Kalimantan Selatan');

-- Data Poli
INSERT INTO master_poli (kode_poli, nama_poli, gedung, lantai, status) VALUES
('P001', 'Poli KIA (Kesehatan Ibu dan Anak)', 'Gedung A', '1', 'Aktif'),
('P002', 'Poli Umum', 'Gedung A', '1', 'Aktif'),
('P003', 'Poli Gigi', 'Gedung B', '1', 'Aktif'),
('P004', 'Poli Gizi', 'Gedung A', '2', 'Aktif');

-- Data Tenaga Medis
INSERT INTO master_tenaga_medis (nip, nama, jabatan, spesialisasi, telepon, id_poli, status) VALUES
('198501012010012001', 'dr. Siti Aminah', 'Dokter', 'Obstetri & Ginekologi', '081234560001', 1, 'Aktif'),
('198602022011012002', 'dr. Budi Santoso', 'Dokter', 'Umum', '081234560002', 2, 'Aktif'),
('198703032012012003', 'drg. Indah Permata', 'Dokter Gigi', 'Gigi', '081234560003', 3, 'Aktif'),
('198804042013012004', 'Ns. Rina Wati, S.Kep', 'Perawat', 'Perawat Umum', '081234560004', 2, 'Aktif'),
('198905052014012005', 'Bd. Maya Sari, SST', 'Bidan', 'Kebidanan', '081234560005', 1, 'Aktif');

-- Data Pasien
INSERT INTO master_pasien (nik, no_rm, nama_pasien, jenis_kelamin, tanggal_lahir, alamat, telepon, golongan_darah) VALUES
('6371012501900001', 'RM2025001', 'Fatimah Zahra', 'Perempuan', '1990-01-25', 'Jl. Sutoyo No. 12, Banjarmasin', '081234111111', 'A'),
('6371012502920002', 'RM2025002', 'Siti Nurhaliza', 'Perempuan', '1992-02-15', 'Jl. A. Yani KM 5, Banjarmasin', '081234222222', 'B'),
('6371012503880003', 'RM2025003', 'Ahmad Fauzi', 'Laki-laki', '1988-05-20', 'Jl. Veteran No. 45, Banjarmasin', '081234333333', 'O'),
('6371012504950004', 'RM2025004', 'Dewi Anggraini', 'Perempuan', '1995-08-10', 'Jl. Simpang Ulin, Banjarbaru', '081234444444', 'AB');

-- Data Tindakan
INSERT INTO master_tindakan (kode_tindakan, nama_tindakan, kategori, biaya, keterangan) VALUES
('T001', 'Pemeriksaan Kehamilan', 'Obstetri', 50000, 'Pemeriksaan ANC rutin'),
('T002', 'USG Kehamilan', 'Obstetri', 150000, 'Ultrasonografi kandungan'),
('T003', 'Konsultasi Gizi Ibu Hamil', 'Gizi', 30000, 'Konsultasi diet ibu hamil'),
('T004', 'Pemeriksaan Umum', 'Umum', 25000, 'Pemeriksaan kesehatan umum'),
('T005', 'Cabut Gigi', 'Gigi', 75000, 'Pencabutan gigi');

-- Data ICDX
INSERT INTO master_icdx (kode_icd, nama_diagnosa, kategori, keterangan) VALUES
('Z34.9', 'Kehamilan Normal', 'Kehamilan', 'Pemeriksaan kehamilan normal'),
('O26.9', 'Kondisi terkait kehamilan', 'Kehamilan', 'Kondisi kehamilan lainnya'),
('J00', 'Nasofaringitis akut (common cold)', 'Pernafasan', 'Pilek biasa'),
('K30', 'Dispepsia', 'Pencernaan', 'Gangguan pencernaan'),
('M54.5', 'Nyeri punggung bawah', 'Muskuloskeletal', 'Low back pain');

-- Data Obat
INSERT INTO master_obat (kode_obat, nama_obat, jenis_obat, satuan, harga_satuan, stok, keterangan) VALUES
('OB001', 'Tablet Tambah Darah (Fe)', 'Suplemen', 'Tablet', 500, 1000, 'Untuk ibu hamil'),
('OB002', 'Asam Folat 400mcg', 'Vitamin', 'Tablet', 300, 800, 'Suplemen kehamilan'),
('OB003', 'Paracetamol 500mg', 'Analgesik', 'Tablet', 200, 2000, 'Pereda nyeri dan demam'),
('OB004', 'Amoxicillin 500mg', 'Antibiotik', 'Kapsul', 800, 500, 'Antibiotik spektrum luas'),
('OB005', 'Antasida Sirup', 'Antasida', 'Botol', 5000, 150, 'Untuk maag');

-- Data Asuransi
INSERT INTO master_asuransi (kode_asuransi, nama_asuransi, jenis_asuransi, persentase_cover, kontak, status) VALUES
('ASR001', 'BPJS Kesehatan', 'Pemerintah', 100.00, '1500400', 'Aktif'),
('ASR002', 'Asuransi Mandiri Inhealth', 'Swasta', 80.00, '021-52960000', 'Aktif'),
('ASR003', 'Prudential', 'Swasta', 75.00, '1500085', 'Aktif');

-- Data Transaksi Pendaftaran
INSERT INTO transaksi_pendaftaran (no_pendaftaran, id_pasien, id_poli, tanggal_daftar, jam_daftar, keluhan, status_daftar) VALUES
('REG20250129001', 1, 1, '2025-01-29', '08:00:00', 'Kontrol kehamilan rutin', 'Selesai'),
('REG20250129002', 2, 1, '2025-01-29', '09:00:00', 'USG kehamilan 20 minggu', 'Selesai'),
('REG20250129003', 3, 2, '2025-01-29', '10:00:00', 'Batuk pilek 3 hari', 'Selesai'),
('REG20250129004', 4, 4, '2025-01-29', '11:00:00', 'Konsultasi gizi', 'Menunggu');

-- Data Transaksi Kunjungan
INSERT INTO transaksi_kunjungan (no_kunjungan, id_pendaftaran, id_pasien, id_poli, id_asuransi, tanggal_kunjungan, jam_kunjungan, status_kunjungan) VALUES
('KNJ20250129001', 1, 1, 1, 1, '2025-01-29', '08:15:00', 'Selesai'),
('KNJ20250129002', 2, 2, 1, 1, '2025-01-29', '09:15:00', 'Selesai'),
('KNJ20250129003', 3, 3, 2, 1, '2025-01-29', '10:15:00', 'Selesai');

-- Data Transaksi Pemeriksaan
INSERT INTO transaksi_pemeriksaan (id_kunjungan, id_tenaga_medis, tekanan_darah, suhu_tubuh, berat_badan, tinggi_badan, keluhan_utama, anamnesa, pemeriksaan_fisik) VALUES
(1, 5, '110/70', 36.5, 65.5, 158, 'Kontrol kehamilan 24 minggu', 'Pasien hamil anak pertama, usia kehamilan 24 minggu, tidak ada keluhan', 'Kondisi umum baik, DJJ 145x/menit, TFU 24 cm'),
(2, 1, '120/80', 36.8, 62.0, 160, 'USG kehamilan 20 minggu', 'Pasien hamil anak kedua, ingin USG untuk cek perkembangan janin', 'Janin tunggal hidup, biometri sesuai usia kehamilan'),
(3, 2, '120/80', 37.2, 70.0, 170, 'Batuk pilek 3 hari, demam ringan', 'Batuk berdahak, hidung tersumbat, demam naik turun', 'Faring hiperemis, tonsil T1-T1, tidak ada rhonki');

-- Data Transaksi Diagnosa
INSERT INTO transaksi_diagnosa (id_pemeriksaan, id_icdx, jenis_diagnosa, keterangan) VALUES
(1, 1, 'Primer', 'Kehamilan 24 minggu normal'),
(2, 1, 'Primer', 'Kehamilan 20 minggu normal'),
(3, 3, 'Primer', 'ISPA (Infeksi Saluran Pernafasan Akut)');

-- Data Transaksi Resep Obat
INSERT INTO transaksi_resep_obat (no_resep, id_pemeriksaan, id_obat, jumlah, dosis, aturan_pakai, total_harga) VALUES
('RSP20250129001', 1, 1, 30, '1 tablet', '1x1 sehari sesudah makan', 15000),
('RSP20250129002', 1, 2, 30, '1 tablet', '1x1 sehari sesudah makan', 9000),
('RSP20250129003', 2, 1, 30, '1 tablet', '1x1 sehari sesudah makan', 15000),
('RSP20250129004', 3, 3, 10, '500mg', '3x1 bila demam', 2000),
('RSP20250129005', 3, 4, 10, '500mg', '3x1 sesudah makan', 8000);
