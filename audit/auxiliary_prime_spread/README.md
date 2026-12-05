# Auxiliary-prime spread in JustRH

This calculation applies to the words of one datum at one mesh point and
one shift in JustRH (§§7 and 15). It uses the two endpoints of the prime
interval in Proposition `prop:height-prime` (v), which is conditional on
the cited short-interval input (C9). The comparison applies to any choice
of primes in these intervals, including repeated primes. A singleton word
set has spread zero.

## Explicit comparison

For the actual dominant integral weight, the positive root factor is
`lambda_i^(0) - lambda_j^(0) + j - i = u_i - u_j`. The Weyl dimension is
therefore `V(u) / prod_(i<j)(j-i)`, where `V(u) = prod_(i<j)(u_i-u_j)`.
For example, the zero highest weight has dimension one even though its
unshifted Vandermonde vanishes.

- Adjacent interior gaps lie in `[1, 8 Delta)` because all gaps are
  positive integers and the nodes are spaced by `4 Delta`. There are
  `max(k-3, 0)` such pairs.
- At interior distance `d >= 2`, gaps lie strictly between
  `4 Delta (d-1)` and `4 Delta (d+1)`. With `max(k-2-d, 0)` pairs at each
  distance, the sum of the logarithmic ratio bounds is at most
  `2k(1 + log k)`, by `log(1+t) <= t` and the integral bound for the
  harmonic sum.
- The `2k-3` pairs touching an endpoint include `(1,k)` once. The top
  endpoints agree between words. Elsewhere the first coordinate moves by
  at most `4k Delta` and the last is fixed. Each interior coordinate
  moves by at most `4 Delta`. Thus the change of any endpoint gap is at
  most `8k Delta` and its smaller value is at least one. Its ratio in
  either direction is at most `1 + 8k Delta`, even for arbitrarily large
  common top endpoints. At `k=2` this is the only pair. At `k=4` the
  nonadjacent interior sum is empty.

Consequently `|log(V(u)/V(u'))| <= k B(k,Delta)`, where

```text
B(k,Delta) = log(8 Delta) + 2(1 + log k) + 2 log(1 + 8k Delta).
```

Since `1 + 8k Delta <= 9k Delta`, the right side defining `B` is at most
`log 8 + 2 + 2 log 9 + 4 log k + 3 log Delta`, hence at most
`10(1 + log k + log Delta)`.

By `prop:height-prime` (iii), `D^*` uses the common row parameters, fixed
nodes and row level. The column mass depends only on the field and rank.
The two fixed level primes supply `I_Pi` in (vi). The additional factor
`(T_u^k-1)^f` belongs to the full column dimension `n_u` in (vi) and is
word-dependent. The retained rank `d_u = rk N_u` from §§12–14 enters the
slope average. The scale `X_u` uses `d_u^*` as defined in §15. Consequently

```text
log X_u - log X_u' = -(1/(fk)) sum_rho log(V(u_rho)/V(u'_rho)).
```

The mass formula's evaluation is immaterial to this identity. There are
`f` embeddings, so the absolute value is at most `B(k,Delta)`.
`Gamma_0 = exp(C_Gamma m^5 f L)` is also common. The logarithmic
displacements above the lower endpoints lie in `(0, log(1+1/(fk))]`.
Their difference has absolute value at most the length of that interval.
Thus the prime spread is at most `B(k,Delta) + log(1+1/(fk))`. For
`x >= 1`, the arithmetic ranks give `k >= xm >= x`. Since `k >= 2`
and `Delta <= x^c_Delta`, one admissible coefficient of `log k` is
`11 + 10/log 2 + 10 c_Delta`. The bound is uniform in the remaining
common data, in the chosen shift, and in the size of the finite word set.

Without interlacing the distance-dependent lower gap bound can fail
even for a strictly decreasing word. If top endpoints are chosen
separately, their displacement can be arbitrarily large. If `Delta`
grows faster than polynomially, `log Delta` can no longer be bounded
by a fixed multiple of `log k` in the prescribed polynomial rank range.
Already at rank four a single adjacent factor can change from `1` to
`4 Delta` with the other factors comparable. If the upper interval
endpoint is dropped, an arbitrarily large multiplicative displacement
is consistent with the lower endpoint. In each case the indicated
estimate uses precisely the missing restriction.

## Earlier arguments and the pinned archive

