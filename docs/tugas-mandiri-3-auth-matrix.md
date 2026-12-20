\# Tugas Mandiri 3 — Analisis Authentication dan Authorization



\*\*Nama:\*\* Mohammad Faruq  

\*\*NIM:\*\* 202520080  

\*\*Proyek:\*\* Sistem Informasi Mikrokredensial



\## 1. Daftar Role Pengguna



Dalam sistem informasi mikrokredensial ini terdapat tiga role pengguna:



1\. \*\*ADMIN\*\*: Mengelola data pengguna, jadwal, peserta, dan melihat laporan rekap.

2\. \*\*DOSEN\*\*: Mengelola kegiatan dan melihat data peserta yang berkaitan dengan kegiatan.

3\. \*\*MAHASISWA\*\*: Melihat jadwal kegiatan, melihat informasi peserta, dan melihat profil sendiri.



Catatan: Role DOSEN beserta beberapa hak akses di bawah merupakan rancangan pengembangan. Implementasi yang sudah diperiksa saat ini baru menerapkan pembatasan role ADMIN pada endpoint rekap.



\## 2. Matriks Hak Akses



| No. | Fitur | ADMIN | DOSEN | MAHASISWA | Endpoint |

|---|---|---|---|---|---|

| 1 | Registrasi akun | Tidak | Tidak | Ya | POST /api/v1/auth/register |

| 2 | Login | Ya | Ya | Ya | POST /api/v1/auth/login |

| 3 | Melihat profil sendiri | Ya | Ya | Ya | GET /api/v1/auth/me |

| 4 | Melihat semua jadwal | Ya | Ya | Ya | GET /api/v1/jadwal |

| 5 | Melihat detail jadwal | Ya | Ya | Ya | GET /api/v1/jadwal/:id |

| 6 | Melihat data peserta | Ya | Ya | Tidak | GET /api/v1/peserta |

| 7 | Mengelola jadwal | Ya | Ya | Tidak | POST/PUT/DELETE /api/v1/jadwal |

| 8 | Melihat rekap admin | Ya | Tidak | Tidak | GET /api/v1/admin/rekap |



Keterangan:

\- Ya: pengguna memiliki hak akses.

\- Tidak: pengguna tidak memiliki hak akses.

\- Endpoint yang belum tersedia atau belum dilindungi sesuai role merupakan rancangan pengembangan, bukan fitur yang sudah sepenuhnya diterapkan.



\## 3. Perbedaan HTTP 401 dan 403



\*\*HTTP 401 Unauthorized\*\*



Kode ini muncul ketika pengguna belum login atau tidak mengirimkan token JWT yang valid. Contohnya, pengguna membuka endpoint `/api/v1/auth/me` tanpa menyertakan token pada header Authorization.



\*\*HTTP 403 Forbidden\*\*



Kode ini muncul ketika pengguna sudah login dan memiliki token yang valid, tetapi role pengguna tidak mempunyai izin untuk mengakses fitur tersebut. Contohnya, mahasiswa mencoba mengakses `/api/v1/admin/rekap`.



Jadi, 401 berkaitan dengan autentikasi, sedangkan 403 berkaitan dengan hak akses pengguna.



\## 4. Risiko Jika Hanya Menggunakan requireAuth



Jika sebuah endpoint hanya menggunakan `requireAuth` tanpa `requireRole`, semua pengguna yang sudah login berpotensi mengakses endpoint tersebut tanpa memperhatikan role-nya. Misalnya, mahasiswa bisa saja mengakses fitur khusus admin apabila endpoint tersebut tidak diberi pemeriksaan role. Hal ini dapat menyebabkan kebocoran data atau penyalahgunaan fitur oleh pengguna yang tidak berhak.



\## 5. Kesimpulan



Authentication digunakan untuk memastikan identitas pengguna melalui proses login dan token JWT. Authorization digunakan untuk menentukan fitur yang boleh diakses berdasarkan role pengguna. Keduanya perlu diterapkan bersama agar sistem informasi mikrokredensial lebih aman.

