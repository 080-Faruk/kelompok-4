\# Tugas Mandiri 4 — Analisis Struktur dan Masa Berlaku JWT



\*\*Nama:\*\* Mohammad Faruq  

\*\*NIM:\*\* 202520080  

\*\*Proyek:\*\* Sistem Informasi Mikrokredensial



\## 1. Proses Login



Pengujian dilakukan menggunakan akun mahasiswa dengan NIM `2026002` dan password `mhs123`.



Hasil login menunjukkan bahwa autentikasi berhasil dengan status HTTP 200 OK. Server memberikan token JWT yang digunakan untuk mengakses endpoint yang membutuhkan autentikasi.



\## 2. Analisis Payload JWT



Dari hasil pemeriksaan payload JWT, diperoleh data berikut:



| Claim | Nilai | Keterangan |

|---|---|---|

| sub | 2 | ID pengguna |

| nim | 2026002 | NIM mahasiswa |

| nama | Mahasiswa | Nama pengguna |

| role | MAHASISWA | Peran pengguna |

| iat | 1797753801 | Waktu token dibuat |

| exp | 1797757401 | Waktu token kedaluwarsa |



\*\*Identitas pengguna:\*\* Identitas pengguna terdapat pada claim `sub`, `nim`, dan `nama`.



\*\*Informasi role:\*\* Claim `role` menunjukkan bahwa pengguna memiliki peran MAHASISWA.



\*\*Perbedaan iat dan exp:\*\* Claim `iat` menunjukkan waktu ketika token dibuat, sedangkan `exp` menunjukkan waktu ketika token tidak berlaku lagi. Berdasarkan kedua nilai tersebut, masa berlaku token adalah 3.600 detik atau 1 jam.



\## 3. Pengujian Token Asli



Token asli digunakan untuk mengakses endpoint:



`GET /api/v1/auth/me`



Hasil pengujian:



\- Status HTTP: \*\*200 OK\*\*

\- Pesan: Profil pengguna berhasil ditampilkan.

\- Data pengguna: NIM 2026002, nama Mahasiswa, role MAHASISWA.



Hasil ini membuktikan bahwa token asli masih valid dan dapat digunakan untuk mengakses endpoint yang membutuhkan autentikasi.



\## 4. Pengujian Token yang Dimodifikasi



Pada pengujian kedua, nilai `nama` pada payload JWT diubah dari `Mahasiswa` menjadi `Mahasiswa Uji` tanpa memperbarui tanda tangan digital token.



Token hasil perubahan kemudian digunakan untuk mengakses endpoint yang sama.



Hasil pengujian:



\- Status HTTP: \*\*401 Unauthorized\*\*

\- Pesan: Token tidak valid atau kedaluwarsa.



Hasil ini menunjukkan bahwa server dapat mendeteksi perubahan pada payload karena tanda tangan JWT tidak lagi cocok.



\## 5. Kesimpulan



JWT digunakan untuk membawa informasi identitas dan role pengguna serta memiliki batas waktu berlaku. Token asli berhasil digunakan, sedangkan token yang payload-nya diubah tanpa tanda tangan baru ditolak oleh server. Dengan demikian, tanda tangan digital berfungsi untuk menjaga keaslian dan integritas token.

