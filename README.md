# Template LaTeX Tugas Akhir ITK 2026

Template ini dipakai untuk Proposal dan Laporan Tugas Akhir ITK. Formatnya mengikuti **Panduan Kepenulisan TA ITK 2025** dan **Template Laporan TA 2025** (Skripsi, Proyek, Prototipe).

Contoh hasil jadinya bisa dilihat di **`contoh-hasil-laporan.pdf`**.

---

## Isi folder

```
latex-itk-2026/
│
├── identitas.tex        ← 1. isi data dirimu
├── isi/                 ← 2. semua tulisanmu (kata pengantar, abstrak, bab, lampiran)
├── daftar-pustaka.bib   ← 3. referensi (ekspor dari Mendeley/Zotero)
├── gambar/              ← 4. semua gambar, foto, tanda tangan
│
├── main.tex             ← file yang dikompilasi (tidak perlu diubah)
├── build/               ← hasil kompilasi + PDF (muncul otomatis)
├── artikel/             ← artikel ilmiah dari TA (lihat artikel/BACA-SAYA.md)
├── bab-proyek/          ← kerangka bab untuk TA bentuk Proyek
├── bab-prototipe/       ← kerangka bab untuk TA bentuk Prototipe
└── jangan-diubah/       ← sistem template (sampul, format, dll.)
```

**Aturan sederhananya:** kamu hanya bekerja di 4 tempat teratas. Folder `jangan-diubah/` biarkan saja.

---

## Cara pakai

### Langkah 1 — Isi `identitas.tex`

Ganti teks di dalam kurung kurawal paling kanan:

```latex
\newcommand{\namamahasiswa}{Nama Lengkap Mahasiswa}   ← ganti bagian ini
```

Tiga isian di bagian atas menentukan bentuk dokumen:

| Isian | Pilihan |
|---|---|
| `\jenisdokumen` | `PROPOSAL` atau `LAPORAN` |
| `\tahapproposal` | `PENGAJUAN` (sebelum seminar proposal) atau `REVISI` (sesudahnya) |
| `\bentukta` | `SKRIPSI`, `PROYEK`, atau `PROTOTIPE` |

Halaman-halaman berikut menyesuaikan otomatis:

- **PROPOSAL:** Lembar Persetujuan, lalu BAB 1–3 dan Rencana Jadwal.
- **LAPORAN:** Orisinalitas, Persetujuan Publikasi, Lembar Pengesahan, lalu BAB 1–5, Riwayat Penulis, dan sampul belakang.

### Langkah 2 — Kalau TA-mu Proyek atau Prototipe

Folder `isi/` berisi bab untuk **Skripsi**. Jika bentuk TA-mu berbeda:

1. Salin `bab1.tex`–`bab5.tex` dari folder `bab-proyek/` atau `bab-prototipe/` ke folder `isi/`, dan timpa file lamanya.
2. Ubah `\bentukta` di `identitas.tex`.

| | Skripsi | Proyek | Prototipe |
|---|---|---|---|
| BAB 1 | Pendahuluan | Pendahuluan | Pendahuluan |
| BAB 2 | Tinjauan Pustaka | Metodologi | Tinjauan Pustaka |
| BAB 3 | Metode Penelitian | Rancangan Proyek | Desain dan Implementasi |
| BAB 4 | Hasil dan Pembahasan | Hasil Proyek | Pengujian dan Evaluasi |
| BAB 5 | Kesimpulan dan Saran | Penutup | Penutup |

### Langkah 3 — Tulis di folder `isi/`

| File | Isi |
|---|---|
| `kata-pengantar.tex` | Kata pengantar |
| `abstrak.tex` | Abstrak (Indonesia) dan *Abstract* (Inggris) |
| `daftar-notasi.tex` | Simbol yang dipakai di persamaan |
| `bab1.tex` … `bab5.tex` | Isi bab (BAB 4 dan 5 hanya tampil di laporan) |
| `lampiran.tex` | Lampiran A, B, C, … |
| `riwayat-penulis.tex` | Riwayat penulis (hanya tampil di laporan) |

Teks di dalam file-file itu hanya contoh dan petunjuk. Hapus lalu ganti dengan tulisanmu.

