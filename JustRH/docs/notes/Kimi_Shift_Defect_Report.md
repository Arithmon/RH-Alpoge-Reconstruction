> Research report written by Kimi on 27 November 2026 and cited in the manuscript as `[kimi-defect]`. It is reproduced unedited. Its internal checks (the ledger gate and the adversarial review it mentions) were run by Kimi and have not been independently reviewed.

# Shift dependence of the twisted-place defect and direct trim reduction

**Verdict: NO SUPPLIED SHIFT INVARIANCE; CONDITIONAL ONE-POINT TRIM THEOREM.**
At one selected balanced point, with all listed trim/rank/scale assumptions,
`CutD.Good` plus a trimmed quotient bound implies
`Eta_j ≤ (C_cut+CΓ)D0 x^(max(r,1)eps)(B0+Nc)`.
The first missing invariance comparison is `RecExP`/`ObjCP`; a scale-coherent
trimmed `(CD_r)` or untrimmed `(Den_r)` estimate remains open. No mesh-uniform or
RH result is established.

**Ledger gate:** `PROVED #12. The argument was checked by: model.`
The independent adversarial review confirms the trim and non-invariance statements.
Its identified downstream `D0` cancellation and generator-prime presentation repairs
have been incorporated below. Standalone Lean checks cover scalar coefficient and
finite absorption only; no pinned repository replay was performed.

# Shift dependence of the twisted-place defect and direct trim reduction

## Verdict

**No shift-invariance theorem is supplied for the actual balanced family; a conditional direct trim theorem is proved.** The first missing comparison is the local Hecke transport between points produced independently for different shifts by `RecExP`/`ObjCP`. On one selected point, however, no invariance is needed: with a supplied `CutD.Good` trim and the standard local multiplicity/rank data, a bound on the trimmed projection quotients, together with the logarithmic trim charge, controls the original twisted-place defect. The precise remaining input is a scale-coherent trimmed or untrimmed common-denominator bound; neither was constructed here.

This is a conventional source-level proof and audit at Lean `40e56bab026552e089d7afcfeff08d2defb9c005` and manuscript `b50dae1aa964142b04c11f791812ca7d4962e133` (297 pages), using the same six-page note as before. The fixed scale and `R.o=1` target are in force, along with Step 1's old hypotheses. No repository was edited or replayed. Standalone scalar Lean files are explicitly separated below. There is no counterexample, new chain record, mesh uniformity, or RH result.

## 1. Shift and indices, exact statement

The genuine shift is `p.D.host.u0 : p.D.R.A`. `setUnipotentTranslate H a` takes `a : ℕ` and replaces it by `R.ofNat a` (`SetUnipotentTranslate.lean:475`). `hostAt` takes its shift directly in `R.A` and additionally extends `levelPrimes` by a supplied finite set (`FewBadPrimes.lean:99-106`). Do not confuse this with auxiliary words `u : D.what₂.Word` with auxiliary primes, lift `1≤j≤R.m`, or local place/component indices `w,i`.

On one selected balanced point `(D,L)` at the fixed scale, define
```
Eta_j := etaSum L j = Σ_{w∈Tw} lwP w * ramIdx w * etaJ j w,
```
with `Tw = L.supp.filter (muAt w ≠ mu0)` (`GlobalTheoremInputs.lean:36-38`). These sums use the selected `D,L`, and `etaSum` has no independent shift argument. Denote `d^0_j = L.dZ0 j` and `D0` the base-row rank. `B0=fmbx^ε` and `Nc=N2kbx^(2ε)/n²` are the previous budget terms.

## 2. What the balanced kit does not identify

`kitS` independently performs dependent choice for every shift (`KitS.lean:49-55`). `Pt.From` identifies ranks, top images, literal `T2`, weights/nodes, certain host data and `toHostAx`, but not `D.what₂`, `D.nd`, Hecke algebra, good/bad eigensets, `etaLoc`, or integral form lattices (`ThinScalesIffHostBound.lean:160-167`). `Pt.Same` similarly omits them (`DisjointExceptional.lean:38-48`). Its `etaSz` is not `etaJ`.

The standard producer is already noncoherent in this sense at `RecExP` (`ValidForConstructedPointClassesEventuallyWorking.lean:190-200`): at each `Lv` it chooses `D,Y` with `Over`, and `Stages.toD7` assembles independent `W` and `N` stages (`AssembleLattice.lean:165-197`). The consumed interface `ObjCP` (`:204-210`) then states per-shift existence of a point with `Pt.From`, with no compatibility. `hostAt` can alter level primes as well as the shift. Thus invariance is not merely hidden in `FamP`.

