# Supporting documents for JustRH

These files back up the manuscript in [`../main.pdf`](../main.pdf). Hypothesis numbers in them refer to the revision of 27 November 2026. Some have moved since, so check each against the current manuscript.

## The manuscript and the Lean edition

- [Lean_Pinning_Ledger_Sernau.md](Lean_Pinning_Ledger_Sernau.md) and [Lean_Pinning_Second_Pass_Sernau.pdf](Lean_Pinning_Second_Pass_Sernau.pdf) compare JustRH with Luke Sernau's readable Lean edition ([`lsernau/grh-lean`](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207/grh), commit `72fead1`). The ledger links each step of that edition's reduction, Theorems A(a), A(b), B and C among them, to its file and line, and says where JustRH matches it by role.
- [Landmine_Triage.pdf](Landmine_Triage.pdf) sorts each landmine by origin. A landmine is copied when it restates a statement of the 297-page reconstruction or the original Lean release, adapted when a parameter or range changed, and invented when neither source has it. The note also flags landmines about objects the manuscript does not yet define in full.

## Research notes

None of these notes has been independently reviewed. Checks are very welcome on the [issue tracker](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues).

| Note | Cited as | What it addresses |
| --- | --- | --- |
| [Two generator primes and the residual Hecke defect](notes/Generator_Primes_and_Residual_Minors.pdf) | `generator-note` | Hypothesis 17.9, first inequality. Bounds the critical parity at the two generator primes, and both parities in a growing range of twists. |
| [Deep powers at the two generator primes](notes/Deep_Powers_at_the_Two_Generators.pdf) | `deep-powers-note` | Hypothesis 17.9, first inequality, for the character $\chi_{-q}$ at odd twists through $y^{2/5}/5$. |
| [The Selmer bound at odd primes in the critical parity](notes/Selmer_Critical_Parity_Odd_Primes.pdf) | | Hypothesis 17.9, first inequality. Bounds the eigenspace of eigenvalue $(-1)^{j+1}$ at every odd prime not dividing the degree, by $nt^2\log(4ft)$, from the theorem of Mazur and Wiles. This is statement (II) of the Selmer decomposition in the 297-page reconstruction. |
| [Two families at the original generator primes](notes/Two_Generator_Families.pdf) | | Hypothesis 17.9, first inequality. Exact vanishing for even twists of the trivial character and for $\chi_8$ at small twists. |
| [Measuring the odd quadratic Selmer lengths](notes/Quadratic_Band_Survivors.pdf) | | Hypothesis 17.9, first inequality. An exact test for the strict Selmer lengths of $\chi_{-q}$. [`verify_quadratic_band_example.py`](notes/verify_quadratic_band_example.py) reproduces its numerical examples. |
| [The twisted term of the target slope on a matched frame](notes/Lemma_P_Twisted_Term_on_a_Matched_Frame.pdf) | | Section 17.5 (Lemma P and Theorem P). The [referee report](notes/Referee_Lemma_P.pdf) on this note raises points about Hypotheses 17.16 and 17.18 that the manuscript has not yet taken in. |
| [Shift dependence of the twisted-place defect](notes/Kimi_Shift_Defect_Report.md) | `kimi-defect` | Hypothesis 17.2. Research report by Kimi, reproduced unedited. |
| [Two generator primes, trimmed defect](notes/Kimi_Generator_Prime_Defect_Report.md) | `kimi-generator` | Hypotheses 17.2 and 17.3. Research report by Kimi, reproduced unedited. |
| [The trimmed projection at the non-generator primes](Non_Generator_Hecke_Congruences.md) | `nongenerator-note` | Hypotheses 17.5 and 17.9, second inequality. |

## Published theorems

The ledger of published theorems used by the argument, with what has been checked against the primary sources, is in [`../../literature/`](../../literature/).
