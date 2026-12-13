# Konfigurasi latexmk -- dipakai oleh perintah `latexmk`, ekstensi
# LaTeX Workshop (VS Code), dan Overleaf. Tidak perlu diubah.

@default_files = ('main.tex');   # `latexmk` tanpa nama file -> main.tex
$pdf_mode   = 1;          # kompilasi dengan pdfLaTeX
$bibtex_use = 2;          # jalankan BibTeX bila perlu

# Semua file hasil kompilasi (.aux, .log, .bbl, ..., dan PDF) masuk ke
# folder build/ supaya folder utama tetap bersih.
$out_dir = 'build';
$aux_dir = 'build';

# Agar gaya daftar pustaka (.bst) dan daftar-pustaka.bib tetap
# ditemukan walaupun BibTeX dijalankan dari dalam folder build/
use Cwd;
ensure_path('BSTINPUTS', getcwd() . '//');
ensure_path('BIBINPUTS', getcwd() . '//');