At an individual local component, `DataN.lean:55-119` specifies a DVR `O`, Hecke subalgebra `T`, integral module `Mt`, Hecke action and eigensystem index type. `MtIn`, `eigSum`, `MtUp`, `MtLow`, and `etaLoc` (`DataN.lean:205-220`) are
```
MtIn = image(Mt)
MtUp = V_Zgood ∩ (MtIn + V_Zgood^c)
MtLow = MtIn ∩ V_Zgood
etaLoc = lenUnit_l(MtUp / comap(MtLow)),
```
whose normalized module length captures exactly the projection quotient, with no factor 2. `etaJ_tie` sums local `etaLoc` values over `nd.locs j w` (`RhoDetPrimeEqMuTildeMulChiPow.lean:283`), and `etaSum` then inserts the ramification weights. Local projection details coincide textually with manuscript Definition 17.1 (`sec17_twisted.tex:11-19`), not by a newly replayed pinned proof.

Consequently two shift points have no supplied comparison of these objects. A claimed invariance needs, at minimum:
* place/type equivalences preserving twisted types, support, valuations and ramification weights;
* semilinear DVR/Hecke-algebra/module equivalences preserving `act`, `Zgood`, `MtIn`, both eigenspace sums, and `locs`;
* compatible form-space isometries identifying integral lattices and automorphic good-set realizations (including `naut`), with ranks `d^0_j` and `D0` identified.

Those maps descend to quotient isomorphisms, preserve lengths and would give liftwise invariance. None is supplied by `Pt.From`/`Pt.Same` or the balanced selection. This is a missing comparison, not evidence of failure. The first exact missing interface is `ObjCP` above, already `RecExP` in the standard chain.

## 3. The conditional direct trim theorem at one selected point

Instead of transporting any bound between shifts, fix one `p` and prove a local estimate for every `j` there.

Let `c : CutD D` satisfy `c.Good`, and assume the usual `MultLe L` and `TwistedPlaces.adm3 L`, so that the local eigenspace multiplicity is bounded by `d^0_j`. Define `η^(c)(w)` and the trimmed weighted sum `T_j(c)` on the original twisted support. Suppose also `d^0_j≤D0`.

At `IsHeckeGaloisIff.lean:31-55`, `eta_le` bounds an original local defect by its trimmed value plus the group-cardinality valuation times multiplicities. `etaJ_le` (`:73-115`) sums this, and discarded components vanish by `eta_zero` (`:57-71`). `etaSum_le_add` (`EvPowLeExp.lean:47-57`) gives the weighted sum without any `Summable (vvTerm D)` premise:
```
Eta_j ≤ T_j(c) + d^0_j log A,    A := restRowsFiniteGroupCard > 0.
```
The eigenspace multiplicity comparison uses `MultLe` (`BoundAtTwoThreeFamily.lean:87-89`, proved by `GoodPointMultiplicityLeRankProof.lean:46-65,70-113`), and `adm3` gives `zeroSpaceRankAtPlace=d^0_j` (`TwistedPlaces.lean:138-142`). The trim cost matches manuscript Proposition 17.34 (`sec17_twisted.tex:564-581`), but uses no Selmer estimate.

Now assume the usual scale conditions
```
log A ≤ CΓ x^CΓ Lε,    x^CΓ ≤ b=e^(Lε),
Lε=x^ε≥1, f,m≥1, Nc≥0,
```
where `CΓ` uses the same letter for the polynomial parameter constant. `log A ≤ CΓ fmbLε² = CΓ x^ε B0`. Suppose the **trimmed weighted defects** obey, for every `j`,
```
T_j(c) ≤ C_cut d^0_j x^(rε)(B0+Nc),           (CD_r)
```
with `C_cut,CΓ,r≥0` independent of `j`. Put `q=max(r,1)`. Then
```
Eta_j ≤ (C_cut+CΓ) d^0_j x^(qε)(B0+Nc)
       ≤ (C_cut+CΓ) D0 x^(qε)(B0+Nc).           (TrimDL)
```
This is the direct trim theorem. A vanishing trimmed projection quotient gives `C_cut=0`, leaving only the logarithmic trim charge. No Selmer finiteness, summability, (F2)/(F3), or Fitting/Ribet bound is used in this deduction. `ev_pow_le_exp` supplies eventual `x^CΓ≤b` at fixed ε, but an isolated-scale proof must retain that scale bound explicitly.

