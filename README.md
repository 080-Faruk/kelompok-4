# 🎓 Sistem Informasi Mikrokredensial

<p align="center">
  <img src="https://img.shields.io/badge/Project-Mikrokredensial-2563EB?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Flutter-3.47.6-02569B?style=for-the-badge&logo=flutter" />
  <img src="https://img.shields.io/badge/Dart-3.13.5-0175C2?style=for-the-badge&logo=dart" />
  <img src="https://img.shields.io/badge/Status-Development-orange?style=for-the-badge" />
</p>

<p align="center">
  <b>Platform Informasi dan Pengelolaan Program Mikrokredensial</b>
  <br />
  Aplikasi berbasis teknologi untuk mendukung akses informasi program pembelajaran dan pendaftaran peserta.
</p>

---

## 📌 Tentang Proyek

**Sistem Informasi Mikrokredensial** merupakan proyek pengembangan aplikasi yang bertujuan menyediakan platform informasi program mikrokredensial secara lebih praktis dan terstruktur.

Proyek ini dikembangkan oleh **Kelompok 4** sebagai bagian dari kegiatan pembelajaran dan implementasi pengembangan perangkat lunak.

Fokus pengembangan saat ini adalah aplikasi mobile menggunakan Flutter dengan antarmuka yang sederhana, modern, dan mudah digunakan.

## ✨ Fitur Aplikasi

| Fitur | Deskripsi | Status |
|---|---|---|
| 🔐 Login | Halaman masuk dan validasi input | ✅ Tersedia |
| 🏠 Beranda | Ringkasan informasi program | ✅ Tersedia |
| 📚 Program | Daftar program mikrokredensial | ✅ Tersedia |
| 📄 Detail Program | Informasi lengkap program | ✅ Tersedia |
| 📝 Pendaftaran | Pendaftaran program secara lokal | ✅ Tersedia |
| 📋 Aktivitas | Daftar program yang diikuti | ✅ Tersedia |
| 👤 Profil | Informasi akun pengguna | ✅ Tersedia |
| 🔗 Backend API | Integrasi dengan server dan database | 🚧 Pengembangan |

> Catatan: Pendaftaran pada versi saat ini masih menggunakan penyimpanan sementara di aplikasi, belum terhubung dengan database backend.

## 🛠️ Teknologi yang Digunakan

<p align="left">
  <img src="https://skillicons.dev/icons?i=flutter,dart,git,github,vscode" />
</p>

- **Flutter** — Framework pengembangan aplikasi.
- **Dart** — Bahasa pemrograman.
- **Visual Studio Code** — Code editor.
- **Git** — Version control.
- **GitHub** — Kolaborasi dan penyimpanan source code.

## 📂 Struktur Repository

```text
kelompok-4/
│
├── backend/
│
├── frontend/
│   ├── mobile/
│   │   ├── android/
│   │   ├── ios/
│   │   ├── lib/
│   │   │   └── main.dart
│   │   ├── test/
│   │   ├── web/
│   │   └── pubspec.yaml
│   │
│   └── web/
│
├── docs/
│
└── README.md
```

## 🚀 Cara Menjalankan Aplikasi

### 1. Clone Repository

```bash
git clone https://github.com/080-Faruk/kelompok-4.git
```

### 2. Masuk ke Folder Mobile

```bash
cd kelompok-4/frontend/mobile
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Jalankan Aplikasi

```bash
flutter run -d chrome
```

Aplikasi juga dapat dijalankan menggunakan perangkat Android yang sudah dikonfigurasi untuk Flutter.

## 🧪 Pengujian

Proyek telah melalui pengujian dasar menggunakan Flutter.

**Analisis kode:**

```bash
flutter analyze
```

Hasil: `No issues found!`

**Pengujian otomatis:**

```bash
flutter test
```

Hasil: `All tests passed!`

**Menjalankan aplikasi:**

```bash
flutter run -d chrome
```

Hasil: Aplikasi berhasil dijalankan pada browser Chrome.

## 👥 Tim Pengembang

**Kelompok 4**

Proyek ini dikembangkan secara kolaboratif oleh anggota kelompok dalam kegiatan pembelajaran pengembangan aplikasi.

Tambahkan nama, NIM, dan pembagian tugas masing-masing anggota di bagian ini.

| No. | Nama Anggota | NIM | Peran |
|---|---|---|---|
| 1 | Nama Anggota 1 | NIM | Project Leader |
| 2 | Nama Anggota 2 | NIM | Mobile Developer |
| 3 | Nama Anggota 3 | NIM | Backend Developer |
| 4 | Nama Anggota 4 | NIM | UI/UX Designer |

## 📈 Pengembangan Selanjutnya

- [x] Membuat struktur proyek Flutter.
- [x] Mengembangkan halaman login.
- [x] Membuat dashboard aplikasi.
- [x] Membuat halaman daftar dan detail program.
- [x] Membuat halaman aktivitas dan profil.
- [x] Melakukan pengujian dasar aplikasi.
- [ ] Mengintegrasikan aplikasi dengan Backend API.
- [ ] Menghubungkan aplikasi dengan database.
- [ ] Mengembangkan autentikasi pengguna.
- [ ] Melakukan pengujian integrasi.

## 🔗 Repository

<p align="center">
  <a href="https://github.com/080-Faruk/kelompok-4">
    <img src="https://img.shields.io/badge/GitHub-View_Repository-181717?style=for-the-badge&logo=github" />
  </a>
</p>

---

<p align="center">
  <b>🎓 SISTEM INFORMASI MIKROKREDENSIAL</b>
  <br />
  Developed with ❤️ by Kelompok 4
  <br />
  <i>Learning • Collaboration • Innovation</i>
</p>
