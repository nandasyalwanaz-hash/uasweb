-- ================================================================================
-- CONTOH QUERY SQL UNTUK LAPORAN
-- Database: puskesmas_db
-- ================================================================================

-- ================================================================================
-- LAPORAN 1: KUNJUNGAN PASIEN (JOIN 5 TABEL)
-- ================================================================================

-- Query utama laporan kunjungan
SELECT 
    tk.no_kunjungan,
    tk.tanggal_kunjungan,
    tk.jam_kunjungan,
    tk.status_kunjungan,
    tp.no_pendaftaran,
    tp.keluhan as keluhan_pendaftaran,
    mp.no_rm,
    mp.nama_pasien,
    mp.jenis_kelamin,
    mp.alamat as alamat_pasien,
    mp.telepon as telepon_pasien,
    mpoli.nama_poli,
    mpoli.gedung,
    mpoli.lantai,
    ma.nama_asuransi,
    ma.jenis_asuransi,
    ma.persentase_cover
FROM transaksi_kunjungan tk
INNER JOIN transaksi_pendaftaran tp ON tk.id_pendaftaran = tp.id_pendaftaran
INNER JOIN master_pasien mp ON tk.id_pasien = mp.id_pasien
INNER JOIN master_poli mpoli ON tk.id_poli = mpoli.id_poli
LEFT JOIN master_asuransi ma ON tk.id_asuransi = ma.id_asuransi
WHERE tk.tanggal_kunjungan BETWEEN '2025-01-01' AND '2025-01-31'
ORDER BY tk.tanggal_kunjungan DESC, tk.jam_kunjungan DESC;

-- Statistik berdasarkan jenis kelamin
SELECT 
    mp.jenis_kelamin,
    COUNT(*) as jumlah_kunjungan
FROM transaksi_kunjungan tk
INNER JOIN master_pasien mp ON tk.id_pasien = mp.id_pasien
WHERE tk.tanggal_kunjungan BETWEEN '2025-01-01' AND '2025-01-31'
GROUP BY mp.jenis_kelamin;

-- Statistik berdasarkan poli
SELECT 
    mpoli.nama_poli,
    COUNT(*) as jumlah_kunjungan
FROM transaksi_kunjungan tk
INNER JOIN master_poli mpoli ON tk.id_poli = mpoli.id_poli
WHERE tk.tanggal_kunjungan BETWEEN '2025-01-01' AND '2025-01-31'
GROUP BY mpoli.nama_poli
ORDER BY jumlah_kunjungan DESC;

-- Statistik berdasarkan asuransi
SELECT 
    COALESCE(ma.nama_asuransi, 'Umum/Pribadi') as jenis_pembayaran,
    COUNT(*) as jumlah_kunjungan
FROM transaksi_kunjungan tk
LEFT JOIN master_asuransi ma ON tk.id_asuransi = ma.id_asuransi
WHERE tk.tanggal_kunjungan BETWEEN '2025-01-01' AND '2025-01-31'
GROUP BY ma.nama_asuransi
ORDER BY jumlah_kunjungan DESC;

-- ================================================================================
-- LAPORAN 2: RESEP & PENGGUNAAN OBAT (JOIN 6 TABEL)
-- ================================================================================

-- Query utama laporan resep obat
SELECT 
    tro.no_resep,
    tro.jumlah,
    tro.dosis,
    tro.aturan_pakai,
    tro.total_harga,
    tro.created_at as tanggal_resep,
    mo.kode_obat,
    mo.nama_obat,
    mo.jenis_obat,
    mo.satuan,
    mo.harga_satuan,
    tp.tanggal_pemeriksaan,
    mp.no_rm,
    mp.nama_pasien,
    mp.jenis_kelamin,
    mp.tanggal_lahir,
    tk.no_kunjungan,
    tk.tanggal_kunjungan,
    tm.nama as nama_dokter,
    tm.jabatan as jabatan_dokter