For `r<1`, use `x^(rε)≤x^ε`; at `r=1` this is the `DIVinN_at` shape, and only the inequality `d^0_j≤D0` is used. In particular it does not require the `Summable (vvTerm D)`, `L.dZ0 j = D.what₂.D0`, or `(log x)²≤x^ε` premises of `divinN_of_hypV`. For `1<r≤2`, replace the target-slope/(A4) exponent by `rε`, use `e_D=r`, and weaken later to 2, retaining `C=5`. More generally enlarge `e_D`, with final exponent `(e_D+e_L+3)ε`; old DIVinN with exponent 1 is not silently reused.

### Scalar Lean check

`DirectTrimCoefficient.lean` formalizes exactly this scalar coefficient and max-exponent absorption. It also proves a positive-denominator finite-scale absorption for any finite family. The file was independently elaborated, exit 0, and reports only `propext, Classical.choice, Quot.sound` for both declarations. It contains no Hecke object or pinned repository import.

## 4. The precise open denominator inequality

The trimmed input (CD_r) was not obtained with a scale-coherent constant on the actual family. On the untrimmed lattice, **at non-generator primes**, choose `M_{j,w}≥0` with
```
etaLoc_i ≤ M_{j,w} Σ_{π∈Zgood_i} mult_i(π)
```
for every local component and define `K_{j,ng}=Σ_{w,ng} ℓ_w e_w M_{j,w}`. Local comparisons on these places give the corresponding contribution bounded by `d^0_j K_{j,ng}`. At the two generator primes the source supplies `GeneratorPrimeEtaBound`: `etaAt L j l ≤ Real.log l·d^0_j·(gcost+gs+VVr+vhE+epsL)` (`TwistedPlaces.lean:218-222`) rather than a per-place `M_{j,w}`. Put
```
G_j = Σ_{k∈{0,1}} log(g_k)·(gcost(j,g_k)+gs(j,g_k)+VVr(g_k)+vhE(g_k)+epsL(g_k)).
```
Then `Eta_j≤d^0_j (K_{j,ng}+G_j)`, so it suffices to prove simultaneously over `j`
```
K_{j,ng} + G_j ≤ C_den x^(rε)(B0+Nc).       (Den_r)
```
All trimming, auxiliary-prime, small-prime and exceptional-prime terms must be included in `K_{j,ng}`. At non-generator primes `TwistedPlaces.adm1` contains `vccπ+v_l(A)` (`TwistedPlaces.lean:133-137`). The two generator primes are carried separately by `G_j`, not by an invented per-place denominator. Separating eigensystems guarantees finite individual Hecke denominators, not a scale-coherent estimate.

At a fixed scale, finite `M_{j,w}` exist under the usual local comparisons. What remains unproved is `(Den_r)` or `(CD_r)` with a uniform constant over the intended scale class, including the separate generator-prime contribution in the untrimmed version. The manuscript's longer attempted route also still has Hypothesis 17.36 (`sec17_twisted.tex:602-619`), (F2)/(F3), exceptional sums and a separate quantitative crystalline-lattice bound at `l=2` (`:621-628`). These are open inputs, not counterexamples.

### Fixed-scale-only absorption

The defect values are finite at one selected point, with finitely many lifts. If `D0>0`, take the maximum of their ratios to `D0 x^(rε)(B0+Nc)`; the finite shift set at a scale also permits a maximum over shifts. This proves only a scale-dependent `C_x` (also captured by the standalone scalar lemma). It supplies no fixed-ε constant through a window or mesh. If `D0=0`, the desired zero right side depends on `d^0_j=0` and the local comparison forcing zero defect; the bare finite sum does not prove it.

## 5. Costs through (A3) and (A4)