### Langkah 4 — Referensi

Ekspor referensi dari **Mendeley** (*Export → BibTeX*) atau **Zotero** (*Export Items → BibTeX*). Simpan hasilnya sebagai `daftar-pustaka.bib` dan timpa file contohnya. Kutip di teks dengan `\citep{kunci}` (lihat bagian Contoh Penulisan).

### Langkah 5 — Kompilasi

Pilih salah satu cara:

- **VS Code + LaTeX Workshop:** buka folder ini (*File → Open Folder*), buka `main.tex`, lalu simpan (Ctrl+S).
- **Terminal:** jalankan `latexmk` di folder ini.
- **Overleaf:** kompres folder ini menjadi zip. Pilih *New Project → Upload Project* lalu klik *Recompile* (compiler: **pdfLaTeX**).

Semua file hasil kompilasi (`.aux`, `.log`, `.bbl`, dan lainnya) masuk ke folder **`build/`**, sehingga folder utama tetap bersih. PDF hasilnya ada di **`build/main.pdf`**.

> Jangan kompilasi dengan perintah `pdflatex main` secara langsung, karena file sampahnya akan masuk ke folder utama. Selalu gunakan `latexmk` atau tombol build di VS Code.

---

## Artikel ilmiah

Panduan Bab 4 mewajibkan artikel ilmiah 6–8 halaman dari TA. Folder **`artikel/`** sudah disiapkan.
Judul, nama, dan daftar pustaka otomatis diambil dari TA-mu.

1. Isi penulis dan email di `artikel/identitas-artikel.tex`.
2. Tulis abstrak di `artikel/abstrak-artikel.tex` dan isi artikel di `artikel/isi-artikel.tex`.
3. Buka `artikel/artikel.tex` di VS Code lalu simpan (Ctrl+S). PDF-nya ada di `artikel/build/artikel.pdf`.

Petunjuk lengkap ada di `artikel/BACA-SAYA.md`.

---

## Contoh Penulisan

### Judul bab dan sub bab

```latex
\chapter{PENDAHULUAN}          % BAB 1  (tulis dengan huruf kapital)
\section{Latar Belakang}       % 1.1
\subsection{Bagian Pertama}    % 1.1.1  (maksimal 3 level)
```

Paragraf baru cukup diberi **satu baris kosong**. Spasi 1,5, menjorok 1 cm, dan rata kiri-kanan sudah otomatis.

### Huruf miring, tebal, daftar

```latex
\textit{machine learning}      % istilah asing wajib miring
\textbf{tebal}

\begin{enumerate}              % daftar bernomor 1. 2. 3.
  \item Butir pertama.
  \item Butir kedua.
\end{enumerate}
```

### Sitasi (gaya Harvard)

| Tulis | Hasil |
|---|---|
| `\citep{LeCun2015}` | (LeCun dkk, 2015) |
| `\citet{LeCun2015}` | LeCun dkk (2015) |
| `\citep{LeCun2015,Bird2024}` | (LeCun dkk, 2015; Bird dan Lotfi, 2024) |

`LeCun2015` adalah *kunci* referensi di `daftar-pustaka.bib`. Daftar Pustaka tersusun otomatis: urut abjad dan hanya berisi referensi yang dikutip.

### Gambar

Simpan file gambar di folder `gambar/`, lalu tulis:

```latex
\begin{figure}[H]
  \centering
  \includegraphics[width=0.7\textwidth]{nama-file.png}
  \caption{Judul gambar \citep{Bird2024}}
  \label{fig:nama}
\end{figure}

Seperti pada Gambar~\ref{fig:nama}, ...
```

Hasilnya **Gambar 2.1 Judul gambar**, dengan judul di bawah gambar dan nomor yang mengikuti bab.

### Tabel

```latex
\begin{table}[H]
  \centering
  \caption{Judul Tabel}
  \label{tab:nama}
  \begin{tabular}{lcc}
    \toprule
    \textbf{Kolom 1} & \textbf{Kolom 2} & \textbf{Kolom 3} \\
    \midrule
    isi & isi & isi \\
    \bottomrule
  \end{tabular}
\end{table}
```

