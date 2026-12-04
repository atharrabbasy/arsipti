# ArsipTI: Arsip Digital Pembelajaran Departemen Teknik Informatika

- Kelompok: 2
- Anggota:
  1. Muhammad Alif Raufan (250535622896)
  2. Muhammad Athar Abbasy (250535626082)
  3. Muhammad Noor Annas (250535624940)
  4. Muhammad Panji Satria Yudha (250535625112) 


---

## 1. Deskripsi singkat

<<<<<<< HEAD
ArsipTI adalah aplikasi arsip digital untuk menyimpan dan mencari materi pembelajaran (modul, PPT, soal ujian, dan referensi tugas akhir) dari tahun-tahun sebelumnya di lingkup Teknik Informatika. Mahasiswa, termasuk mahasiswa baru, dapat mencari dokumen dengan kata kunci, dan sistem juga menyarankan dokumen yang relevan berdasarkan mata kuliah yang sedang diambil beserta prasyaratnya.
=======
ArsipTI adalah aplikasi arsip digital untuk menyimpan dan mencari materi pembelajaran (modul, PPT, soal ujian, dan referensi tugas akhir) dari tahun-tahun sebelumnya di lingkup Teknik Informatika. Mahasiswa, termasuk mahasiswa baru, dapat mencari dokumen dengan kata kunci, dan sistem juga **menyarankan dokumen** yang relevan berdasarkan mata kuliah yang sedang diambil beserta prasyaratnya.
>>>>>>> 0b8dc871ec791c08ba3589e2beb100adcfa161ef

Aplikasi terdiri dari dua bagian yang dijalankan terpisah:

| Bagian | Peran |
|---|---|
| **Java** | mengelola data dan aturan: unggah dokumen, moderasi, pencarian, unduh, statistik |
| **Prolog** | menalar dari fakta: saran dokumen, rantai prasyarat, mata kuliah tanpa arsip |

<<<<<<< HEAD
Aplikasi hanya mengelola informasi dokumen. File aslinya tidak diunggah atau disimpan.
=======
Aplikasi hanya mengelola **metadata** dokumen. File aslinya tidak diunggah atau disimpan.
>>>>>>> 0b8dc871ec791c08ba3589e2beb100adcfa161ef

## 2. Fitur

1. Unggah dokumen: kontributor mengunggah materi, PPT, soal, atau referensi tugas akhir.
2. Validasi dokumen: memeriksa data dokumen, pengguna, kode mata kuliah, dan duplikasi dokumen.
3. Moderasi dokumen: admin menyetujui atau menolak dokumen yang menunggu moderasi.
4. Pencarian dokumen: mencari dokumen yang sudah disetujui berdasarkan kata kunci, kategori, dan tahun minimum. Hasil diurutkan dari tahun terbaru.
5. Pengunduhan dokumen: mencatat jumlah unduhan dan riwayat unduhan pengguna.
6. Statistik: menampilkan jumlah dokumen per kategori dan dokumen terpopuler.
7. Integrasi Prolog: menghasilkan fakta untuk mata kuliah, hubungan dokumen dengan mata kuliah, kategori, status persetujuan, mata kuliah yang sedang diambil, dan riwayat unduhan.
8. Rekomendasi berbasis prasyarat: Prolog menentukan dokumen yang relevan berdasarkan mata kuliah yang sedang diambil beserta mata kuliah prasyaratnya.

## 3. Struktur berkas

```
ArsipTI/
├── README.md
├── DOKUMENTASI_PENGUJIAN.md
├── src/
│   └── arsipti/
│       ├── Arsip.java
│       ├── ArsipException.java
│       ├── Divalidasi.java
│       ├── Dokumen.java
│       ├── Materi.java
│       ├── MenuUtama.java
│       ├── Pengguna.java
│       ├── PengujianArsip.java
│       ├── ReferensiTA.java
│       └── Soal.java
└── prolog/
    ├── fakta_arsip.pl
    ├── knowledge_base.pl
    └── uji.pl
```

## 5. Menjalankan program Java

