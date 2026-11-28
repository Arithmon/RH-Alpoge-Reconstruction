# Pinning JustRH to Sernau's Lean edition, second pass

27 November 2026, night. Read against `lsernau/grh-lean`, readable edition `grh/`, commit `72fead102f663d5c7a407964a13dc0cf9d977207` (25 November). The main branch of `leanprover-community/riemann-hypothesis` is based on this commit. JustRH sources are those in `JustRH/` as of the evening of 27 November. Hypothesis numbers refer to that revision, and some have moved since. Check them against the current [`main.pdf`](../main.pdf). Nothing was built or run. Lean paths are relative to `grh/src/`.

The first pass (`Lean_Pinning_Ledger.md`) read Alpöge's original release at `40e56ba`. It stays valid as a reading of that release. This pass replaces it as the target for the manuscript.

## Verdict

1. Sernau's edition already has the shape wanted for the manuscript. A short reduction (`New/Reduction`, 17 files, about 6,200 lines with comments) proves the theorem from four named statements, Theorems A(a), A(b), B and C, and from the existence of the data. Each is one Lean theorem with a docstring in ordinary language.
2. JustRH does not line up with it section by section. JustRH follows the architecture of the original release (windows, two auxiliary primes chosen on each window, one shift, period maps and slopes). Sernau's edition is a rewriting. Its README says it follows the method of the original and proves many steps by other arguments. The matches below are by role.
3. A manuscript whose hypotheses are exactly A(a), A(b), B, C and the existence of the data would have every hypothesis pinned to one certified declaration. Its own proofs would be the criterion, the main inequality and the one-sided bound, which together are short.
4. The cost is that Part II of JustRH would be rebuilt on Sernau's objects (source forms, target forms, the chain of lifts, a twisted lattice with index and covolume). The remaining risk moves to the definitions. A hypothesis is certified only if the manuscript's statement of it transcribes the Lean definitions faithfully.

## The proof in Sernau's edition

