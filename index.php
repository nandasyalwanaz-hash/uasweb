<?php
session_start();

// Proteksi halaman - harus login dulu
if (!isset($_SESSION['user_id'])) {
    header("Location: pages/login.php");
    exit();
}
?>
<!DOCTYPE HTML>
<html>
<head>
    <title>Puskesmas Limpasu - Sistem Informasi</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=no" />
    <link rel="stylesheet" href="assets/css/main.css" />
    <link rel="stylesheet" href="assets/css/earthtone.css" />
</head>
<body class="is-preload">

    <!-- Wrapper -->
    <div id="wrapper">

        <!-- Main -->
        <div id="main">
            <div class="inner">

                <!-- Header -->
                <header id="header">
                    <a href="index.php" class="logo"><strong>Puskesmas</strong> Limpasu</a>
                    <ul class="icons">
                        <?php if(isset($_SESSION['user_id'])): ?>
                            <li><a href="pages/profile.php" class="button small">Profile</a></li>
                            <li><a href="pages/logout.php" class="button small">Logout</a></li>
                        <?php else: ?>
                            <li><a href="pages/login.php" class="button small">Login</a></li>
                        <?php endif; ?>
                    </ul>
                </header>

                <!-- Banner -->
                <section id="banner">
                    <div class="content">
                        <header>
                            <h1>Puskesmas Limpasu<br />Sistem Informasi Manajemen</h1>
                            <p>Poli Klaster 2 Ibu / Poli KIA</p>
                        </header>
                        <p>Sistem Informasi Manajemen Puskesmas Limpasu merupakan aplikasi berbasis web untuk mengelola data operasional pelayanan kesehatan. Sistem ini mencakup manajemen data master (pasien, tenaga medis, poli, tindakan, obat, dll) dan transaksi pelayanan (pendaftaran, kunjungan, pemeriksaan, diagnosa, resep obat) serta laporan analisis.</p>
                        <ul class="actions">
                            <li><a href="#features" class="button big scrolly">Fitur Utama</a></li>
                        </ul>
                    </div>
                    <span class="image object">
                        <img src="images/pic10.jpg" alt="" />
                    </span>
                </section>

                <!-- Section -->
                <section id="features">
                    <header class="major">
                        <h2>Fitur Sistem</h2>
                    </header>
                    <div class="features">
                        <article>
                            <span class="icon solid fa-database"></span>
                            <div class="content">
                                <h3>Master Data</h3>
                                <p>Kelola 8 master data: Pasien, Poli, Tenaga Medis, Tindakan, ICDX, Obat, Asuransi, dan User</p>
                            </div>
                        </article>
                        <article>
                            <span class="icon solid fa-clipboard-list"></span>
                            <div class="content">
                                <h3>Transaksi Pelayanan</h3>
                                <p>Catat transaksi: Pendaftaran, Kunjungan, Pemeriksaan, Diagnosa, dan Resep Obat</p>
                            </div>
                        </article>
                        <article>
                            <span class="icon solid fa-chart-bar"></span>
                            <div class="content">
                                <h3>Laporan & Analisis</h3>
                                <p>Generate laporan dengan JOIN multi-tabel untuk analisis data pelayanan</p>
                            </div>
                        </article>
                        <article>
                            <span class="icon solid fa-user-circle"></span>
                            <div class="content">
                                <h3>Profile User</h3>
                                <p>Manajemen profile pengguna dan akses sistem</p>
                            </div>
                        </article>
                    </div>
                </section>

                <!-- Section -->
                <section>
                    <header class="major">
                        <h2>Dokumentasi Kegiatan</h2>
                    </header>
                    <div class="posts">
                        <article>
                            <a href="#" class="image"><img src="images/pic03.jpg" alt="" /></a>
                            <h3>Penyuluhan Bidan ke Desa</h3>
                            <p>Program edukasi kesehatan ibu dan anak ke masyarakat desa</p>
                        </article>
                        <article>
                            <a href="#" class="image"><img src="images/pic04.jpg" alt="" /></a>
                            <h3>Kegiatan Posyandu</h3>
                            <p>Pelayanan kesehatan dasar di posyandu</p>
                        </article>
                        <article>
                            <a href="#" class="image"><img src="images/pic05.jpg" alt="" /></a>
                            <h3>Pemeriksaan Harian</h3>
                            <p>Pelayanan pemeriksaan kesehatan rutin di puskesmas</p>
                        </article>
                        <article>
                            <a href="#" class="image"><img src="images/pic06.jpg" alt="" /></a>
                            <h3>Konsultasi Gizi</h3>
                            <p>Konsultasi gizi untuk ibu hamil dan menyusui</p>
                        </article>
                    </div>
                </section>

            </div>
        </div>

        <!-- Sidebar -->
        <div id="sidebar">
            <div class="inner">
                <nav id="menu">
                    <header class="major">
                        <h2>Menu</h2>
                    </header>
                    <ul>
                        <li><a href="index.php">Homepage</a></li>
                        
                        <li>
                            <span class="opener">Master Data</span>
                            <ul>
                                <li><a href="pages/master_user.php">Data User</a></li>
                                <li><a href="pages/master_pasien.php">Data Pasien</a></li>
                                <li><a href="pages/master_poli.php">Data Poli</a></li>
                                <li><a href="pages/master_tenaga_medis.php">Data Tenaga Medis</a></li>
                                <li><a href="pages/master_tindakan.php">Data Tindakan</a></li>
                                <li><a href="pages/master_icdx.php">Data ICDX</a></li>
                                <li><a href="pages/master_obat.php">Data Obat</a></li>
                                <li><a href="pages/master_asuransi.php">Data Asuransi</a></li>
                            </ul>
                        </li>

                        <li>
                            <span class="opener">Transaksi Data</span>
                            <ul>
                                <li><a href="pages/transaksi_pendaftaran.php">Transaksi Pendaftaran</a></li>
                                <li><a href="pages/transaksi_kunjungan.php">Transaksi Kunjungan</a></li>
                                <li><a href="pages/transaksi_pemeriksaan.php">Transaksi Pemeriksaan</a></li>
                                <li><a href="pages/transaksi_diagnosa.php">Transaksi Diagnosa</a></li>
                                <li><a href="pages/transaksi_resep_obat.php">Transaksi Resep Obat</a></li>
                            </ul>
                        </li>

                        <li>
                            <span class="opener">Laporan</span>
                            <ul>
                                <li><a href="pages/laporan_kunjungan.php">Laporan Kunjungan Pasien</a></li>
                                <li><a href="pages/laporan_resep.php">Laporan Resep & Obat</a></li>
                            </ul>
                        </li>

                        <?php if(isset($_SESSION['user_id'])): ?>
                        <li><a href="pages/profile.php">Profile Saya</a></li>
                        <?php endif; ?>
                    </ul>
                </nav>

                <!-- Footer -->
                <footer id="footer">
                    <p class="copyright">&copy; 2025 Puskesmas Limpasu. Edited by Nanda Syalwa Nazella.</p>
                </footer>

            </div>
        </div>

    </div>

    <!-- Scripts -->
    <script src="assets/js/jquery.min.js"></script>
    <script src="assets/js/browser.min.js"></script>
    <script src="assets/js/breakpoints.min.js"></script>
    <script src="assets/js/util.js"></script>
    <script src="assets/js/main.js"></script>

</body>
</html>
