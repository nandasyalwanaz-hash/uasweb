<?php
// Script generator untuk membuat semua file CRUD
// File ini akan generate semua file PHP yang dibutuhkan

$master_files = [
    'master_user' => ['id_user', 'nama_lengkap', 'username', 'email', 'telepon', 'alamat', 'bio'],
    'master_tenaga_medis' => ['id_tenaga_medis', 'nip', 'nama', 'jabatan', 'spesialisasi', 'telepon', 'id_poli'],
    'master_tindakan' => ['id_tindakan', 'kode_tindakan', 'nama_tindakan', 'kategori', 'biaya', 'keterangan'],
    'master_icdx' => ['id_icdx', 'kode_icd', 'nama_diagnosa', 'kategori', 'keterangan'],
    'master_asuransi' => ['id_asuransi', 'kode_asuransi', 'nama_asuransi', 'jenis_asuransi', 'persentase_cover', 'kontak', 'status']
];

$transaksi_files = [
    'transaksi_pendaftaran' => ['id_pendaftaran', 'no_pendaftaran', 'id_pasien', 'id_poli', 'tanggal_daftar', 'jam_daftar', 'keluhan', 'status_daftar'],
    'transaksi_kunjungan' => ['id_kunjungan', 'no_kunjungan', 'id_pendaftaran', 'id_pasien', 'id_poli', 'id_asuransi', 'tanggal_kunjungan', 'jam_kunjungan', 'status_kunjungan'],
    'transaksi_pemeriksaan' => ['id_pemeriksaan', 'id_kunjungan', 'id_tenaga_medis', 'tekanan_darah', 'suhu_tubuh', 'berat_badan', 'tinggi_badan', 'keluhan_utama', 'anamnesa'],
    'transaksi_diagnosa' => ['id_diagnosa', 'id_pemeriksaan', 'id_icdx', 'jenis_diagnosa', 'keterangan'],
    'transaksi_resep_obat' => ['id_resep', 'no_resep', 'id_pemeriksaan', 'id_obat', 'jumlah', 'dosis', 'aturan_pakai', 'total_harga']
];

echo "Script generator siap. Jalankan dengan PHP CLI untuk generate files.\n";
echo "Total Master: " . count($master_files) . "\n";
echo "Total Transaksi: " . count($transaksi_files) . "\n";
?>
