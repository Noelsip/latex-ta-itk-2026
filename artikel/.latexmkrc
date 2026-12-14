# Konfigurasi latexmk untuk artikel. Tidak perlu diubah.
@default_files = ('artikel.tex');   # `latexmk` tanpa nama file -> artikel.tex
$pdf_mode   = 1;                    # pdfLaTeX
$bibtex_use = 2;                    # jalankan BibTeX bila perlu

# Semua file hasil kompilasi masuk ke folder build/
$out_dir = 'build';
$aux_dir = 'build';

# Referensi (.bib) dan gaya pustaka (.bst) diambil dari folder TA di atas
use Cwd;
ensure_path('BIBINPUTS', getcwd() . '//');
ensure_path('BSTINPUTS', getcwd() . '//');
ensure_path('BIBINPUTS', getcwd() . '/..');
ensure_path('BSTINPUTS', getcwd() . '/..');
