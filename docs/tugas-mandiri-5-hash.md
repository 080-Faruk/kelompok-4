\# Tugas Mandiri 5 — Hashing, Encryption, dan Keamanan Secret Key



\*\*Nama:\*\* Mohammad Faruq  

\*\*NIM:\*\* 202520080  

\*\*Proyek:\*\* Sistem Informasi Mikrokredensial



\## 1. Pengujian Hashing Password dengan bcrypt



Pengujian dilakukan menggunakan library bcryptjs dengan password yang sama, yaitu `sama`, dan cost factor 10.



Perintah yang digunakan:



```bash

node -e "console.log(require('./backend/node\_modules/bcryptjs').hashSync('sama', 10))"

```



Hasil hash pertama:



```text

$2b$10$LQO9fO09XF0h5T1cMCSKAuRx08csh8WXgb.HOv42.tUdi9G3aQ1Fq

```



Hasil hash kedua:



```text

$2b$10$poFIW00xj1e5iUnZ/l/V9.Yu9BzzcuiwYYwegOQe02oHq5H/sEgM.

```



Kedua hasil hash berbeda meskipun password yang digunakan sama. Hal ini terjadi karena bcrypt menggunakan salt acak pada setiap proses hashing.



Cost factor 10 menunjukkan tingkat biaya komputasi yang digunakan bcrypt. Semakin tinggi cost factor, semakin banyak proses komputasi yang diperlukan.



\## 2. Perbedaan Hashing dan Encryption



\*\*Hashing\*\* adalah proses mengubah data menjadi nilai hash yang tidak dirancang untuk dikembalikan ke bentuk aslinya. Hashing biasanya digunakan untuk menyimpan password.



\*\*Encryption\*\* adalah proses mengubah data menjadi bentuk yang tidak mudah dibaca dan dapat dikembalikan ke bentuk aslinya menggunakan kunci dekripsi yang sesuai.



\## 3. Mengapa Password Menggunakan Hashing?



Password sebaiknya disimpan dalam bentuk hash agar password asli tidak langsung terlihat apabila database bocor. Dalam proyek ini digunakan bcrypt untuk mengamankan password sebelum disimpan ke database atau data pengguna.



Untuk memeriksa password saat login, digunakan fungsi `bcrypt.compare()`. Fungsi ini membandingkan password yang dimasukkan dengan hash yang tersimpan tanpa perlu mengembalikan hash menjadi password asli.



\## 4. Fungsi Salt dan Pencegahan Rainbow Table



Salt adalah nilai acak yang ditambahkan dalam proses hashing password. Salt membuat password yang sama dapat menghasilkan hash berbeda.



Penggunaan salt membantu mencegah serangan menggunakan rainbow table, yaitu kumpulan hasil hash yang telah dihitung sebelumnya untuk menebak password.



\## 5. Keamanan JWT\_SECRET



`JWT\_SECRET` merupakan kunci rahasia yang digunakan untuk membuat dan memverifikasi tanda tangan token JWT. Kunci ini tidak boleh dibagikan atau dimasukkan ke repository GitHub.



Hasil pemeriksaan keamanan:



\- File `backend/.env` tidak terlacak oleh Git.

\- Tidak ditemukan token JWT pada folder `docs` dan `frontend`.



Pemeriksaan dilakukan menggunakan perintah:



```bash

git ls-files --error-unmatch backend/.env

```



dan:



```bash

git grep -nE 'eyJ\[A-Za-z0-9\_-]+\\.\[A-Za-z0-9\_-]+\\.\[A-Za-z0-9\_-]+' -- docs frontend

```



Hasil pemeriksaan menunjukkan bahwa file `.env` dan token JWT tidak ditemukan dalam file yang terlacak pada lokasi pemeriksaan tersebut.



\## 6. Kesimpulan



Hashing menggunakan bcrypt membantu melindungi password karena password tidak disimpan dalam bentuk asli. Salt membuat hasil hash lebih sulit ditebak menggunakan rainbow table. Selain itu, `JWT\_SECRET` harus dijaga kerahasiaannya dan tidak boleh dimasukkan ke repository publik agar keamanan autentikasi tetap terjaga.