| Stage | Exact cost of (TrimDL) | Multiplicity / comments |
|---|---|---|
| Trim | `A` contributes `d^0_j log A` once | no discarded-good-component term; no Selmer summability |
| Per-lift | `(C_cut+CΓ)D0 x^(qε)(B0+Nc)` | one rank replacement `d^0_j≤D0`, no `d^0_j+1` factor |
| Per-local-component denominator | `etaLoc_i≤M_{j,w}Σmult_i(π)` at non-generator primes; generator-prime `G_j` carried separately | small/exceptional/prime-2 and both generator-prime terms must be included in total |
| Local multiplicity comparison | `Σ_i Σ_{π∈Zgood_i} mult_i(π)≤d^0_j` | `MultLe` then `adm3`; source proof cited, not a new Step-1 corollary |
| (A4) target slope and height | `E_b≤C0 m x^(qε)(B0+Nc)` then `e4=(50C0+10)(NTaΛ_a+m x^(qε)(B0+Nc))` | one outer `m`. D0 is **not absorbed into C0**: `w3:W3:base` supplies `1/D` (`sec15_heights.tex:867-877`), and the downstream hypothesis `dim M_j=D0` gives cancellation `D=D0`; then `C0=C_cut+CΓ`. Record `e_D=q` |
| (A3) period-height/slope spread | twisted defects enter the heights/frame parameters at `sec17_twisted.tex:643`; rank-weighted word mean remains | no `|W|` multiplying Eta_j; word effects separately enter `U,K_F`, and final `e3≤237(1+C_H)C_*²x^((e_D+e_L+2)ε)B` via `sec18_assembly.tex:301-355,412-420` |
| Full record | `e_D≤2` gives `D_u≤x^(5ε)B`; larger fixed `e_D` gives exponent `(e_D+3)ε` | Prop 18.16 and threshold absorption only; no record produced here |

For this (A4) row one must additionally assume the base-frame rank equality `dim M_j=D0` (the hypothesis of Proposition `lk:prop:d0`, `sec17_twisted.tex:588-596`). It is a different statement from the coefficient bound `d^0_j≤D0` and is essential for the elasticity: without it, treating `D0` as if it were absorbed into a scale-independent `C0` would be unjustified. If only `d^0_j≤D0` is known, retain the factor `D0` explicitly rather than promoting a scale-dependent `C0` into the threshold.

Here `B0=fmbx^ε` already has an `m` in its definition; the single outer `m` in the target-slope sum is not double counting. `C_*=max(6,C_T+2,50C0+10,C_E,C_var,C6+2,C1,C2,C3,C7)` and `C_var=20+6/ε`, `C_T=36` affect thresholds, not the universal exponent.

Direct `DIVinN` may replace the historical deduction `divinN_of_hypV` at `DesWin.lean:29`, feeding `LinkEta→DIVinN→LinkDIV` (`GlobalTheoremInputs.lean:94-95`). This is a textual dependency path, not an elaborated patch, and all other inputs remain separate. In particular any downstream use of the stated (A4) constant also requires the separate `dim M_j=D0` cancellation hypothesis just described.

## 6. One shift, one scale, and mesh quantifiers

A proof of (TrimDL), (CD_r), or (Den_r) at one selected point simultaneously for every `j` needs no invariance. Transferring it to another shift requires exactly the missing semilinear/local comparison of §2, since currently the second package may be regenerated independently. At this fixed scale, a good selected `p` suffices for the local theorem; choosing it by an average over shifts plays no role.

For mesh-uniform consequences, the constants `C_cut,CΓ,C_den,r` and all scale conditions must hold independently of `x`, `u0`, and the selected records after fixing `ε`, with an enlarged common threshold. At `q≤2` the historic record can be weakened to `e_D=2`. The finite-scale absorption gives no such uniformity and is not promoted to a mesh claim.

## 7. Verification and remaining status

* Independently source-checked: the non-invariance at `ObjCP`, `RecExP`, `Pt.Same`, the `DataN` quotient, `eta_le/etaJ_le/eta_zero`, `etaSum_le_add`, `MultLe/adm3`, and the (A3)/(A4) cost interface.
* Actually checked with Lean 4.33.1: `DirectTrimCoefficient.lean`, exit 0; two declarations with only `propext/Classical.choice/Quot.sound`. Pinned sources were not replayed or axiom-audited as a module.
On trim existence, there is an additional constructive route `exists_good` (`ExistsUnitOneAddGenerator.lean:152-153`), but it requires `hCen`, `Pre D nch`, and `Tie4 D`; it is not an automatic Ax-free existence at every balanced point.

* Not established: local transport/invariance, the required good trim (or its constructor premises), (CD_r)/(Den_r) on the actual family, direct `DIVinN`, the separate (A4) cancellation `dim M_j=D0` on the shipped record, a chain record, a scale-uniform defect estimate, or RH.

The strongest theorem is therefore the conditional one-point direct trim reduction (TrimDL), with precise assumptions and its `max(r,1)ε` exponent. The first local open input for a useful continuation is a scale-coherent (CD_r) on a supplied good trim, or (Den_r) directly on the original quotient. Invariance remains separately unproved, and no failed construction is misrepresented as a counterexample.