Jimmie Adriazola's longer reconstruction, §15.6, already uses
distance-dependent Vandermonde factors and a harmonic sum in
`r4:R4:vand` and `r4:R4:weyl` for the *row-to-column* comparison.
The prime interval is in `r4:R4:Tu`, following `r4:R4:A6`. The
*column-to-column* prime spread is the last clause of (K7) and is an
input to `a8:prop:record` (vii). The base slopes occur separately in
(K8). The literature note on Thorner–Zaman accounts for the (C9)
short-interval input. [Long §15](../../manuscript/sec15_heights.tex),
[long §18](../../manuscript/sec18_assembly.tex),
[short-interval literature note](../../literature/S6-02-shortnorm.md).

In the Alpöge–Claude archive at `40e56bab026552e089d7afcfeff08d2defb9c005`,
the following declarations give the corresponding result for its family.

- `Formalism.BasicNotions.ColumnsAtT.Xu` and `.Tstar` define the centre.
  `Formalism.BasicNotions.D7.T_win` supplies both interval inequalities
  on the record, with a weak lower endpoint. `D7.GamP_eq` and
  `D7.Dstar_eq` supply the common factors. The last clause of
  `Formalism.MainNotions.ShortIntervalPrimes.division_rows_rational_lattice`
  states the corresponding prime-existence input for the two `GofA`
  primes and a positive centre with the indicated lower bound on its
  logarithm. [Centre](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/DataKernels.lean#L157-L159),
  [record](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/RhoDetPrimeEqMuTildeMulChiPow.lean#L153-L160),
  [prime-existence statement](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/ShortIntervalPrimes.lean#L315-L332).
- In `Formalism.MainNotions.StandardLattice`, `duStarU` is the mass,
  fixed level index and product of column dimensions. Its relation to
  the data of the record is `factDuStar_fam`, with `factDstar_fam` for the
  target. `vandermonde_variation_holds` proves the column and log-centre
  comparison from `DataA` on those records. It uses stronger gap and
  displacement inequalities in `log_vandermonde_variation_of_separated`
  and also cancels the common factors. [Dimension formula](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/GeneralLinearActions/GapAtLeast.lean#L82-L99),
  [record identities](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/StandardLattice.lean#L652-L661),
  [variation proof](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/GlobalRankLatticeProofs/LogVandermondeVariationGeneric.lean#L307).
- `Formalism.MainNotions.GlobalTheoryTheory.count_at_of` gives
  `Lnk.Count_at` with coefficient `max C 0 + 2` from the counting and
  Vandermonde bounds, `DataB`, the two dimension identities and the
  bound on `log GamP/(fk)`. Its last clause is the pairwise prime
  spread, proved from `T_win` and `GamP_eq`. `countF_fam` gives
  `Lnk.CountF` from `PartFiveFamilyBounds Fm`. The family quantifier
  is one constant and one threshold for all later scales and all
  family indices, with pairs of words compared only within each record.
  This supplies the role of `Count5` identified in passage ledger P50.
  [Record theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/JointsL.lean#L20-L25),
  [family theorem](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/JointsL.lean#L1152-L1155),
  [family quantifier](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/QuadraticLogDerivCongr.lean#L252).

The matching order and proof structure are already present in the
archive. The JustRH proof follows directly from its printed weights and
intervals. A comparison of the two constructed families, including the
node-spacing issue in JustRH §7, belongs to the separate source
correspondence work in issue #38.

## Exact controls

`python3 audit/auxiliary_prime_spread/check_examples.py` passed under
Python 3.14.4. The script tests 1,082,696 configurations in 24 suites,
using ranks 2, 4, 6 and 8 and spacings 1 and 2. Interior choices are
exhaustive. The two extreme first coordinates suffice away from the
tops by monotonicity. Two fixed pairs of endpoints test top geometry
at modest and very large sizes. The controls compare individual gaps,
Weyl factors and the extremal Vandermonde ratio by exact arithmetic.
Nine powered interval comparisons over synthetic dimensions check the
single interval allowance. Additional controls include a singleton,
separate changes to `D^*`, `I_Pi` and `Gamma_0`, and three boundary
scales for fixed-margin absorption. The asymptotic estimates are
proved by the inequalities above.

The source inspection used the passage ledger, source-name review and
the archive texts. Ten inspected files were compared byte for byte with
`git show` at the pinned archive revision. Prepared with OpenAI Codex
assistance. Verification used conventional proofs, exact calculations
and textual source inspection. Lean execution and independent review
remain outstanding for this contribution.
