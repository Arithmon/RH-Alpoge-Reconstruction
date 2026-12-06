# On Alpöge's Proof of the Riemann Hypothesis

**Working manuscript, 28 November 2026**

This directory contains a 78-page readable account of Levent Alpöge's proof of the Riemann hypothesis, specialized to the Riemann zeta function. The proof was found with Claude and certified in Lean. The manuscript follows Alpöge's adaptation of Stepanov's method, in which a chain of theta lifts gives a period map between hermitian lattices, and Bost's slope inequality for that map bounds the prime sums of the analytic criterion in Section 2.

The manuscript does not prove every step. Each step it leaves out is stated precisely and marked as a landmine, and the introduction explains why each landmine is needed and why it is technical. Table 1 groups the landmines of Part II by the places of the product formula they control. The next goal is to certify the landmines and the rest of the manuscript in Lean. Until then the manuscript is conditional on its landmines, and it has not been independently verified. Remark 7.1 records a known node-spacing incompatibility with the standard record of the released source.

Lean verifies the [§3 accounting proposition](https://github.com/jimjamzola/JustRH-Lean/blob/c3128ea6c0934c1992a71730206e10f0b54d2b63/JustRHLean/Accounting.lean#L39), which bounds the excess under the seven stated inequalities.

## Files

| File | Description |
| --- | --- |
| [`main.pdf`](main.pdf) | Compiled manuscript |
| [`main.tex`](main.tex) and `sec*.tex` | LaTeX source |
| [`references.bib`](references.bib) | Bibliography |
| [`RESEARCH_STATUS.md`](RESEARCH_STATUS.md) | Dated status notes |
| [`docs/`](docs/README.md) | Comparison with Luke Sernau's readable Lean edition, triage of the landmines, and the research notes the manuscript cites |

The published theorems the argument uses, and which of them have been checked against the primary source, are recorded in [`../literature/`](../literature/README.md).

## Building

A standard TeX Live installation with `latexmk`, BibTeX, `mathpazo`, `natbib`, `fancyhdr`, `booktabs` and `longtable` is sufficient.

```sh
cd JustRH
latexmk -pdf main.tex
```

The repository's root license applies to this directory.