| Step | Declaration | Location |
|---|---|---|
| Prime remainder $R_q(x)=\sum_{n\le x}\lambda(n)(1/n-1/x)-\log x/\varphi(q)-c_q$, with $\lambda(n)=\Lambda(n)(1-\chi_K(n))$ on $n\equiv1 \bmod q$ | `New.primeRemainder` | [`New/Reduction/Zeros/PrimeError.lean:65`][rem] |
| One-sided criterion (bound for all large $x$, by Landau's lemma) | `New.LFunction_ne_zero_of_primeRemainder_le` | [`New/Reduction/Zeros/Criterion.lean:37`][crit] |
| Choice of $d$ with no zeros of the twisted $L$-functions in a box | `exists_entireL_quadTwist_ne_zero` | [`Lib/Analytic/QuadraticTwist.lean:796`][qt] |
| Landau's lemma | `IsPolar.landau` | [`Lib/Analytic/Landau.lean:217`][landau] |
| Parameters $q_0$ (a multiple of 18480) and $d$ | `New.Parameters` | [`New/Reduction/Data/FieldsAndPlaces.lean:64`][par] |
| The data at a scale $x$ | `New.Data` | [`New/Reduction/Data/AdmissibleData.lean:77`][data] |
| Data exist at every large integer $x$ | `eventually_exists_data` | [`New/Reduction/Data/Existence.lean:898`][ex] |
| Main amount, total remainder | `Data.mainAmount`, `Data.totalRemainder` | [`New/Reduction/PrimeSums.lean:62`][main], [`:73`][remdef] |
| Total remainder in terms of $R_{q_0}$ | `Data.totalRemainder_eq` | [`New/Reduction/PrimeSums.lean:177`][remeq] |
| Twisted lattice, index, covolume | `TwistedLattice`, `IndexLe`, `CovolumeLe` | [`New/Reduction/Lattices/TwistedLattice.lean:109`][tl], [`:159`][idx], [`:275`][cov] |
| Height of a family over all places | `HeightLe` | [`New/Reduction/Lattices/Heights.lean:41`][ht] |
| **Theorem A(a)**, short forms | `Data.span_short_integralRamified_eq_top` | [`New/Reduction/ShortAndEnough.lean:254`][Aa] |
| **Theorem A(b)**, small index | `Data.indexLe_normalizedPoincare` | [`New/Reduction/ShortAndEnough.lean:373`][Ab] |
| **Theorem B**, enough forms | `Data.enough_forms` | [`New/Reduction/ShortAndEnough.lean:448`][B] |
| **Theorem C**, integral forms are long | `Data.integral_forms_long` | [`New/Determinant/Twist/LongForms.lean:214`][C] |
| Hadamard's bound for the covolume | `TwistedLattice.covolumeLe_of_normSqAt_le` | [`New/Reduction/Lattices/TwistedLattice.lean:317`][had] |
| **Main inequality** $m\cdot\mathrm{rem}\le f\,a\log^5 b$ | `star_inequality` | [`New/Reduction/MainInequality.lean:87`][star] |
| Bound for $R_{q_0}(x)$ from the main inequality | `Data.primeRemainder_le` | [`New/Reduction/OneSidedBound.lean:33`][prl] |
| Prime number theorem for the remainder at $x_1$ | `eventually_abs_primeRemainder_le` | [`New/Reduction/Zeros/PrimeNumberTheorem.lean:217`][pnt] |
| One-sided bound $R_{q_0}(y)\le y^{-1/2+\varepsilon}$ | `eventually_primeRemainder_le_rpow` | [`New/Reduction/OneSidedBound.lean:200`][osb] |
| Half-plane theorem | `grh` | [`New/Reduction/OneSidedBound.lean:239`][grh] |

Inside the three theorems, the steps named in `GUIDE.md` and `INDEX.md`:

| Under | Step | Declaration | Location |
|---|---|---|---|
| A | Divisibility of the composite lift at each prime | `exists_err_gaugeLe_compositeLift` | [`New/UpperBound/Divisibility/LocalDivisibility.lean:494`][div] |
| A | Archimedean size of the composite lift | `weylNormSq_compositeLift_le` | [`New/UpperBound/Size/ArchimedeanSize.lean:436`][size] |
| A | Short source forms span | `span_isShort_ramifiedSourceForms_eq_top` | [`New/UpperBound/Size/ShortColumns.lean:1002`][short] |
| A | Seesaw identity | `seesaw_identity` | [`New/UpperBound/Seesaw/SeesawIdentity.lean:624`][ss] |
| B | Translates of the Poincaré map are spread (second moment) | `isSpread_goodPoincare` | [`New/Spanning/SecondMoment/SpanningTheorem.lean:339`][spread] |
| C | A twist for each prime (product formula for a Gram determinant) | `TwistedLattice.covolume_add_index_nonneg` | [`New/Reduction/Lattices/TwistedLattice.lean:477`][tw] |
| C | Auxiliary forms complete a family to a basis | `exists_span_isAuxiliaryForm_eq_top` | [`New/Determinant/Twist/LongForms.lean:59`][aux] |
| C | The lifts are injective on the target | `injective_lift_targetLattice` | [`New/Reduction/IntegralTargetForms.lean:113`][inj] |
| C | Regular families of twists exist | `exists_isRegularFamily` | [`New/Congruences/FitTwistsExist.lean:517`][reg] |
| C | The cost of one lift | `heightLe_liftDeterminant_ratio` | [`New/OneLift/LiftVolumeHeight.lean:729`][cost] |
| C | Exchange identity (Siegel–Weil type) | `Exchange.exchange_identity` | [`New/Determinant/Exchange/TheoremForPartners.lean:1051`][exch] |
| C | Odd classes over cyclotomic fields (Mazur–Wiles) | `exists_length_shaOdd_le` | [`Lib/Cyclotomic/OddSha.lean:645`][sha] |

Where the length is, in lines with comments: `New/Reduction` 6,153; `New/Derivatives` 12,391 and `New/UpperBound` 35,318 (Theorem A); `New/Spanning` 59,251 and `New/Appendix` 4,979 (Theorem B); `New/Determinant` 21,707, `New/OneLift` 17,323 and `New/Congruences` 34,811 (Theorem C); `Lib` 285,088 (results classed as known).

## JustRH against Sernau's edition

Matches are by role, from file heads, docstrings and the glossary of `GUIDE.md`. No JustRH statement was checked against a Lean statement term by term.

| JustRH | Content | Counterpart in Sernau's edition | Remark |
|---|---|---|---|
| §2, Theorem 2.4 | zero-free half-plane from a bound for $G$ on windows $Y\le x\le Y^{\lambda}$ | `LFunction_ne_zero_of_primeRemainder_le` | Different statement. Sernau bounds $R_{q_0}$ for all large $x$, on $n\equiv1 \bmod q_0$ with weights $1-\chi_K$. Theorem 2.4 is proved in JustRH and stays true. The route to RH would not use it |
| §4, Proposition 4.2 | primes $q,d$ on each window, three quadratic sums small | inside the criterion, `exists_entireL_quadTwist_ne_zero` | $q_0$ and $d$ are fixed before $x$. One quadratic field $K=\mathbb Q(\sqrt{-d})$. The twisted zeros are removed by the choice of $d$ and Landau's lemma |
| §5, weights $T$, $T_2$, shift $u_0$ | which places are thick | $a$-places and $b$-places of `Data` (a sparse set) | The prime sums are summed over all $a$-places. A shift is not selected |
| §3, §6 (Hypothesis 6.1), §18 (Hypothesis 18.3, Theorem 18.4) | accounting, one-shift bound, selection, assembly | `star_inequality`, `Data.primeRemainder_le`, `eventually_exists_data` | Data exist at every large integer $x$. A mesh and a selection hypothesis are not needed |
| §7, chain of lifts, nodes, node gap $h_0$ | the objects | `D.Θ`, `D.lowerChain`, `D.compositeLift`, weights $\kappa_j=\kappa+(j+\tfrac12)\Delta$ with $\Delta=2r^8$ | The gap is defined from the rank $r$ in the data (`D.gap`). The question of Remark 7.1 does not arise |
| 8.3, 10.1, 10.3, 11.3 | integrality of the inert kernel, jets, one coefficient model | `New/Derivatives`, then `exists_err_gaugeLe_compositeLift` | Under Theorem A |
| 10.6, 12.3, 12.6 | endpoint inclusions, Hecke layers, loss | `New/UpperBound/Divisibility/MarkOperator`, `New/UpperBound/ElementaryDivisors`, the colength clause of `exists_err_gaugeLe_compositeLift` | Under Theorem A(b) |
| 16.1, 16.4 | finite corrections | `New/UpperBound/Divisibility/ValuationAtLevel` (the level prime $N$) | Under Theorem A. Match is tentative |
| 13.1 | period maps defined over $F$, integral, height at most $h_u$ | Theorem A(a) and A(b) | Sizes are bounded at every conjugate, integrality at every $\iota:\mathbb C\simeq\overline{\mathbb Q}_\ell$ |
| 14.2 | theta seesaw transfer | `seesaw_identity` | Under Theorem A |
| 13.5, 14.5 | period frame, Bessel estimates, multiplicities | `isSpread_goodPoincare`, Theorem B | The words $u$ of JustRH may correspond to the translates $s\in\bar G$. Not checked |
| 15.1, 15.5 | height norms, target slope, base lattices | Theorem C | The lower bound is for covolume plus twice the index of a family, by the product formula. JustRH uses slopes of a target lattice |
| 15.3 | unitary mass formula | `Lib/SiegelWeil/OneVector/SiegelClassSum` (Gan–Hanke–Yu) | Where it enters was not traced |
| §17 (17.2, 17.3, 17.5, 17.9, 17.16, 17.18) | twisted defect, Selmer lengths, generator primes | `exists_isRegularFamily`, `heightLe_liftDeterminant_ratio`, `New/Congruences` | Sernau chooses one twist for each prime, with modulus prime to it. A Selmer sum over a window does not appear |

## Differences that matter for the manuscript

- **No windows.** The bound holds for all large $x$, and the criterion is Landau's lemma. Sections 2 and 4 of JustRH solve a harder problem than this route needs.
- **Fixed auxiliary data.** $q_0$ and $d$ do not grow with $x$. The field is $E=K(\zeta_{q_1})$ with $q_1/q_0$ growing.
- **No selection.** There is no mesh, no chosen shift and no hypothesis like 18.3.
- **Zeta is not a shorter case here.** `grh` at modulus $q=1$ takes $q_0=18480$ and $d\equiv9239 \bmod 18480$, and runs the same argument. The Riemann hypothesis comes from the principal character modulo 18480.
- **The twisted term** is handled by a twist for each prime inside Theorem C.

## Proposal

Take as Theorem A of the manuscript the statement that A(a), A(b), B, C and the existence of the data imply the Riemann hypothesis. The manuscript proves the criterion, the identity for the total remainder, the main inequality and the one-sided bound in full. These are `New/Reduction/Zeros`, `PrimeSums`, `MainInequality` and `OneSidedBound`. It states the four theorems in ordinary mathematics after defining the data, the source and target forms, the chain of lifts, index and covolume. Each hypothesis then names one certified declaration, and Sections 8 to 17 become sketches or full proofs of those four theorems, written at any pace.

## Limits

- Text reading at one commit. No build, no kernel replay, no axiom listing by this project. The README of the edition reports that Comparator and three independent checkers accept the five final theorems. The 21 November joint statement certified the original release. Whether it was extended to this edition was not checked.
- The README says that no mathematician has read the edition through.
- `REFERENCES.md` says that 66 of 228 checked citations were compared with their sources and confirmed, and that the citations of 122 other files were not checked. "Classed as known" in `Lib` is a working classification by the authors.
- The four theorems are statements about `Data P`, a structure with many fields, and several objects are defined by choice. Writing them faithfully in ordinary mathematics is real work.
- A reported 1,200-page deformalization of this edition by Naskręcki (26 November) was not examined.

[rem]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Zeros/PrimeError.lean#L65-L66
[crit]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Zeros/Criterion.lean#L37-L42
[qt]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/Lib/Analytic/QuadraticTwist.lean#L796
[landau]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/Lib/Analytic/Landau.lean#L217
[par]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Data/FieldsAndPlaces.lean#L64
[data]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Data/AdmissibleData.lean#L77
[ex]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Data/Existence.lean#L898
[main]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/PrimeSums.lean#L62
[remdef]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/PrimeSums.lean#L73
[remeq]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/PrimeSums.lean#L177-L180
[tl]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Lattices/TwistedLattice.lean#L109
[idx]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Lattices/TwistedLattice.lean#L159
[cov]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Lattices/TwistedLattice.lean#L275
[had]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Lattices/TwistedLattice.lean#L317
[tw]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Lattices/TwistedLattice.lean#L477-L488
[ht]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Lattices/Heights.lean#L41
[Aa]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/ShortAndEnough.lean#L254-L257
[Ab]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/ShortAndEnough.lean#L373-L375
[B]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/ShortAndEnough.lean#L448-L453
[C]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Determinant/Twist/LongForms.lean#L214-L217
[star]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/MainInequality.lean#L87-L88
[prl]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/OneSidedBound.lean#L33-L35
[pnt]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/Zeros/PrimeNumberTheorem.lean#L217
[osb]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/OneSidedBound.lean#L200-L202
[grh]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/OneSidedBound.lean#L239
[div]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/UpperBound/Divisibility/LocalDivisibility.lean#L494
[size]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/UpperBound/Size/ArchimedeanSize.lean#L436
[short]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/UpperBound/Size/ShortColumns.lean#L1002
[ss]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/UpperBound/Seesaw/SeesawIdentity.lean#L624
[spread]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Spanning/SecondMoment/SpanningTheorem.lean#L339
[aux]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Determinant/Twist/LongForms.lean#L59
[inj]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Reduction/IntegralTargetForms.lean#L113
[reg]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Congruences/FitTwistsExist.lean#L517
[cost]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/OneLift/LiftVolumeHeight.lean#L729
[exch]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/New/Determinant/Exchange/TheoremForPartners.lean#L1051
[sha]: https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh/src/Lib/Cyclotomic/OddSha.lean#L645