FROM transaksi_resep_obat tro
INNER JOIN master_obat mo ON tro.id_obat = mo.id_obat
INNER JOIN transaksi_pemeriksaan tp ON tro.id_pemeriksaan = tp.id_pemeriksaan
INNER JOIN transaksi_kunjungan tk ON tp.id_kunjungan = tk.id_kunjungan
INNER JOIN master_pasien mp ON tk.id_pasien = mp.id_pasien
INNER JOIN master_tenaga_medis tm ON tp.id_tenaga_medis = tm.id_tenaga_medis
WHERE DATE(tro.created_at) BETWEEN '2025-01-01' AND '2025-01-31'
ORDER BY tro.created_at DESC;

-- Total nilai resep per periode
SELECT 
    DATE_FORMAT(created_at, '%Y-%m') as bulan,
    COUNT(*) as jumlah_resep,
    SUM(total_harga) as total_nilai
FROM transaksi_resep_obat
GROUP BY bulan
ORDER BY bulan DESC;

-- Top 10 obat paling banyak digunakan
SELECT 
    mo.nama_obat,
    mo.jenis_obat,
    mo.satuan,
    SUM(tro.jumlah) as total_jumlah,
    COUNT(*) as frekuensi_resep,
    SUM(tro.total_harga) as total_nilai
FROM transaksi_resep_obat tro
INNER JOIN master_obat mo ON tro.id_obat = mo.id_obat
WHERE DATE(tro.created_at) BETWEEN '2025-01-01' AND '2025-01-31'
GROUP BY mo.id_obat, mo.nama_obat, mo.jenis_obat, mo.satuan
ORDER BY total_jumlah DESC
LIMIT 10;

-- Distribusi berdasarkan jenis obat
SELECT 
    mo.jenis_obat,
    COUNT(*) as jumlah_resep,
    SUM(tro.total_harga) as total_nilai
FROM transaksi_resep_obat tro
INNER JOIN master_obat mo ON tro.id_obat = mo.id_obat
WHERE DATE(tro.created_at) BETWEEN '2025-01-01' AND '2025-01-31'
GROUP BY mo.jenis_obat
ORDER BY jumlah_resep DESC;

-- ================================================================================
-- QUERY TAMBAHAN UNTUK ANALISIS
-- ================================================================================

-- Laporan pemeriksaan lengkap dengan diagnosa
SELECT 
    tp.tanggal_pemeriksaan,
    mp.nama_pasien,
    mp.no_rm,
    tm.nama as dokter,
    mpoli.nama_poli,
    tp.keluhan_utama,
    tp.anamnesa,
    mi.nama_diagnosa as diagnosa,
    mi.kode_icd
FROM transaksi_pemeriksaan tp
INNER JOIN transaksi_kunjungan tk ON tp.id_kunjungan = tk.id_kunjungan
INNER JOIN master_pasien mp ON tk.id_pasien = mp.id_pasien
INNER JOIN master_tenaga_medis tm ON tp.id_tenaga_medis = tm.id_tenaga_medis
INNER JOIN master_poli mpoli ON tk.id_poli = mpoli.id_poli
LEFT JOIN transaksi_diagnosa td ON tp.id_pemeriksaan = td.id_pemeriksaan
LEFT JOIN master_icdx mi ON td.id_icdx = mi.id_icdx
WHERE tp.tanggal_pemeriksaan BETWEEN '2025-01-01' AND '2025-01-31'
ORDER BY tp.tanggal_pemeriksaan DESC;

-- Statistik diagnosa paling sering
SELECT 
    mi.kode_icd,
    mi.nama_diagnosa,
    mi.kategori,
    COUNT(*) as jumlah_kasus
FROM transaksi_diagnosa td
INNER JOIN master_icdx mi ON td.id_icdx = mi.id_icdx
INNER JOIN transaksi_pemeriksaan tp ON td.id_pemeriksaan = tp.id_pemeriksaan
WHERE tp.tanggal_pemeriksaan BETWEEN '2025-01-01' AND '2025-01-31'
GROUP BY mi.id_icdx, mi.kode_icd, mi.nama_diagnosa, mi.kategori
ORDER BY jumlah_kasus DESC
LIMIT 10;

