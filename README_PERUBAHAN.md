# PUSKESMAS LIMPASU - SISTEM INFORMASI MANAJEMEN
## Versi Earthtone dengan Proteksi Login

---

## 🎨 PERUBAHAN YANG DILAKUKAN

### 1. **TEMA EARTHTONE (Warna Alami)**
Aplikasi sekarang menggunakan pallet warna earthtone yang hangat dan profesional:

**Pallet Warna:**
- 🟤 Coklat Tua (#5D4E37) - Warna primer untuk header dan sidebar
- 🟫 Coklat Muda (#8B7355) - Warna sekunder untuk teks
- 🟡 Krem/Beige (#F5E6D3) - Background dan aksen
- 🌿 Hijau Sage (#9CAF88) - Aksen untuk button dan banner
- 🧡 Oranye Terra (#C87941) - Highlight dan call-to-action
- ⚪ Abu Warm (#A8998B) - Borders dan subtle elements

**Elemen yang Diubah:**
- ✅ Background utama: Krem hangat
- ✅ Sidebar: Coklat tua dengan menu beige
- ✅ Header: Coklat tua dengan border terra
- ✅ Banner: Gradient hijau sage ke olive
- ✅ Cards/Features: Putih dengan border terra
- ✅ Buttons: Oranye terra dengan hover coklat
- ✅ Tables: Header coklat dengan baris bergantian krem
- ✅ Forms: Background krem dengan border abu warm

### 2. **PROTEKSI LOGIN PENUH**

**Fitur Keamanan:**
- 🔒 User HARUS login dulu sebelum bisa akses halaman utama
- 🔒 Semua halaman master data dilindungi
- 🔒 Semua halaman transaksi dilindungi
- 🔒 Semua halaman laporan dilindungi
- ⏱️ Session timeout otomatis (30 menit tidak aktif)
- 🚪 Redirect otomatis ke login jika belum/sudah tidak login

**Halaman Login Baru:**
- Desain modern dengan gradient background
- Card putih bersih di tengah layar
- Icon user circle yang besar
- Form dengan styling earthtone
- Pesan error yang jelas
- Info akun default yang mudah dilihat

---

## 📁 FILE BARU YANG DITAMBAHKAN

1. **assets/css/earthtone.css**
   - File CSS utama untuk tema earthtone
   - Berisi semua style override dengan variabel CSS
   - Responsive untuk mobile dan tablet

2. **pages/auth_check.php**
   - File helper untuk proteksi autentikasi
   - Include di semua halaman yang memerlukan login
   - Menangani session timeout

---

## 🚀 CARA INSTALASI

### Langkah 1: Upload File
1. Extract file `uasweb-earthtone.zip`
2. Upload semua file ke server web Anda
3. Pastikan struktur folder tetap sama

### Langkah 2: Setup Database
1. Import file `database.sql` ke MySQL/MariaDB
2. Edit file `config/database.php`:
   ```php
   define('DB_HOST', 'localhost');
   define('DB_USER', 'your_username');
   define('DB_PASS', 'your_password');
   define('DB_NAME', 'puskesmas_db');
   ```

### Langkah 3: Set Permissions
```bash
chmod 755 pages/
chmod 644 pages/*.php
chmod 644 config/database.php
```

### Langkah 4: Akses Aplikasi
1. Buka browser dan akses: `http://your-domain.com/uasweb/`
2. Anda akan otomatis diarahkan ke halaman login
3. Login dengan akun default:
   - **Username:** nandasw
   - **Password:** password123

---

## 🔐 FITUR KEAMANAN

### Proteksi Halaman
Setiap halaman yang memerlukan autentikasi sekarang sudah dilindungi dengan:

```php
<?php
session_start();
require_once("auth_check.php");
// ... kode lainnya
```

### Alur Autentikasi
1. User mengakses halaman apapun → Cek session
2. Jika belum login → Redirect ke login.php
3. Setelah login sukses → Redirect ke index.php
4. Jika timeout (30 menit) → Logout otomatis

### Session Management
- Session ID teracak
- Session timeout 30 menit
- Last activity tracking
- Secure session handling

---

## 🎨 PREVIEW WARNA

### Background & Layout
- Body background: `#FAF6F0` (Cream)
- Main content: `#F5E6D3` (Beige)
- Sidebar: `#5D4E37` (Dark Brown)

### Components
- Primary button: `#C87941` (Terra)
- Success button: `#9CAF88` (Sage)
- Header: `#5D4E37` (Dark Brown)
- Links hover: `#8B7355` (Medium Brown)

### Tables
- Header: `#5D4E37` dengan text `#F5E6D3`
- Rows: Alternating white dan beige
- Hover: `#FAF6F0`

---

## 📋 CHECKLIST FITUR

### ✅ Sudah Diimplementasikan
- [x] Tema earthtone lengkap
- [x] Proteksi login di index.php
- [x] Proteksi login di semua halaman pages/
- [x] Halaman login baru dengan desain earthtone
- [x] Session timeout handling
- [x] File auth_check.php
- [x] CSS earthtone.css
- [x] Responsive design

### 📝 Yang Bisa Ditambahkan (Opsional)
- [ ] Remember me checkbox di login
- [ ] Forgot password feature
- [ ] Password strength indicator
- [ ] CAPTCHA untuk keamanan tambahan
- [ ] Activity log user
- [ ] Multi-role authorization (admin, user, guest)

---

## 🐛 TROUBLESHOOTING

### Masalah: Redirect loop di login
**Solusi:** 
- Pastikan session_start() dipanggil sebelum redirect
- Cek apakah cookies browser diaktifkan

### Masalah: CSS tidak muncul
**Solusi:**
- Clear browser cache (Ctrl + Shift + R)
- Pastikan file earthtone.css ada di assets/css/
- Cek console browser untuk error

### Masalah: Session timeout terlalu cepat
**Solusi:**
- Edit file `pages/auth_check.php`
- Ubah nilai `$timeout_duration = 1800;` (dalam detik)
- Untuk 1 jam: gunakan 3600

---

## 💻 TEKNOLOGI YANG DIGUNAKAN

- **Backend:** PHP 7.4+
- **Database:** MySQL/MariaDB
- **Frontend:** HTML5, CSS3, JavaScript
- **Framework CSS:** Custom + Earthtone Theme
- **Icons:** Font Awesome 5
- **Fonts:** Open Sans, Roboto Slab

---

## 👤 CREDIT

**Edited by:** Nanda Syalwa Nazella  
**Tanggal:** Januari 2025  
**Versi:** 2.0 (Earthtone + Login Protection)

---

## 📞 SUPPORT

Jika ada pertanyaan atau masalah:
1. Cek dokumentasi ini terlebih dahulu
2. Lihat komentar di dalam kode
3. Test di browser yang berbeda
4. Pastikan PHP dan MySQL requirements terpenuhi

---

## 🎉 SELAMAT MENGGUNAKAN!

Aplikasi Sistem Informasi Puskesmas Limpasu sekarang lebih aman dan lebih indah dengan tema earthtone yang profesional!

**Note:** Jangan lupa untuk mengganti password default setelah instalasi!