Semua perintah dijalankan dari folder utama proyek (`M13_KelompokXX_ArsipTI`).

**Kompilasi:**

```
javac -d out src\arsipti\*.java
```

(Linux atau macOS: `javac -d out src/arsipti/*.java`)

**Menjalankan aplikasi:**

```
java -cp out arsipti.MenuUtama
```

<<<<<<< HEAD
**Menjalankan pengujian Java:**

```
java -cp out arsipti.PengujianArsip
```

Hasil yang diharapkan: `Hasil: 19 lulus, 0 gagal.`
=======
>>>>>>> 0b8dc871ec791c08ba3589e2beb100adcfa161ef
Pada menu utama, pilih 5. Muat data contoh untuk memasukkan data awal. Setelah itu, gunakan menu unggah, moderasi, pencarian/pengunduhan, atau statistik. Data contoh menyediakan pengguna:
- m001 – Dina (mahasiswa)
- m002 – Eko (mahasiswa)
- k001 – Raka (kontributor)
- a001 – Bu Sari (admin)

### Contoh sesi singkat

1. Pilih `5` untuk memuat data contoh (pengguna: `m001` mahasiswa, `m002` mahasiswa baru, `k001` kontributor, `a001` admin).
2. Pilih `3`, isi ID pengguna `m001`, kata kunci `pbo`, lalu Enter untuk kategori dan tahun. Hasil: Modul PBO (2025) lalu PPT PBO (2024). Ketik `d07` untuk mengunduh.
3. Pilih `1`, isi ID `k001`, kategori `referensi_ta`, dan seterusnya, untuk mengunggah dokumen baru (status MENUNGGU).
4. Pilih `2`, isi ID admin `a001`, ID dokumen, dan `s` untuk menyetujui.
5. Pilih `4` untuk melihat statistik dan membuat berkas `fakta_arsip.pl`.

Data hanya disimpan di memori. Setelah program ditutup, data hilang dan perlu dimuat ulang lewat menu 5.

## 6. Menjalankan Prolog

Berkas Prolog ada di folder `prolog`. File `fakta_arsip.pl` yang disertakan adalah hasil menu 5 lalu menu 4, jadi Prolog dapat langsung dijalankan.

**Menjalankan query pengujian:**

```
cd prolog
swipl -q -g main -t halt uji.pl
```

**Mode interaktif:**

```
cd prolog
swipl knowledge_base.pl
```

Ketik query diakhiri titik, misalnya `saran_dokumen(m001, D).` Tekan `;` untuk jawaban berikutnya dan Enter untuk berhenti. Keluar dengan `halt.`

**Memperbarui fakta dari data Java yang baru:**

1. Jalankan aplikasi Java, lalu pilih menu 4. Berkas `fakta_arsip.pl` dibuat di folder tempat perintah `java` dijalankan.
2. Salin berkas itu ke folder `prolog`, menimpa yang lama.
3. Jalankan ulang query (atau ketik `make.` di mode interaktif).

Fakta `prasyarat/2` ditulis manual di `knowledge_base.pl`, karena Java tidak menyimpan data kurikulum.

## 9. Batasan dan catatan untuk reviewer

- Data disimpan di memori saja (tanpa database atau berkas); tidak ada menu pendaftaran pengguna, pengguna hanya berasal dari data contoh.
- Siapa pun yang terdaftar dapat mengunggah; pembatasan peran pengunggah belum ada.
- Pengecekan duplikat mencakup semua status dokumen, termasuk yang ditolak.
- Rentang tahun maksimal (2026) tertulis tetap di `Dokumen.TAHUN_MAKS`.
- Pengujian ditulis tanpa JUnit, dan `MenuUtama` (input keyboard), `Soal`, dan `ReferensiTA` belum diuji otomatis.
- Fakta prasyarat bersifat manual, dan rantai prasyarat tidak boleh melingkar (kalau melingkar, `harus_dikuasai/2` akan berputar tanpa henti).
- Integrasi Java ke Prolog dilakukan dengan menyalin berkas, belum otomatis.
