# Derive the period filtration bound from adelic operator heights

Local audit of JustRH §§13–18, 29 December 2026.

| Question | Verdict |
|---|---|
| Can one recover the mean estimate with a different arithmetic premise? | **Yes, conditionally.** At each word it suffices that the independently defined analytic row map lie in the complex span of rational maps of doubled adelic height at most $h_u$. The original mean error, spread and cutoff work unchanged. |
| Does this give the printed filtered rows? | **Open.** The native identity passes the one-generator test on native data. The printed seed, row and type comparison and uniform transported budget are missing. |
| Does it prove Hypothesis 13.1? | **Open.** The prescribed terminal evaluation must still descend, take integral values and satisfy its guarded height bound. Even existence of an integral scalar representative can fail at the generic budget. |

[Proof and comparison of costs](filtration.md) · [Native and literal
tests](transport.md) · [Source and consumer table](dependencies.tsv) ·
[Exact controls](negative_controls.md).

The arithmetic input uses the operator-height
principle in [Bost–Chen §2.6](https://arxiv.org/pdf/1203.0216v1#page=32).
[Paper 2](../../Paper_2_Automorphic_Periods/Paper_2_Automorphic_Periods.pdf#page=22),
Lemma 4.1 and Proposition 4.2, already gives the integral route.
The application here is to the generic subspaces of the original
lattices, allowing multiple generators and one common-relation test.
The [§18 proof](../../JustRH/sec18_assembly.tex#L35-L77) can use the
resulting mean inequality directly. Its separate endpoint and height
inputs remain. The printed Theorem A still lists 13.1 explicitly.

## Source key

* **J** is [upstream main](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/tree/9375e884db999a1a31bc5d62e5597124d13d9179)
  at `9375e884db999a1a31bc5d62e5597124d13d9179`, the inspection
  baseline, starting HEAD and merge base. The fetched Arithmon main
  was `ece067b7b686bf41c37d85db90d1317f2b287ecb`.
  [#16](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/16)
  and [#38](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/38)
  remain open. Merged #28 and #50 concern source costs and integration,
  #44–46 transport and descent, #51 ranks, #54 the Unified comparison.
  [#43](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/43)
  concerns theta normalization. Merged #53 and #55 address the even-rank
  kernels, without evaluating the terminal pairing. Open
  [#52](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/52)
  optimizes the threshold center in Paper 2. Here the center stays fixed.
* **A** is the [original archive](https://github.com/leanprover-community/riemann-hypothesis/tree/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism)
  at `40e56bab026552e089d7afcfeff08d2defb9c005`, paths relative
  to `src/Formalism`. Checked the local Git commit, source tree
  `b41b516b1f7baee4d83ced235ecc71fd43c97695` and cited files against
  the pinned blobs.
* **16** and **38** are the [#16 archive](https://github.com/user-attachments/files/35918169/BK-NU-CC-issue16.zip)
  (inside its top directory) and [#38 package](https://github.com/user-attachments/files/35897980/3-JustRH-package.zip).
  Download hashes match [the earlier audit](../period_map_correspondence/period_map_descent.md#synthetic-controls-and-replay).
  The supplied NativeComposite and FamilyDictionaryJoin companion replay
  receipts record exit zero. The #38 conditional-period-mean receipt
  records a successful conditional check. These are third-party records.
  No original archive build or kernel replay was performed here.

**Local question for #38.** With the §14 seeds, projected rows and
retained types fixed independently, which formula expresses the
normalized Petersson pairing on every basis tensor with a scalar
multiple of `besS` after the common row isometry and the word's column
isometry in `BesselId`?

## Replay

From the repository root with Python 3.14.4 and a prebuilt Lean 4.33.1
environment (Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`)
on `LEAN_PATH`, run

~~~sh
set -eo pipefail
d=audit/adelic_period_filtration
python3 -I "$d/scripts/adelic_period_pilot.py" | diff -u "$d/result.txt" -
lean -j 1 "$d/PeriodSpan.lean"
~~~

The [Lean file](PeriodSpan.lean) checks only the common-kernel criterion
and closure of a filtered inclusion under linear span. Its axiom
prints give `propext, Classical.choice, Quot.sound` for the first and
`propext, Quot.sound` for the second. The arithmetic, integration
and native application are paper arguments.