-- Laporan aktivitas tenaga medis
SELECT 
    tm.nama,
    tm.jabatan,
    mpoli.nama_poli,
    COUNT(DISTINCT tp.id_pemeriksaan) as jumlah_pemeriksaan,
    COUNT(DISTINCT tk.id_pasien) as jumlah_pasien_unik
FROM master_tenaga_medis tm
LEFT JOIN transaksi_pemeriksaan tp ON tm.id_tenaga_medis = tp.id_tenaga_medis
LEFT JOIN transaksi_kunjungan tk ON tp.id_kunjungan = tk.id_kunjungan
LEFT JOIN master_poli mpoli ON tm.id_poli = mpoli.id_poli
WHERE tp.tanggal_pemeriksaan BETWEEN '2025-01-01' AND '2025-01-31'
GROUP BY tm.id_tenaga_medis, tm.nama, tm.jabatan, mpoli.nama_poli
ORDER BY jumlah_pemeriksaan DESC;

-- Laporan pendapatan dari resep obat per poli
SELECT 
    mpoli.nama_poli,
    COUNT(DISTINCT tro.id_resep) as jumlah_resep,
    SUM(tro.total_harga) as total_pendapatan
FROM transaksi_resep_obat tro
INNER JOIN transaksi_pemeriksaan tp ON tro.id_pemeriksaan = tp.id_pemeriksaan
INNER JOIN transaksi_kunjungan tk ON tp.id_kunjungan = tk.id_kunjungan
INNER JOIN master_poli mpoli ON tk.id_poli = mpoli.id_poli
WHERE DATE(tro.created_at) BETWEEN '2025-01-01' AND '2025-01-31'
GROUP BY mpoli.id_poli, mpoli.nama_poli
ORDER BY total_pendapatan DESC;

-- Laporan stok obat yang menipis (stok < 100)
SELECT 
    kode_obat,
    nama_obat,
    jenis_obat,
    stok,
    satuan,
    CASE 
        WHEN stok = 0 THEN 'HABIS'
        WHEN stok < 50 THEN 'KRITIS'
        WHEN stok < 100 THEN 'MENIPIS'
        ELSE 'AMAN'
    END as status_stok
FROM master_obat
WHERE stok < 100
ORDER BY stok ASC;

-- Laporan pasien dengan kunjungan terbanyak
SELECT 
    mp.no_rm,
    mp.nama_pasien,
    mp.jenis_kelamin,
    YEAR(CURDATE()) - YEAR(mp.tanggal_lahir) as umur,
    COUNT(*) as jumlah_kunjungan,
    MAX(tk.tanggal_kunjungan) as kunjungan_terakhir
FROM master_pasien mp
INNER JOIN transaksi_kunjungan tk ON mp.id_pasien = tk.id_pasien
GROUP BY mp.id_pasien, mp.no_rm, mp.nama_pasien, mp.jenis_kelamin, mp.tanggal_lahir
HAVING jumlah_kunjungan > 1
ORDER BY jumlah_kunjungan DESC;

-- ================================================================================
-- QUERY UNTUK DASHBOARD
-- ================================================================================

-- Total statistik hari ini
SELECT 
    (SELECT COUNT(*) FROM transaksi_pendaftaran WHERE tanggal_daftar = CURDATE()) as pendaftaran_hari_ini,
    (SELECT COUNT(*) FROM transaksi_kunjungan WHERE tanggal_kunjungan = CURDATE()) as kunjungan_hari_ini,
    (SELECT COUNT(*) FROM transaksi_pemeriksaan WHERE DATE(tanggal_pemeriksaan) = CURDATE()) as pemeriksaan_hari_ini,
    (SELECT COUNT(*) FROM transaksi_resep_obat WHERE DATE(created_at) = CURDATE()) as resep_hari_ini;

-- Total statistik keseluruhan
SELECT 
    (SELECT COUNT(*) FROM master_pasien) as total_pasien,
    (SELECT COUNT(*) FROM transaksi_kunjungan) as total_kunjungan,
    (SELECT COUNT(*) FROM transaksi_pemeriksaan) as total_pemeriksaan,
    (SELECT COUNT(*) FROM transaksi_resep_obat) as total_resep;

-- ================================================================================
