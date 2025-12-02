🏍️ MotorX Showroom — Aplikasi Marketplace Motor Premium
“Temukan, Pilih, dan Beli Motor Impianmu dalam Satu Aplikasi”

📌 Ringkasan Proyek
MotorX Showroom adalah aplikasi Flutter yang memungkinkan dealer atau pengguna menampilkan, mencari, dan membeli motor premium secara digital. Aplikasi ini mendukung Android, iOS, dan Web, dengan fitur lengkap: iklan dinamis, filter cerdas, manajemen stok, rating, dan tema gelap/terang otomatis. Semua fitur dibangun tanpa backend — cocok untuk demo, portofolio, atau startup kecil.

✨ Fitur Utama
+----------------------+----------------------------------------------------------+
| Fitur                | Penjelasan                                               |
+----------------------+----------------------------------------------------------+
| 🚀 Carousel Iklan    | Tampilkan 2 halaman iklan di atas halaman utama.         |
|                      | Berganti otomatis tiap 5 detik, animasi halus.           |
+----------------------+----------------------------------------------------------+
| 🔍 Pencarian & Filter| Cari motor berdasarkan nama.                             |
|                      | Filter berdasarkan: merek, harga, HP, CC, rating, atau   |
|                      | status stok (tersedia/sold). Semua dalam satu dropdown.  |
+----------------------+----------------------------------------------------------+
| 🏷️ Tandai Sold       | Klik ikon titik tiga → pilih “Mark as Sold”.             |
|                      | Label “SOLD” muncul di card, harga jadi abu-abu.         |
+----------------------+----------------------------------------------------------+
| 🗑️ Hapus & Edit      | Admin bisa edit atau hapus motor langsung dari daftar.   |
|                      | Tidak perlu login — semua perubahan langsung tersimpan.  |
+----------------------+----------------------------------------------------------+
| 📸 Gambar Dinamis    | Dukung gambar dari: assets, file lokal, dan URL/web.     |
|                      | Tidak error di Android, iOS, maupun Web.                 |
+----------------------+----------------------------------------------------------+
| 🌙 Mode Gelap/Terang | Teks dan latar otomatis berubah sesuai tema sistem.      |
|                      | Hitam di latar putih, putih di latar gelap.              |
+----------------------+----------------------------------------------------------+
| 📱 Multi-Platform    | Jalan di Android, iOS, dan Web — satu kode, tiga platform.|
+----------------------+----------------------------------------------------------+
| 💬 Rating Pengguna   | Pengguna bisa beri rating 1–5 bintang.                   |
|                      | Rata-rata dan jumlah ulasan ditampilkan di detail motor. |
+----------------------+----------------------------------------------------------+
| 🎨 UI Modern         | Card dengan shadow, animasi fade-in, grid responsif,     |
|                      | dan desain bersih sesuai Material Design 3.              |
+----------------------+----------------------------------------------------------+

🛠️ Teknologi yang Digunakan
+-------------------+---------------------------------------------+
| Komponen          | Teknologi                                   |
+-------------------+---------------------------------------------+
| Framework         | Flutter 3.22+                               |
| State Management  | Provider (ChangeNotifier)                   |
| Gambar            | Image.asset, Image.network, Image.file      |
| UI Components     | CarouselSlider, GridView, DropdownButton    |
| Animasi           | flutter_staggered_animations                |
| Picker Gambar     | image_picker                                |
| Platform          | Android, iOS, Web (Chrome)                  |
| Struktur Folder   | Modular: models/, controllers/, pages/, etc |
+-------------------+---------------------------------------------+

📁 Struktur Proyek (Tersusun Rapi)

motorx_showroom/
├── lib/
│   ├── controllers/
│   │   ├── motor_controller.dart
│   │   ├── news_controller.dart
│   │   └── theme_controller.dart
│   ├── models/
│   │   ├── motor_model.dart
│   │   └── news_model.dart
│   ├── pages/
│   │   ├── main_view.dart
│   │   ├── motor_view.dart
│   │   ├── motor_detail_view.dart
│   │   ├── motor_form_view.dart
│   │   ├── news_view.dart
│   │   ├── news_detail_view.dart
│   │   ├── profile_view.dart
│   │   └── splash_view.dart
│   └── widgets/
│       ├── confirm_dialog.dart
│       └── rating_dialog.dart
├── assets/
│   └── images/
│       ├── logo.png
│       ├── profile.png
│       ├── motornews.jpg
│       └── motornews2.jpg
├── pubspec.yaml
└── README.md


