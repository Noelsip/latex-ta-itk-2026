# Artikel Ilmiah Tugas Akhir

Artikel ilmiah wajib dibuat dari tugas akhir (Panduan Kepenulisan TA ITK 2025, Bab 4).
Ketentuannya:

- merupakan bagian atau keseluruhan dari Tugas Akhir,
- panjangnya **6–8 halaman**,
- direview dan disetujui minimal oleh dosen pembimbing,
- similarity maksimal **20%** (Pedoman Pelaksanaan TA).

TA bentuk **prototipe** boleh mengganti artikel dengan draf Hak Cipta, Desain Industri, atau Paten.

## Isi folder

| File | Fungsi |
|---|---|
| `identitas-artikel.tex` | **1.** Daftar penulis, email, dan opsi tampilan |
| `abstrak-artikel.tex` | **2.** Abstrak dan *abstract* |
| `isi-artikel.tex` | **3.** Isi artikel |
| `gambar/` | Gambar khusus artikel (gambar dari folder `gambar/` TA juga bisa dipakai langsung) |
| `artikel.tex` | File yang dikompilasi (tidak perlu diubah) |
| `gaya-artikel.tex` | Format artikel (tidak perlu diubah) |

Judul, nama, prodi, jurusan, fakultas, dan daftar pustaka **diambil otomatis dari TA**, yaitu dari `identitas.tex` dan `daftar-pustaka.bib` di folder atasnya.
Cukup kutip referensinya dengan `\citep{...}` seperti di TA.

## Struktur artikel (Panduan 4.1–4.8)

1. **Judul**: 10–15 kata, tebal, di tengah, tidak miring.
2. **Identitas penulis**: nama tanpa gelar (tebal), afiliasi, dan email penulis pertama.
3. **Pendahuluan**: latar belakang dan perumusan masalah, tujuan, manfaat, serta hipotesis (khusus penelitian kuantitatif).
4. **Tinjauan Pustaka / Kajian Teori**
5. **Metodologi**
6. **Hasil dan Pembahasan**
7. **Ucapan Terima Kasih** (opsional)
8. **Daftar Pustaka**: gaya Harvard, sama dengan TA.

Abstrak dan Kesimpulan tidak disebut di panduan, tetapi lazim ada di artikel.
Keduanya bisa dimatikan atau dihapus jika pembimbing tidak memintanya.

## Kompilasi

- **VS Code:** buka `artikel.tex`, lalu simpan (Ctrl+S).
- **Terminal:** jalankan `latexmk` di dalam folder `artikel`.

Hasilnya ada di **`artikel/build/artikel.pdf`**. File sampah kompilasi juga masuk ke `build/`.
