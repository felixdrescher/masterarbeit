# latexmk configuration for SEpaper.cls (pdflatex + biber)
# Run `latexmk` from inside the `latex/` directory.

use File::Path qw(make_path);

@default_files = ('main.tex');

# Use pdflatex (matches SEpaper.cls: inputenc/fontenc/palatino)
$pdf_mode = 1;
$pdflatex = 'pdflatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';

# BibLaTeX + Biber (enabled via `biblatex` class option in main.tex)
$bibtex_use = 2;
$biber = 'biber %O %S';

# Keep all build and auxiliary artifacts out of source folders
$out_dir = 'build';
$aux_dir = 'build';

# Pre-create subdirectories required by \include{chapters/...} and \include{appendices/...}
make_path("$out_dir/chapters", "$out_dir/appendices");

# Extra extensions cleaned by `latexmk -c` / `latexmk -C`
$clean_ext = 'synctex.gz synctex.gz(busy) run.xml tex.bak bbl bcf fdb_latexmk fls acn acr alg glg glo gls ist';