Judul tabel berada di atas tabel. Contoh tabel panjang (berlanjut ke halaman berikutnya), tabel lebar, dan jadwal ada di `isi/bab2.tex`, `isi/bab3.tex`, dan `isi/bab4.tex`.

Kalau ingin membuat tabel secara visual, gunakan <https://www.tablesgenerator.com/latex_tables> dan centang *booktabs*.

### Persamaan

```latex
\begin{equation}
  P = \frac{F}{A}
  \label{eq:tekanan}
\end{equation}
Berdasarkan persamaan~\eqref{eq:tekanan}, ...
```

Hasilnya diberi nomor **(2.1)** di kanan.

### Teks yang berbeda antara proposal dan laporan

```latex
Penelitian ini \jikaproposal{akan dilakukan}{telah dilakukan} di ...
```

Kalimat ini berganti sendiri saat `\jenisdokumen` diubah menjadi `LAPORAN`.

---

## Tanda tangan, foto, dan Lembar Pengesahan

Simpan file berikut di folder `gambar/` jika ada (semuanya opsional):

| Nama file | Dipakai di |
|---|---|
| `foto-penulis.jpg` | Riwayat Penulis dan sampul belakang |
| `ttd-mahasiswa.png` | Lembar Persetujuan |
| `ttd-pembimbing-1.png`, `ttd-pembimbing-2.png` | Lembar Persetujuan |
| `ttd-penguji-1.png`, `ttd-penguji-2.png` | Lembar Persetujuan (revisi) |
| `scan-pengesahan.pdf` | Lembar Pengesahan (laporan) |

Jika file tanda tangan tidak ada, template menyisakan ruang kosong untuk tanda tangan basah.

**Lembar Pengesahan** pada file digital wajib berupa hasil scan (Panduan 3.1.e). Caranya:

1. Kompilasi sekali; draf lembar pengesahan sudah terisi otomatis.
2. Cetak lalu mintakan tanda tangan dan stempel Fakultas.
3. Scan menjadi PDF dan simpan sebagai `gambar/scan-pengesahan.pdf`.
4. Kompilasi ulang.

---

## Pengaturan yang sudah sesuai panduan

- **Kertas dan huruf:** A4, Times New Roman 12 pt.
- **Spasi:** 1,5. Abstrak, tabel, dan judul gambar memakai spasi 1.
- **Margin:** kiri 4 cm, kanan, atas, dan bawah 3 cm. Kalau `\cetakbolakbalik{ya}`, margin menjadi cermin (dalam 4 cm, luar 3 cm).
- **Nomor halaman:** kanan bawah; i, ii, iii untuk bagian awal dan 1, 2, 3 untuk isi.
- **Judul bab:** "BAB 1" dan judulnya kapital, di tengah, 14 pt, tebal. Sub bab tebal 12 pt.
- **Gambar, tabel, persamaan:** bernomor per bab (2.1, 2.2, …).
- **Daftar pustaka:** gaya Harvard, urut abjad, baris kedua menjorok 1,27 cm.
- **Watermark logo ITK:** nyalakan dengan `\pakaiwatermark{ya}` saat mengunggah file digital final.

Cocokkan tetap dengan arahan dosen pembimbing dan ketentuan prodimu.

---

## Kalau ada masalah

| Masalah | Solusi |
|---|---|
| Muncul `??` | Kompilasi ulang sekali lagi (sitasi dan nomor butuh 2–3 kali kompilasi). |
| Hasil kompilasi berantakan atau error aneh | Hapus folder `build/`, lalu kompilasi ulang. |
| `Citation ... undefined` | Kunci sitasi salah ketik atau belum ada di `daftar-pustaka.bib`. |
| `File ... not found` | Nama gambar salah atau file belum ada di folder `gambar/`. Hindari spasi di nama file. |
| Error setelah mengetik `%` `&` `_` `#` | Tulis `\%` `\&` `\_` `\#`. |
| Error "harus PROPOSAL atau LAPORAN" | Isian di `identitas.tex` salah ketik. |
| Gambar atau tabel pindah halaman | Pastikan memakai `[H]`, misalnya `\begin{figure}[H]`. |
| Nama lembaga terbalik di Daftar Pustaka | Pakai kurung ganda: `author = {{Institut Teknologi Kalimantan}}`. |