🚀 Cara Menjalankan Proyek

1. Clone proyek:
git clone https://github.com/yourusername/motorx-showroom.git
cd motorx-showroom

2. Instal dependensi:
flutter pub get

3. Jalankan di Android/iOS:
flutter run -d chrome

4. Jalankan di Web:
flutter run -d chrome

5. Pastikan gambar ada di assets/images/ dan terdaftar di pubspec.yaml:
flutter:
  assets:
    - assets/images/

6. Jika ada error, jalankan:
flutter clean && flutter pub get


⚙️ Fitur Admin (Untuk Pengelola Toko)
+---------------------+--------------------------------------------------+
| Aksi                | Cara Melakukannya                                |
+---------------------+--------------------------------------------------+
| Tambah Motor Baru   | Klik tombol "+" di kanan atas → isi form.        |
| Edit Motor          | Klik card → ikon "⋮" → pilih "Edit".             |
| Hapus Motor         | Klik card → ikon "⋮" → pilih "Delete" → konfirm. |
| Tandai Sold         | Klik card → ikon "⋮" → pilih "Mark as Sold".     |
| Lihat Detail Motor  | Klik card → buka halaman detail lengkap.         |
+---------------------+--------------------------------------------------+ 

🌟 Manfaat Proyek Ini
+------------------+--------------------------------------------------+
| Pengguna         | Manfaat                                          |
+------------------+--------------------------------------------------+
| Pembeli          | Cari motor cepat, lihat spesifikasi, cek stok.   |
| Dealer / Toko    | Tampilkan produk profesional tanpa website mahal.|
| Developer        | Contoh nyata Flutter: state, UI, multi-platform. |
| Mahasiswa        | Proyek akhir sempurna: CRUD, filter, tema, dll.  |
+------------------+--------------------------------------------------+


💡 Tips Penting
1. Gunakan flutter clean dan flutter pub get setiap ubah pubspec.yaml.
2. Untuk gambar upload di web, simpan sebagai base64 — jangan gunakan file.path.
3. Selalu gunakan Theme.of(context).brightness untuk warna teks.
4. Jangan pakai Image.asset untuk gambar dari galeri — pakai Image.file atau Image.network.
5. Gunakan satu dropdown filter — lebih bersih dari banyak tombol.

📌 Manfaat Nyata
 
 Aplikasi ini bisa digunakan untuk:
1. Dealer motor kecil yang ingin punya aplikasi tanpa website.
2. Startup otomotif yang butuh MVP (Minimum Viable Product).
3. Sekolah atau kampus sebagai proyek akhir.
4. Pembelajar Flutter yang ingin belajar dari contoh nyata.

💬 Kontribusi & Pengembangan
 
 Ingin tambah fitur? Silakan kirim pull request!
1. Login & akun pengguna
2. Simpan data ke Firebase atau SQLite
3. Share ke WhatsApp/Instagram
4. Pembayaran digital (QRIS, DANA, OVO)
5. Notifikasi motor baru
6. Proyek ini dibuat untuk belajar dan berkembang — kontribusi Anda sangat dihargai!

📜 Lisensi
MIT License

Copyright (c) 2025 Dinero Sulung S

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.


📎 Kontak & Dukungan
 Jika Anda butuh bantuan:

Ingin versi dengan Firebase?
Ingin deploy ke web gratis?
Ingin APK atau IPA?
Hubungi:
📧 Email: xxxx@gmail.com
📱 WhatsApp: +62 8xx xxxx xxxx
🐙 GitHub: github.com/yourusername

🏁 Selesai!
✅ Semua fitur sudah jelas
✅ Tabel pakai garis teks — bisa di-copy-paste
✅ Tidak ada gambar — 100% teks
✅ Siap digunakan untuk portofolio, tugas akhir, atau startup

🎉 Selamat! Anda kini memiliki aplikasi marketplace motor profesional — tanpa backend, tanpa server, tanpa ribet.
Bawa motor impian ke jari Anda — satu sentuhan, satu klik. 





