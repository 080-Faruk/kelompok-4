
<div align="center">

# 🎓 SISTEM INFORMASI MIKROKREDENSIAL

### Kelompok 4 — Pemrograman Berbasis Platform

<p>
  <img src="https://img.shields.io/badge/Project-Mikrokredensial-2563EB?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Flutter-Mobile-02569B?style=for-the-badge&logo=flutter" />
  <img src="https://img.shields.io/badge/Status-Development-orange?style=for-the-badge" />
</p>

**Membangun platform digital untuk mendukung pengelolaan informasi dan layanan program mikrokredensial.**

</div>

---

## 📌 1. Tentang Repository

Repository ini merupakan repository resmi **Kelompok 4** dalam kegiatan praktikum mata kuliah **Pemrograman Berbasis Platform**.

Proyek yang dikembangkan adalah **Sistem Informasi Mikrokredensial**, yaitu aplikasi yang dirancang untuk membantu penyampaian informasi program mikrokredensial serta mendukung proses pengelolaan dan pendaftaran peserta.

Pengembangan dilakukan secara kolaboratif dengan pembagian tanggung jawab pada bidang Backend, Frontend Web, Mobile Development, Database, Quality Assurance, dan Dokumentasi.

## 👥 2. Identitas dan Anggota Kelompok

