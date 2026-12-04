# Hasil Pengujian ArsipTI
- Kelompok: 2
- Anggota:
  1. Muhammad Alif Raufan (250535622896)
  2. Muhammad Athar Abbasy (250535626082)
  3. Muhammad Noor Annas (250535624940)
  4. Muhammad Panji Satria Yudha (250535625112) 

## A. Pengujian Java

Pengujian dilakukan mengunakan kelas `arsipti.PengujianArsip`. Kelas ini menjalankan lima kelompok pengujian dengan total 19 pemeriksaan kondisi.

Perintah (dari folder utama proyek):

```
javac -d out src\arsipti\*.java
java -cp out arsipti.PengujianArsip
```

| No. | Pengujian | Skenario dan hasil yang diharapkan | Hasil aktual |
|---|---|---|---|
| 1 | Unggah dokumen valid | Dokumen valid berhasil diunggah, memperoleh ID otomatis `d01`, berstatus `MENUNGGU`, dan jumlah dokumen menjadi 1. | Lulus |
| 2 | Penolakan dokumen duplikat | Dokumen dengan judul, mata kuliah, dan tahun yang sama ditolak meskipun perbedaan huruf besar-kecil/spasi; jumlah dokumen tetap 1 dan ID berikutnya tetap `d02`. | Lulus |
| 3 | Hak akses moderasi | Mahasiswa tidak dapat memoderasi; admin dapat menyetujui dokumen; moderasi ulang terhadap dokumen yang sudah diproses ditolak. | Lulus |
| 4 | Pencarian dokumen | Dokumen berstatus `MENUNGGU` tidak muncul; setelah disetujui, dokumen muncul, diurutkan dari tahun terbaru, dan filter kategori bekerja. | Lulus |
| 5 | Pengunduhan dokumen | Dokumen yang belum disetujui tidak dapat diunduh; setelah disetujui, jumlah unduhan bertambah dan riwayat pengguna tercatat. | Lulus |

### Ringkasan hasil Java
```text
Uji 1: unggah dokumen valid                         LULUS
Uji 2: dokumen duplikat ditolak                     LULUS
Uji 3: hanya admin yang boleh memoderasi            LULUS
Uji 4: pencarian hanya dokumen disetujui            LULUS
Uji 5: unduh hanya dokumen yang disetujui           LULUS

Hasil: 19 lulus, 0 gagal.
```


## B. Pengujian Query Prolog

Perintah (dari folder `prolog`):

```
swipl -q -g main -t halt uji.pl
```

Query ditulis di `prolog/uji.pl`. Fakta berasal dari `prolog/fakta_arsip.pl` (dicetak oleh menu 4), ditambah fakta prasyarat manual di `knowledge_base.pl`.

| No. | Query | Hasil yang diharapkan | Makna |
|---|---|---|---|
| 1 | `saran_dokumen(m002, d01).` | `true` | Dokumen `d01` direkomendasikan kepada mahasiswa `m002` karena sesuai dengan mata kuliah yang sedang diambil dan telah disetujui. |
| 2 | `saran_dokumen(m002, d06).` | `false` | Dokumen `d06` tidak termasuk rekomendasi untuk `m002` berdasarkan mata kuliah yang sedang diambil. |
| 3 | `findall(MK, tanpa_arsip(MK), L).` | `L = [pemrograman_lanjut]` | Mata kuliah yang belum memiliki dokumen disetujui adalah `pemrograman_lanjut`. |
| 4 | `findall(D, saran_dokumen(m001, D), L).` | `L = [d06,d07,d04,d05,d01,d02,d03]` | Rekomendasi untuk `m001` mencakup dokumen PBO dan mata kuliah prasyaratnya. |
| 5 | `findall(P, harus_dikuasai(pemrograman_lanjut, P), L).` | `L = [pbo,algoritma,dasar_pemrograman]` | Menampilkan mata kuliah prasyarat langsung dan tidak langsung dari `pemrograman_lanjut`. |

### Query tambahan dari file `uji.pl`
```prolog
findall(D, saran_dokumen(m002, D), L).
```
Hasil yang diharapkan:
```prolog
L = [d01, d02, d03].
```

## C. Cara mengulang pengujian

1. Kompilasi dan jalankan pengujian Java seperti di bagian A.
2. Untuk memperbarui fakta Prolog dari data Java: jalankan `java -cp out arsipti.MenuUtama`, pilih `5`, lalu `4`, lalu `0`. Salin `fakta_arsip.pl` yang terbentuk ke folder `prolog`.
3. Jalankan query Prolog seperti di bagian B.

Bila data Java diubah (misalnya ada dokumen baru atau unduhan), hasil Q3 dan Q4 ikut berubah sesuai data tersebut.


**Catatan verifikasi:** Source Prolog dan query telah diperiksa secara statis terhadap fakta serta aturan yang tersedia. Eksekusi langsung SWI-Prolog belum dilakukan pada lingkungan penyusunan ini karena executable `swipl` tidak tersedia. Karena itu, hasil query di atas merupakan hasil yang diharapkan berdasarkan penelusuran aturan, bukan bukti tangkapan layar eksekusi.