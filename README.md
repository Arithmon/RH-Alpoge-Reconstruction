# Human-readable reconstruction of the Alpöge/Claude RH argument

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642418.svg)](https://doi.org/10.5281/zenodo.24642418)

This repository has two aims. The first is a human-readable proof of the Riemann hypothesis along Alpöge's route, one that a mathematician can read without the Lean code. The second is a scientific question of reconstruction. How much of a formal proof of this size can be rewritten as conventional mathematics, statement by statement, and what does the formal proof actually contain? Each aim has its own working manuscripts, described below.

Given how quickly this has all developed and how I am not a number theorist, I cannot guarantee that everything in this repository is correct. All priority of the results belongs to Levent and Claude. I have learned a lot during this process and continue to do so.

## A complete natural-language proof: *Theta lifts, automorphic covolumes and the Riemann hypothesis*

**20 December 2026.** From today this repository contains a complete natural-language proof of the Riemann hypothesis along Alpöge's route. The 730-page manuscript in [`Unified_Manuscript/`](Unified_Manuscript/) writes out every step of the argument as conventional mathematics, from the positive-definite prime criterion of Section 2 to the covolume comparison of Section 25. It has no landmines. Section 25 cites, for each hypothesis of the final arithmetic comparison, the result of the manuscript that proves it.

The manuscript has not been peer reviewed, and no human has yet read and understood all of it. It is a good-faith reconstruction of Alpöge's argument, with some changes of organization that make the translation into conventional mathematics manageable. Lean certification of the manuscript is under way. Until that certification and independent human review are complete, readers should treat it as a manuscript under review. The proof is due to Levent Alpöge. The reconstruction builds on Luke Sernau's Lean edition and Michael Rubinstein's exposition for the zeta function.

[Read the manuscript](Unified_Manuscript/RH_Unified_Manuscript.pdf) · [LaTeX source](Unified_Manuscript/source/main.tex) · [Checksums](Unified_Manuscript/SHA256SUMS.txt)

## An Arithmetic Criterion for the Riemann Hypothesis

Paper 1 proves that Hypothesis 6.1 implies the Riemann hypothesis. The hypothesis asks for an upper bound at one shift per mesh point, together with two character estimates for the primes chosen on each window. Lean checks all 13 numbered results, including the existence of the window primes in Proposition 4.2.

[Read Paper 1](Paper_1_Arithmetic_Criterion/Paper_1_Arithmetic_Criterion.pdf) · [LaTeX source](Paper_1_Arithmetic_Criterion/main.tex) · [Lean proof of Theorem 6.2](https://github.com/jimjamzola/JustRH-Lean/blob/a2961ca27047a5af607afc42a85296b28f3496ce/JustRHLean/ArithmeticBound.lean#L309) · [Checks for all 13 results](https://github.com/jimjamzola/JustRH-Lean/blob/a2961ca27047a5af607afc42a85296b28f3496ce/CheckPaper1.lean)

## A human-readable proof: *On Alpöge's Proof of the Riemann Hypothesis*

**Working manuscript, 28 November 2026.** The [`JustRH/`](JustRH/) directory contains *On Alpöge's Proof of the Riemann Hypothesis*, a 79-page readable account of Alpöge's proof for the Riemann zeta function. The manuscript does not prove every step. It states each step it leaves out precisely and marks it as a landmine, a statement that experts would expect to hold but that would take a great deal of specialized work to prove. Lean certification of the manuscript has begun in a separate repository, [JustRH-Lean](https://github.com/jimjamzola/JustRH-Lean). It started with the analytic criterion of Section 2, and the manuscript names the Lean declaration of each statement that has one. Each landmine will enter the final Lean theorem as an explicit hypothesis, and the certification will then discharge the landmines one at a time. Until then the manuscript is conditional on its landmines, and it has not been independently verified.

[Read the manuscript](JustRH/main.pdf) · [LaTeX source](JustRH/main.tex) · [Research status](JustRH/RESEARCH_STATUS.md) · [Supporting documents](JustRH/docs/README.md)

The supporting documents compare the manuscript with Luke Sernau's readable Lean edition, sort the landmines by origin, and collect the research notes the manuscript cites. None of the notes has been independently reviewed. The [`literature/`](literature/) folder records the published theorems the argument uses and which of them have been checked against the primary source. Remark 7.1 of the manuscript records a known node-spacing incompatibility with the source's standard record.

## Reconstruction of the formal proof

The second aim has two working manuscripts. They follow the formal proof closely, record what each part of it does, and trace open steps back to the Lean code. They are longer than the readable proof because they keep the formal proof's own route.

### From Luke Sernau's readable edition (117 pages)

**[Read the manuscript](canonical/main.pdf)** · *The Alpöge–Claude Argument for the Riemann Hypothesis* · Jimmie Adriazola · 117 pages · 26 November 2026. [LaTeX source](canonical/main.tex) · [Bibliography](canonical/references.bib)

This manuscript, in the `canonical/` directory, follows the [readable Lean 4 refactor by Luke Sernau, colleagues at Anthropic, and Claude](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207/grh).

This edition is open for community review. Theorem 1.1 deduces Dirichlet GRH from the signed determinant criterion, and Corollary 7.2 proves the converse. The remaining arithmetic task is to establish all the construction estimates on one datum at each sufficiently large cutoff. Appendix E records those inputs. Proposition 12.3 gives a sufficient precision for the two moment estimates when both hold for the same normalized map. The written reconstruction remains conditional.

### From the original archive (293 pages)

**[Read the manuscript](manuscript/main.pdf)** · [LaTeX source](manuscript/)

The project began with Levent Alpöge and Claude’s original Lean archive, and this manuscript reconstructs it. Section 17.4.3 now follows the original cohomological argument for K1. Section 18.7 traces one family through the estimates to the final deduction and identifies the comparisons and inputs that still need mathematical verification. The correspondence between the manuscript and the archive remains partial.

The reference is the original release, pinned at `40e56bab026552e089d7afcfeff08d2defb9c005`. Its terminal declaration is `riemannHypothesis : RiemannHypothesis`. The passage ledger currently links 60 manuscript passages to Lean declarations. The Lean companion to the November 25 manuscript checks ten deductions locally. Its two archive-dependent files still await a build against the full original environment.

## The argument and its reconstruction

Levent Alpöge released the Lean archive on 20 November 2026. His note credits him with the plan of the proof and Claude with the proposal to use a chain of theta lifts of length about $\sqrt{X}$. The argument extends to Dirichlet $L$-functions. On 21 November the Lean and Mathlib communities certified the formal statement and proof of RH. [Alpöge’s note](https://alpo.ge/remark.pdf) · [Lean community statement](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/)

I began at the Lean declaration `riemannHypothesis` and worked backwards through its dependencies. One mathematical idea can occupy hundreds of declarations. In one part of the argument, I found that 631 Lean theorems reduced to eight propositions. For each proposition, the task is to write the argument, check the hypotheses of any published theorem it uses, and follow each open step back into the archive.

**Manuscript by Jimmie Adriazola, Arizona State University.** I used Claude, GPT and Kimi in the reconstruction and manuscript preparation. I thank SAIR for giving me access to Open Math earlier this month. After I exhausted most of my other compute resources, that access allowed me to complete the final stage of the project.

## Files

| Material | Where to find it |
| --- | --- |
| Complete natural-language proof (730 pages, 20 December 2026) | [PDF](Unified_Manuscript/RH_Unified_Manuscript.pdf) · [LaTeX](Unified_Manuscript/source/main.tex) |
| Human-readable proof (79 pages) | [PDF](JustRH/main.pdf) · [LaTeX](JustRH/main.tex) · [BibTeX](JustRH/references.bib) |
| Lean certification of the human-readable proof | [JustRH-Lean](https://github.com/jimjamzola/JustRH-Lean) |
| Reconstruction from Sernau's readable edition (117 pages) | [PDF](canonical/main.pdf) · [LaTeX](canonical/main.tex) · [BibTeX](canonical/references.bib) |
| Reconstructions from the original archive | [293-page PDF](manuscript/main.pdf) and [source](manuscript/) · [Earlier 66-page manuscript](archive/route-notes/RH_Route_Notes.pdf) and [source](archive/route-notes/RH_Route_Notes.tex) |
| Structure of the argument | [Proof dependency map](docs/PROOF_DEPENDENCY_MAP.md) · [Published theorems](docs/EXTERNAL_THEOREMS.md) |
| JustRH supporting documents | [Lean pinning, landmine triage and research notes](JustRH/docs/README.md) |
| Published theorems checked against their sources | [Literature ledger](literature/README.md) |
| Reconstruction history | [Dated status reports](docs/STATUS.md) · [21 November reconstruction](docs/RECONSTRUCTION_STATUS.md) |
| Verification | [Archive version](docs/SOURCE_MANIFEST.md) · [Audit reports](audit/README.md) · [Passage-to-Lean review materials](review/README.md) · [Replay instructions](review/REPLAY.md) |
| Citation and reuse | [Citation](CITATION.cff) · [License](LICENSE) |

## How to help

Corrections and comments from specialists are very welcome. For the 117-page reconstruction, please identify the section, the first inference in question, and any relevant result in the literature or declaration in the readable refactor. I would especially appreciate checks of the hypotheses and normalizations in Appendix E. The [review materials](review/README.md) collect the November 25 manuscript-to-Lean correspondences and unresolved questions. Please use the [issue tracker](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/new) to report corrections or raise questions.

For the JustRH manuscript, the [research notes](JustRH/docs/README.md) need checking. The [literature ledger](literature/README.md) lists 98 citations whose primary source has not yet been read at the theorem, mostly because it is paywalled, and each audit file there groups them by book or paper, so one reader with library access can settle several at once.

## Additional Resources

### Videos and accessible introductions

- [Álvaro Lozano-Robledo’s RH resource page](https://mathandcobb.org/rh-claims/) — Collected updates, videos, written expositions, and background on RH and its generalizations.

- [Álvaro Lozano-Robledo interviews Robin Zhang](https://www.youtube.com/watch?v=tS8Ro66Zu1I) — A discussion of the Alpöge–Claude argument and its mathematical ideas.

- [Robin Zhang’s preliminary overview](https://www.youtube.com/watch?v=bDtAO5fRuGE) — A presentation on the proposed proof, hosted on Lozano-Robledo’s channel.

- [What is the Riemann Hypothesis?](https://www.youtube.com/watch?v=tCF3XoQFE48) — Lozano-Robledo’s introduction to the statement and motivation.

- [The Riemann Hypothesis, Explained](https://www.youtube.com/watch?v=zlm1aajH6gY), Quanta Magazine's 2021 explainer, in which Alex Kontorovich introduces the hypothesis and its connection to the primes.

- [People are already publishing expositions of the Riemann Hypothesis proof](https://www.youtube.com/watch?v=uwZr120E134), in which Samuel Allen Alexander surveys three expositions of the proof, including this repository.

### Other expositions and proof maps

- [Siniša Slijepčević’s outline of Alpöge’s proof of the generalised Riemann hypothesis](https://hexagonmath.org/abs/2611.00812), a 94-page outline of the formal proof as first released.

- [Robin Zhang’s preliminary note](https://www.ihes.fr/~rzhang/files/GRH%20note.pdf) — An overview of the argument, emphasizing its mathematical sources and historical context.

- [Michael Rubinstein’s reconstruction and verification resources](https://www.math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/) — A working exposition specialized to the Riemann zeta function, with explicit remaining hypotheses, alongside independent Lean verification records.

- [Bartosz Naskręcki’s guide and proof atlas](https://nasqret.github.io/riemann-rev/) — Expository notes, an interactive map of the argument, links to Lean declarations, and a record of verification checks.

### Formal verification and background

- Andrew Sutherland’s verification records for the [original archive](https://math.mit.edu/~drew/grh/) and the [shorter refactor](https://math.mit.edu/~drew/shortgrh/) — Machine-checking results, logs, and reproduction details.

- [Reading guide to the Lean refactor](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/GUIDE.md) — The main objects, intermediate results, and organization of the readable Lean development.

- [“…and the proof is checked in Lean”](https://xenaproject.wordpress.com/2026/11/12/and-the-proof-is-checked-in-lean/) — An explanation of statement fidelity, compilation, axiom checks, and kernel verification.

- [Enrico Bombieri’s description of the Riemann Hypothesis](https://www.claymath.org/wp-content/uploads/2022/05/riemann.pdf) — The Clay Mathematics Institute’s official problem description and mathematical background.

The expository projects above are works in progress. Readers should consult each author's statement of scope and verification status.

## Pictures from the process

I find AI slop and AI-generated images super cringe. Even so, I generated [these pictures](pictures/RH_Process_Pictures.pdf) along the way to help me understand what was even going on during this manic process, so that I could visualize it and keep going. I am sharing them because maybe you will find some amusement in them. They are not part of the mathematics.

## Acknowledgments

- I thank **pnikacevic** for correcting the top-set sampling probabilities and simplifying the window-criterion, primes-in-progressions and hermitian-plane counting arguments. [PR 4](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/4)
- I thank Timothy Wesley Stone for raising the rationality question for the period maps and pointing me to the relevant Lean declarations. [Issue 1](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/1)
- I thank **erythrofr** for proposing a sharper integrated-deficit bound, providing a counterexample to the claimed character-evaluation bijection, and suggesting the multiplicity repair. [Issue 2](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/2) · [Issue 5](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/5)
- I thank **a-ratz** for identifying the original commit to cite, questioning my attribution of V17, and pointing out discrepancies between the declaration names I cited and those in the later community repository. [Issue 3](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/3)
- I thank **D3m0sthene5** for identifying the overlap between identity and nongeneric terms in the earlier manuscript’s pair-bound argument and suggesting the missing identity-degeneracy condition. [Issue 8](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/8)
- I thank **pawlowskialex** for reviewing the historical K1 shortcut and providing conditional Lean checks and extraction instructions for the archive’s torsion and stability results. [PR 9](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/9)
- I thank **Manuel Menéndez-González** (Fundación de Neurociencias / CoResearcher) for sharing external verification artifacts for the original Lean archive and a cross-audit of the reconstruction. [Issue 10](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/10)
- I thank **UnkieYX** for deriving the short-interval ray class estimate, checking further published inputs against the original archive, and tracing Weyl branching through the period factorization. [PR 23](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/23) · [PR 24](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/24) · [PR 25](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/25) · [PR 26](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/26) · [PR 27](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/27)
- I thank **brieuc-dlf** for sharpening the frame-rank estimate and developing the conditional source-index approach to period-map integrality costs. [PR 22](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/22) · [PR 28](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/28)

<details>
<summary>Building the manuscripts</summary>

Build the current working manuscript with TeX Live, Biber, and latexmk.

```sh
cd canonical
latexmk -pdf main.tex
```

For the 293-page manuscript, start at the repository root.

```
cd manuscript
pdflatex main
bibtex main
pdflatex main
pdflatex main
```

It needs a standard TeX Live installation with `mathpazo`, `natbib`, `fancyhdr`, `booktabs`, `longtable` and the `wncyr` fonts.

To build the earlier manuscript, start at the repository root.

```
cd archive/route-notes
pdflatex RH_Route_Notes.tex
pdflatex RH_Route_Notes.tex
pdflatex RH_Route_Notes.tex
```

Its preamble needs `newtx`, the TeX Gyre fonts, `pgfplots`, `natbib`, `fancyhdr`, `booktabs` and `longtable`. No BibTeX run is needed.

</details>

## Earlier announcements

<details>
<summary>Read the updates and corrections from 22–23 November 2026</summary>

> **Status, 23 November 2026, evening. A brief update on the Alpöge RH reconstruction.**
>
> This morning I posted a manuscript and repository status reflecting the result of a global dependency audit: every live internal dependency in the Lean route had been assigned either to a reconstructed mathematical mechanism or to an explicit external boundary. I want to clarify that this was a statement about coverage of the formal route, not a claim that every internal theorem had already been written out as a complete conventional proof.
>
> A referee pass this afternoon pushed the human-proof audit further and found that the list of open statements in the current manuscript is incomplete. The largest newly exposed piece is a $\mathrm{GSp}_4$ argument that had been absorbed into the non-generic cases. The referee also isolated several points that need specialist attention, including `RegDet`, a patching step that moves between different points, and the role of the internal theorem `AdjointLiftingTheorem`. No false statement was identified; the effect of the pass was to make the remaining frontier more precise.
>
> A separate reconciliation of the external boundary also found a substantial number of literature inputs that are used by the route but are not yet represented in the current external-theorem ledger, most of them foundational results in automorphic forms and representation theory. I am therefore treating the present manuscript as a reconstruction in progress rather than a finished conventional proof. The next step is to produce a complete verification map of the remaining internal and external obligations, referee that map, and then work through the resulting finite list systematically.
>
> I am leaving the earlier status material in place so that the chronology of the reconstruction and its corrections remains visible.
>
> **Status, 23 November 2026.** The reconstruction has now reached a 225-page working manuscript, [`manuscript/main.pdf`](manuscript/main.pdf). Reconciling the final dependency audit with the manuscript clarified an important distinction in the status reported here on 22 November. The audit closed the live Lean dependency graph at the level of dependency identification and mathematical packaging. Every live internal dependency had been located, assigned to a reconstructed component, or isolated behind an explicit boundary. The audit did **not** mean that every internal statement on that route had already been written out with a complete conventional proof.
>
> The current manuscript makes that boundary explicit. Its Section 19 lists the internal statements for which a conventional proof is still being reconstructed, together with the published inputs whose exact forms still need source verification. The manuscript therefore does **not yet** constitute a proof of the Riemann hypothesis independent of the Lean development.
>
> I am actively working to complete the original goal of this repository, a human-readable mathematical proof that can be checked from the paper and its cited literature without any appeal to Lean. At the same time I am working to compress the exposition. The increase from 66 pages to 225 pages came from opening the internal packages that the earlier manuscript had summarized and writing out the mathematics they contain.
>
> This is a very large argument, and the reconstruction is developing quickly. Please treat the manuscript as a working document while this process continues. Corrections and specialist scrutiny are extremely welcome.
>
> **Historical status, 22 November 2026.** The statement below gives the conclusion of the final dependency audit as it was understood at that stage. It is kept here unchanged.
>
> **Status, 22 November 2026.** The internal reconstruction phase is complete. A final dependency audit starting from the Lean theorem `riemannHypothesis` finds no unresolved internal mathematical residuals on the live proof route. The exact-edge live subgraph contains 766,788 declarations, including 622,409 theorems. Every live internal mathematical dependency has been reconstructed at the human-proof level, assigned to an already reconstructed package, or transferred to an explicit external theorem boundary. The remaining work is source-fidelity verification of those external inputs and reconciliation of the audit into the human-readable manuscript. Details are in [`STATUS.md`](docs/STATUS.md). The certification report and its tables are in [`audit/final_certification/`](audit/final_certification/), and every report it cites is in [`audit/`](audit/).
>
> This repository does not claim an independent proof of RH by the reconstruction author. The proof being reconstructed is Alpöge's formally verified proof. The manuscript posted here predates the final audit and has not yet been reconciled with it.

### Manuscript status recorded on 23 November 2026

Status as of 23 November 2026. [`STATUS.md`](docs/STATUS.md) gives the details.

The manuscript [`manuscript/main.pdf`](manuscript/main.pdf) proves the Riemann hypothesis from the published theorems it cites and from a finite list of internal statements that it states precisely and does not yet prove. Each such statement appears as a numbered hypothesis at its point of use, and Section 19 collects them with their dependencies. The open internal statements are the following.

- The residual engines of the nondegeneracy of Hecke operators that controls the loss (Section 12).
- The normalization and odd-transfer statements that make the theta lifts a chain datum (Section 11).
- The automorphic inputs for Bessel Poincaré series, namely the kernel expansion, the multiplicity formula, the main-row and loop-row estimates, and the seesaw relation in the theta tower behind the Bessel identity (Section 14).
- The covolume bound with a constant uniform in the level of deep covers, and a few norm and multiplicity statements in the height computation (Section 15).
- The bound for Tate–Shafarevich groups on windows of scales and the congruence bound at the twisted places (Section 17).
- The check that Sections 11 to 17 give the conditions on the chain used in the proof of Theorem A (Section 18).

One finding concerns the strength of these statements. The bound for Tate–Shafarevich groups on windows implies a bound in the direction of Vandiver's conjecture that is stronger than the published bounds of Soulé (1999) and of de la Torre Durán (2026). The Lean development derives it from an automorphy statement for residually reducible Galois representations that lies outside the hypotheses of the published automorphy lifting theorems for residually reducible representations. The manuscript states this step as a hypothesis and does not claim it.

No statement on the route has failed. The Lean development proves each of the statements above, and the Lean and Mathlib communities certified that development on 21 November 2026. The remaining work is to write their proofs as conventional mathematics, to finish the comparison of the cited published theorems with their sources, and to compress the exposition.

## Record of 22 November 2026

The two passages below are the purpose paragraph and the status section of this file as they stood on 22 November 2026. They are kept here unchanged.

The purpose of this repository is to provide a human-readable proof of the Riemann hypothesis. Given how quickly this has all developed, I cannot guarantee that everything in this repository is correct. I am actively working through it and hope that the fact that the manuscript here is currently fewer than 70 pages provides some relief as we collectively process these astonishing results. All priority of the results belongs to Levent and Claude. The architecture of the argument and all of its major mechanisms have been reconstructed, and a final global audit of Alpöge's formal proof has found no unresolved internal residual on the live route. The comparison of the named published theorems with the literature is under way but not finished. The manuscript posted here predates the final audit (see [Current status](#current-status)). I am actively working to clean up the manuscript so that it reads more clearly. My ultimate hope is that this makes the process of human verification easier for the community.

### Current status (22 November 2026)

Status as of 22 November 2026. [`STATUS.md`](docs/STATUS.md) gives the details.

The internal reconstruction phase is complete. The final global audit started from the Lean declaration that proves `riemannHypothesis`, rebuilt the live dependency graph with no depth cap, and gave every live declaration an owner and a status. Its internal residual set is empty. What remains is the source-fidelity check of the external theorem boundary, the reconciliation of the audit into the manuscript, and an independent line-by-line check of the resulting human proof.

The manuscript currently available here predates the final audit and many of the closure and source-fidelity passes before it. A reconciled revision will be prepared in a separate pass. Until then, [`STATUS.md`](docs/STATUS.md) is the current statement, and [`RECONSTRUCTION_STATUS.md`](docs/RECONSTRUCTION_STATUS.md) and [`EXTERNAL_THEOREMS.md`](docs/EXTERNAL_THEOREMS.md) record the state of 21 November 2026.

In more detail.

- **Architecture: reconstructed.** The route is known end to end, from the analytic criterion for zeros through the arithmetic form of Stepanov's method, the divisibility of theta lifts, the slope and covolume estimates and the automorphic and Galois inputs, to the final explicit-formula argument. The dependency order has no cycle.
- **Major mechanisms: reconstructed.** Each major mechanism of the archive has been written in ordinary mathematics (see [`RECONSTRUCTION_STATUS.md`](docs/RECONSTRUCTION_STATUS.md), Section 2).
- **Internal packages: closed at the human-proof boundary.** The seven packages PC-1 to PC-7 listed on 21 November, the small leaves, and the blocks isolated by later passes (D1 to D9, E1 to E5, W1 to W3, the kernel leaves K-a to K-c, and `ramBijective_holds`) have all been closed, PC-1 to PC-7 modulo explicit external inputs where they apply. The final pass also found several under-owned upstream items and closed them. [`STATUS.md`](docs/STATUS.md) lists the blocks.
- **Literature verification: under way, not complete.** A dedicated audit now compares the archive's form of each named published theorem with the theorem in print, including hypotheses and normalizations. Its first pass took 26 high-risk inputs. Two match their published statements exactly, five match after a change of notation, and nine match after short bridge lemmas, which the audit writes out. Nine still have at least one unchecked clause, and for one no published source for the exact required statement has yet been found. The rest of the external boundary has not yet been checked statement for statement. Besides confirmations, the pass found corrections to some attributions and to one hypothesis as stated in an earlier human account, and it raised some interface questions. These findings concern the human account. The archive contains no axioms and its final theorem has no hypotheses, so each of these published statements is also proved inside the archive, and a mismatch with print cannot open a gap in the formal proof. Two external questions raised by that audit have since been settled, the doubling form of the Siegel–Weil formula (R-1, through an explicit bridge) and the integral Hodge–Tate input at $p=2$ (R-2). The largest external region identified by the final audit, the existence and local–global compatibility of Galois representations for regular algebraic polarized cuspidal representations over CM fields (from `Row0b` to `galoisLocalGlobalStrong_recParameter`, cited in the manuscript to Harris–Taylor, Shin, Chenevier–Harris and Caraiani), has not yet had a detailed source-fidelity check. The external boundary as a whole has not been verified.
- **Formal verification: done by the Lean and Mathlib communities.** On 21 November 2026, the Lean and Mathlib communities certified that both the statement and the proof of the Riemann hypothesis in Alpöge's Lean library are correct ([joint statement](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/)). This repository did not build or replay the archive itself. A textual audit of the source (no `axiom`, `sorry`, `admit`, `native_decide`, `opaque` or kernel-disabling option in any of its 175,187 files) is recorded in [`SOURCE_MANIFEST.md`](docs/SOURCE_MANIFEST.md).

</details>