| No. | Nama Lengkap | NIM | Akun GitHub | Peran Awal |
|:---:|---|:---:|---|---|
| 1 | Mohammad Faruq | 2024520080 | [@080-Faruk](https://github.com/080-Faruk) | BE Lead |
| 2 | M. Febri Dei Dana Saputra | 2024520089 | [@088-febri](https://github.com/088-febri) | Mobile |
| 3 | Ach Ramadani | 2024520081 | [@081_ramaa](https://github.com/081_ramaa) | DB / QA / Docs |
| 4 | Riko Adi Setiawan | 2024520024 | [@024-Riko](https://github.com/024-Riko) | FE Web |

**Informasi Kelompok**

- Nama Kelompok: Kelompok 4
- Nama Proyek: Sistem Informasi Mikrokredensial
- Jumlah Anggota: 4 Mahasiswa
- Mata Kuliah: Pemrograman Berbasis Platform

> Pembagian peran merupakan pembagian awal dan dapat berubah mengikuti rotasi fase serta ketentuan praktikum.

## 🎯 3. Deskripsi Proyek

Sistem Informasi Mikrokredensial merupakan proyek pengembangan perangkat lunak yang berfokus pada penyediaan informasi dan layanan program mikrokredensial.

Sistem ini dikembangkan untuk menghadirkan pengalaman penggunaan yang lebih terstruktur, mudah diakses, dan efisien bagi pengguna.

### Tujuan Pengembangan

- Menyediakan informasi program mikrokredensial.
- Mempermudah pengguna dalam melihat detail program.
- Mendukung proses pendaftaran peserta.
- Mengembangkan sistem yang dapat diakses melalui platform web dan mobile.
- Menerapkan konsep pengembangan perangkat lunak secara kolaboratif.

## ✨ 4. Fitur Aplikasi

Berikut fitur yang telah dikembangkan pada aplikasi mobile:

| Fitur | Keterangan | Status |
|---|---|---|
| Login | Halaman masuk dan validasi input | ✅ Selesai |
| Dashboard | Ringkasan informasi program | ✅ Selesai |
| Daftar Program | Menampilkan pilihan program | ✅ Selesai |
| Detail Program | Informasi detail program | ✅ Selesai |
| Pendaftaran | Pendaftaran program secara lokal | ✅ Selesai |
| Aktivitas | Menampilkan program terdaftar | ✅ Selesai |
| Profil | Informasi akun pengguna | ✅ Selesai |
| Backend API | Integrasi dengan server | 🚧 Pengembangan |
| Database | Penyimpanan data terpusat | 🚧 Pengembangan |

*Catatan: Status selesai pada fitur mobile mengacu pada implementasi antarmuka dan fungsi lokal. Pendaftaran belum terhubung dengan backend dan database.*

## 🏗️ 5. Struktur Repository

```text
Kelompok-4/
│
├── README.md
│
├── backend/
│   └── ...
│
├── frontend/
│   │
│   ├── web/
│   │   └── ...
│   │
│   └── mobile/
│       ├── android/
│       ├── ios/
│       ├── lib/
│       │   └── main.dart
│       ├── test/
│       ├── web/
│       ├── pubspec.yaml
│       └── README.md
│
└── docs/
    └── tugas-kelompok-1-kelompok.md
```

## 🧩 6. Pembagian Tugas

| Peran | Tanggung Jawab |
|---|---|
| BE Lead | Mengembangkan dan mengelola backend aplikasi serta API. |
| FE Web | Mengembangkan antarmuka dan fitur aplikasi berbasis web. |
| Mobile | Mengembangkan antarmuka dan fitur aplikasi berbasis mobile menggunakan Flutter. |
| DB / QA / Docs | Mengelola database, melakukan pengujian sistem, dan menyusun dokumentasi proyek. |

## 🛠️ 7. Teknologi yang Digunakan

### Mobile Development

<p>
  <img src="https://skillicons.dev/icons?i=flutter,dart" />
</p>

- Flutter — Framework pengembangan aplikasi mobile.
- Dart — Bahasa pemrograman aplikasi.
- Chrome — Media pengujian aplikasi Flutter Web.

### Development Tools

<p>
  <img src="https://skillicons.dev/icons?i=vscode,git,github" />
</p>

- Visual Studio Code — Code editor.
- Git — Version control.
- GitHub — Repository dan kolaborasi pengembangan.

Teknologi backend dan database akan disesuaikan dengan implementasi serta kebutuhan sistem.

## 🚀 8. Cara Menjalankan Aplikasi Mobile

### Persyaratan

Pastikan perangkat sudah memiliki:

- Flutter SDK
- Dart SDK
- Visual Studio Code
- Google Chrome

### Langkah Instalasi

**1. Clone repository**

```bash
git clone https://github.com/080-Faruk/kelompok-4.git
```

**2. Masuk ke direktori mobile**

```bash
cd kelompok-4/frontend/mobile
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Jalankan aplikasi**

```bash
flutter run -d chrome
```

### Pengujian Aplikasi

Untuk memeriksa kualitas kode:

```bash
flutter analyze
```

Untuk menjalankan pengujian otomatis:

```bash
flutter test
```

Hasil pengujian terakhir:

- `flutter analyze` — No issues found.
- `flutter test` — All tests passed.
- `flutter run -d chrome` — Berhasil dijalankan pada Chrome.

## 📚 9. Dokumentasi Proyek

Dokumentasi proyek disimpan pada direktori `docs/`.

Dokumentasi mencakup:

- Dokumen tugas praktikum.
- Laporan perkembangan proyek.
- Dokumentasi implementasi sistem.
- Bukti pengujian aplikasi.
- Dokumentasi hasil pengembangan setiap fase.

## 📈 10. Rencana Pengembangan

- [x] Membuat repository dan struktur proyek kelompok.
- [x] Menyiapkan proyek Flutter.
- [x] Mengembangkan halaman login.
- [x] Mengembangkan dashboard mobile.
- [x] Membuat halaman daftar dan detail program.
- [x] Membuat fitur pendaftaran lokal.
- [x] Membuat halaman aktivitas dan profil.
- [x] Melakukan pengujian dasar Flutter.
- [ ] Mengintegrasikan aplikasi dengan Backend API.
- [ ] Menghubungkan sistem dengan database.
- [ ] Mengimplementasikan autentikasi pengguna.
- [ ] Melakukan pengujian integrasi sistem.
- [ ] Menyelesaikan dokumentasi akhir proyek.

## 🔗 11. Repository dan Kontribusi

<p align="center">
  <a href="https://github.com/080-Faruk/kelompok-4">
    <img src="https://img.shields.io/badge/Repository-GitHub-181717?style=for-the-badge&logo=github" />
  </a>
  <a href="https://github.com/080-Faruk/kelompok-4/graphs/contributors">
    <img src="https://img.shields.io/badge/Contributors-Lihat%20Kontributor-blue?style=for-the-badge&logo=github" />
  </a>
</p>

Kontribusi setiap anggota dapat dilihat melalui riwayat commit dan halaman Contributors pada repository GitHub.

---

<div align="center">

### 🎓 SISTEM INFORMASI MIKROKREDENSIAL

**Kelompok 4 — Pemrograman Berbasis Platform**

*Learn • Build • Collaborate • Innovate*

Dikembangkan dengan ❤️ oleh Kelompok 4.

</div>
