# Theta lifts, automorphic covolumes and the Riemann hypothesis

Jimmie Adriazola, Arizona State University. Manuscript dated 19 December 2026, released here on 20 December 2026.

- `RH_Unified_Manuscript.pdf` is the 730-page manuscript.
- `source/` holds the LaTeX source. `main.tex` inputs the 25 sections in `source/sections/` and the bibliography in `source/references.tex`.
- `SHA256SUMS.txt` lists the checksum of each file as released.

To build the PDF, run `latexmk -pdf main.tex` inside `source/`, or run `pdflatex main.tex` until the cross-references settle.

To check the files, run `sha256sum -c SHA256SUMS.txt` in this folder.

The manuscript has not been peer reviewed, and its Lean certification is in progress. See the top-level README for its status.
