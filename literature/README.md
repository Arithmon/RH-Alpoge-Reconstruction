# Published theorems used by the argument

This folder records every published theorem that the reconstruction of the original Alpöge–Claude archive (release `40e56bab026552e089d7afcfeff08d2defb9c005`) takes from the literature. For each one it gives the source, the exact theorem location where one is known, the hypotheses the argument needs, and whether the statement has been checked against the primary text. The JustRH manuscript uses a subset of these inputs.

[Literature_Ledger.tsv](Literature_Ledger.tsv) is the ledger. The [audits](audits/) folder has the six source-family audit reports it was built from (23 November 2026), unedited, and for each family a list of the unresolved rows grouped by the source that would settle them.

## How the ledger was checked

A row is marked verified only if the theorem was read on the page of the primary source (journal scan, publisher text or author's final version). An abstract, a citing paper, a search snippet or the name of a Lean declaration does not count. Where the source was identified but could not be opened, mostly because it is paywalled, the row is `SOURCE_NOT_LOCATED` and names the candidate source and location for a reader with library access.

The audits were carried out by Claude sessions under my direction, one per source family. I have not rechecked every row myself.

| Family | Subject |
| --- | --- |
| S1 | Automorphic foundations and representation theory |
| S2 | Unitary groups, theta correspondence, Siegel–Weil |
| S3 | Galois representations, local Langlands, Weil–Deligne representations |
| S4 | $p$-adic Hodge theory, Selmer groups, congruence modules |
| S5 | CM theory, periods, slopes and heights |
| S6 | Analytic number theory, classical monographs, combinatorics |

## Statuses

| Status | Meaning |
| --- | --- |
| `VERIFIED_EXACT` | The published statement is the statement used. |
| `VERIFIED_DERIVED` | The statement used follows from the published one by a derivation written in the row. |
| `MISMATCH_REPAIRABLE` | The cited source does not give the statement as used, and the row names the repair. |
| `NOT_EXTERNAL_OBLIGATION` | The statement is proved inside the argument and needs no citation. |
| `NEEDS_SPECIALIST_CHECK` | A source is named but the comparison needs a specialist. |
| `SOURCE_NOT_LOCATED` | The primary source has not been read at the theorem. |

The 180 main rows stand at 3 `VERIFIED_EXACT`, 56 `VERIFIED_DERIVED`, 1 `MISMATCH_REPAIRABLE`, 10 `NOT_EXTERNAL_OBLIGATION`, 12 `NEEDS_SPECIALIST_CHECK` and 98 `SOURCE_NOT_LOCATED`. A main row that bundles several theorems takes the status of its weakest component. The components appear as their own rows, with the bundle in the `parent_ID` column, together with the individual published statements the audits added. In all there are 381 rows.

The [progressions follow-up](S6-primes-in-progressions.md) checks the least-prime and relative prime counts, the inputs (C2), (C3), (C4), (C6) and (C8), and the nonvanishing and weighted prime sums used in Section 2.

The [Clozel comparison](S3-clozel.md) gives the derivations for PCVB-D-19 and the two related cohomology entries under GC-1.2.

The [S6-02 follow-up](S6-02-shortnorm.md) verifies the short-interval ray class estimate shared by PCVB-V2 and PCVB-AF-4.

[Weyl branching and the final period scalar](S1-S2-weyl-branching.md) traces the finite-family multiplicity-one input in PCVB-Fth-4 and the additional class data used in the period formula.

The [S1 pointer corrections](S1-pointer-corrections.md) give corrected citations and page references for `PUB:BesselUniquenessReal` and for members of the bundle PCVB-C-11, and record the differing statuses inside PCVB-C-16. They change no status.

## Where help would matter most

The rows of importance A that are still open are the ones the argument leans on hardest.

- Compare the deformation rings and hypotheses in Allen–Newton–Thorne's Theorem 4.1 with `P1core` in ranks three and four. [PCVB-V15 and PCVB-D-11](S4-kato-thorne.md#pcvb-v15-and-pcvb-d-11)
- Check the coefficient and local-condition comparison for Kato's Theorem 14.2(1), and the separate Hecke projection bundled with it. [PCVB-V4 and PCVB-D-12](S4-kato-thorne.md#pcvb-v4-and-pcvb-d-12)
- Locate a unitary constant-term formula for the surviving line orbit with constant input and the archive's special-vector convergence estimates. [PCVB-V13 and PCVB-Fth-2](S2-rallis.md)
- Taylor–Wiles–Kisin patching in the form used (PCVB-D-9)
- The normalization of the Harris–Taylor reciprocity map (GC-1.9)
- The source list for Row0b as a whole, where a repair is proposed (GC-1.0)

Much of the rest is foundational material in monographs that could not be opened (Moeglin–Waldspurger, Harish-Chandra's LNM 62, Jacquet–Shalika, Weil 1964). Each `audits/S*_Unresolved_by_Source.md` file lists those rows by source and theorem number, so one reader with one book can close several rows at once.

Corrections are welcome on the [issue tracker](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues). Please give the row ID, the source, and the page or theorem you read.
