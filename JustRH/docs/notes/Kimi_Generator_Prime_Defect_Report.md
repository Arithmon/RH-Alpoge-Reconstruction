> Research report written by Kimi on 27 November 2026 and cited in the manuscript as `[kimi-generator]`. It is reproduced unedited. Its internal checks (the ledger gate and the adversarial review it mentions) were run by Kimi and have not been independently reviewed.

# Two generator primes: trimmed defect and residual Sha estimate

**PARTIAL — the trimmed comparison and all two-generator-row non-Sha estimates
are proved, but the original local package and the displayed two-prime Sha
inequality remain open.**

**Ledger gate:** `PROVED #8. The argument was checked by: model.`
The accepted independent adversarial review finds no mathematical gap in the
cut-surjection or coefficient bookkeeping; all documentation and source-input
corrections have been applied below. No unconditional mesh-uniformity,
ChainTied, or RH result is claimed.

# Two generator primes: trimmed defect and the residual Sha estimate

## Verdict

**PARTIAL.** The original-to-trim comparison is now proved by an explicit projection-quotient surjection for **every** `CutD`, with no goodness, trim charge, Selmer finiteness or invariance. The original generator-prime estimate therefore applies to the trim on its original places and weights. Under the explicitly listed original local package, the non-Sha terms of the two generator rows have a unified scale bound valid on sufficiently large selected scales. The full target remains open at exactly the two-term Sha inequality below, together with the original package itself.

At fixed trivial target, one fixed scale and one selected point, all Step-1 old hypotheses remain as stated. Pins: Lean `40e56bab026552e089d7afcfeff08d2defb9c005`; manuscript `b50dae1aa964142b04c11f791812ca7d4962e133` (297 pages); note unchanged. This is a conventional proof and source audit, plus standalone scalar Lean. No pinned replay, source edit, counterexample, chain record, mesh theorem, or RH claim.

## 1. Exact generator-prime objects

For a selected point, the generator primes are `D.host.g 0` and `D.host.g 1`, distinct and both odd (`DataHost.lean:72-73`; `ExportBoundOfAdmissible.lean:1008-1026`). For `k=0,1`, `twAt L g_k` consists of supported twisted places with residue characteristic `g_k` (`TwistedPlaces.lean:105-115`). Define
```
Gcut_j = Σ_{k=0}^1 Σ_{w∈twAt L g_k}
            lwP w * ramIdx w * ((cut D c).what₂.etaJ j w : ℝ).
```
The original aggregate is `G_j = Σ_{k=0}^1 etaAt L j g_k`. Already ramification-weighted `etaAt` is
```
Σ_{w∈twAt L l} lwP w * ramIdx w * D.what₂.etaJ j w.
```
There is no second place-weight insertion. The primes differ, so residues identify the displayed two-prime sum exactly. `admissibleMeanCondition_holds L l hprime` gives `Σ_w lwP w * ramIdx w ≤ log l`, from ramification-inertia, not a second table (`TwistedPlaces.lean:224-225,276-321`). All sums use `L.supp` and `TwPl` exactly as the actual defect does; a request outside that support would first need an outside-support vanishing fact (e.g. `EtaSupp`).

The rank `d^0_j = L.dZ0 j` appears once per prime and is **not** the base-row `D0`. Neither surjectivity nor a replacement by `D0` is used below. The original `GeneratorPrimeEtaBound` at `TwistedPlaces.lean:218-222` is an admitted proposition about the original `D`, not a theorem proved for every point.

## 2. Cut comparison (closed)

Fix any `c : CutD D` and a retained original component `i`. Write `S=c.Xs i`, `G=D.nd.Zgood i`, `H=G∩S`. The original and cut normalized local quotients are `Q_orig=Up_orig(G)/Low_orig(G)` and `Q_cut=Up_cut(H)/Low_cut(H)`, from `DataN.lean:205-220`.

`CutD` replaces the Hecke algebra by a restriction and integral module by a quotient, so no identification without proof. The base-changed quotient `q=qK` is surjective (`ActEqZeroOfQK.lean:103-109`). `map_eig` identifies each retained eigenspace with its cut image (`:204-211`), outside-`S` eigenspaces are killed (`:191-196`), and `qK_eq_zero_iff` identifies the kernel with the outside-`S` eigenspace sum (`LengthLeOfSpan.lean:71-89`). The integral image satisfies `q(MtIn_orig)=MtIn_cut` in both directions: `qK_tmul` gives the forward direction, while `mkQ_surjective` plus `1⊗[m]=qK(1⊗m)` gives the reverse. Also `q(Low_orig) ⊆ Low_cut` (`LengthLeOfSpan.lean:209-212`).

Surjectivity on **Up** needs the following explicit representative check. For `u'∈Up_cut(H)`, lift its good part to `g∈E(H)` and express it in integral+bad form as `u'=q(m)+q(b)`, with `m∈MtIn_orig` and `b∈E(S∩G^c)`. Since `q(g-m-b)=0`, `h=g-m-b∈E(S^c)`. Split `h=h_G+h_0` with `h_G∈E(G∩S^c)` and `h_0∈E(S^c∩G^c)`. Set
```
g0 = g-h_G = m+b+h_0.
```
Then `g0∈E(G)∩(MtIn_orig+E(G^c))=Up_orig`, while `q(g0)=q(g)=u'` since `h_G` and the initial difference lie in the q-kernel. This covers original good eigensystems omitted from `S`; unlike the mere forward inclusion at `LengthLeOfSpan.lean:202-208`, it proves all of `Up_cut(H)` is hit.

Thus q descends to a surjective O-map `Q_orig→Q_cut`. Both lengths are finite by the actual `length_ne_top` mechanism (`LengthLeOfSpan.lean:294-307`): a nonzero `d` satisfies `d • upL ⊆ lowL`, hence the quotient length is a finite multiple of `length(O/(d))`; this is also the cut instance used at `IsHeckeGaloisIff.lean:54`, not mere finite generation. Surjectivity and the common `O,l` imply
```
etaLoc_cut(i) ≤ etaLoc_orig(i).
```
No `Good`, `alpha`, `A`, `v_l(A)`, or Selmer bound enters. Omitted original components add nonnegative original defects and zero cut defects. If the trim is good, they actually vanish by `eta_zero`, but that stronger condition is unnecessary.

Here `Zgood_cut` is exactly `G∩S` (`OptInEqSome.lean:100-101`). Also, the cut `etaJ` is a different number, not a syntactic relabeling: `cut = setRaw D (layCut D c).eta …` (`OptInEqSome.lean:225-226`), and `NStageTrivialCharacterCoeffEqAlt.lean:11-12,79-80,112-123` makes its retained sum (it is also the `hcut` identity of `IsHeckeGaloisIff.lean:79-89`). Summing components using `etaJ_tie` and the cut `locs` (`OptInEqSome.lean:18-23,100-101`) therefore gives
```
(cut D c).what₂.etaJ j w ≤ D.what₂.etaJ j w          (CutLe)
```
independently for every `1≤j≤m` and every original place `w`. Since `rowsEta` leaves the original places/weights unchanged, `Gcut_j≤G_j`. This is not an assertion of equality of two separately chosen trims or any shift invariance.

For novelty bookkeeping, manuscript Proposition 17.32 already contains the two inclusions `M^up_G = M̄^up_G` and `M∩V_G ⊆ M̄∩V_G` at `sec17_twisted.tex:549`, hence the same length inequality immediately. The genuinely new item here is the precise statement and its proof at the Lean-interface level; the pin supplies only the reverse charged inequality (`eta_le`/`etaJ_le`). The explicit argument above also treats arbitrary cut subsets, not only `c.Good`, and records both halves of the comparison that a later implementation must formalize.

## 3. Original generator estimate on the cut (conditional)

Assume `GeneratorPrimeEtaBound L tb C` and `adm6 L tb C`, as included in the retained original `AdmT`. Then for each lift and each `g_k`,
```
etaAt L j g_k ≤ log(g_k) * d^0_j *
  (C x^C etaSz + 2/g_k² + VVr(g_k) + v_{g_k}(h_E)).         (O)
```
This is verbatim `etaAt_le_g` (`MemPrimesOverOfMem.lean:108-118`), obtained from `GeneratorPrimeEtaBound` and `adm6` (`TwistedPlaces.lean:154-157`). For the canonical table its second ingredient is proved from `Concl.typ = StarH` (`LocalBoundTableAllPrimesRamifiedTypePrimes.lean:8-26`); the generic admitted proposition at `TwistedPlaces.lean:218-222` can alternatively be assumed as part of `AdmT`. `MultLe` and `adm3` are used inside the original proof to replace one multiplicity by `dZ0` (`StarBoundOfMultiplicity.lean:86-132`); there is no new multiplicity or generator-prime `M_{j,w}`. The unrestricted `MultLe`, not generator-excluded `adm2`, is the relevant input there.

After (CutLe), exactly
```
Gcut_j ≤ d^0_j (G_C+G_eps+G_h+G_V),
```
where, for `k=0,1`,
```
G_C  = Σ_k log(g_k)·(C x^C etaSz),
G_eps= Σ_k 2 log(g_k)/g_k² ≤ 4/3,
G_h  = Σ_k log(g_k)·vhE(g_k),
G_V  = Σ_k log(g_k)·VVr(g_k) = vvTerm(g_0)+vvTerm(g_1).
```
This term is independent of the lift `j` and of the trim, although it can depend on the selected record.
`vhE(l) = v_l(h_E) = padicValNat(l,N.hE D.host)`, not the trim cardinality. `epsL(l)=1/l²`; there are two such terms in (O). `VVr(l)` is the real cast of `Σ_{e in Ico 1 t} shaLen l e`, and it survives unchanged in `G_V`.

At premultiplied-form scale, `e_T`, `s_pi`, local-level and tame character costs are **already absorbed** by the polynomial `gcost` majorant `C x^C etaSz`; see §17's `r_pi` (`sec17_twisted.tex:612-616`) and `rhs_le` (`StarBoundOfMultiplicity.lean:138-178`). We consume only the packaged (O), so no local bound is falsely transferred to the trimmed lattice. Manuscript Hypothesis 17.36 remains unproved.

## 4. Explicit non-Sha bounds with actual scales

Define `U := x^(C+2) exp(x^(eps/4)) = Ub L C` (`ExportBoundOfAdmissible.lean:95`). The retained source inputs are:

* `C>0` and the original `AdmT` package including `ParametersPolynomiallyBounded L C P`;
* all eight fields of `Large L.sc.x L.sc.eps C` (`NEqRZeroMulXPow.lean:418-426`): `x100`, `X8`, `b4`, `Xb`, `c48`, `lg`, `ex` (`x^(20C+40)·exp(20·x^(eps/4)) ≤ exp(x^(eps/3))`), and `xK`; and
* `ShaFinOdd D`, required to obtain `AdmT` at the pin (`TwistedPlaces.lean:323`) and to make `shaLen` actual finite Sha length via `NData.sha_eq` (`DataN.lean:66-67`). This is a separate input, not an optional alternative route. The complete `ex` condition is now displayed rather than silently dropped.

All eight scale fields hold eventually at fixed `eps>0`, so `large_eventually eps C heps` supplies all of them (`ExportBoundOfAdmissible.lean:1084-1145`). Any selected mesh has a common threshold after intersecting finitely many other thresholds. `ShaFinOdd` and the other package premises remain independent inputs.

Term by term:
```
G_C ≤ 2(C+1)^2 U^3 ≤ 2(C+1)^2 b,
```
by `sum_g` at `ExportBoundOfAdmissible.lean:651-705` and `U_pow_eighteen_le_b` at `:726-731`. In fact the first inequality is the sharper `2(C+1)^2 U^3` before the weakening to `U^18`; the `18` is not the final exponent in ε.

The two eps brackets at odd primes give `G_eps≤4/3`, using `g_k≥3` and `log g_k≤g_k`. The class-number inequality is also unconditional: `sum_padicValNat_log_le` gives `G_h≤log h_E`, `ParametersPolynomiallyBounded` supplies `log h_E≤C x^C` (`TwistedPlaces.lean:227-236`), while `lg` in `Large` implies `C log x≤x^eps`, hence `x^C≤exp(x^eps)=b`. `sum_padicValNat_log_le` supplies the log/valuation identity. No Selmer section is needed for the `h_E` inequality in this row.

For the final budget, `L.sc.b = exp(L.sc.L)` with `L.sc.L=x^eps` (`DataParams₂.lean:27-29`; `b_eq`, `NEqRZeroMulXPow.lean:94`), and `B0=f·m·b·x^eps` (`DataArith.lean:198-200`). Also `Nc=|T_2|kbx^(2·eps)/n^2`, exactly `FactNc` (`DataArith.lean:207-209`; proved at `RankBoundMonotoneInDimension.lean:307`). Since `f,m≥1`, `x^eps≥1` and `Nc≥0`,
```
x^eps(B0+Nc) = f·m·b·(x^eps)^2 + x^eps·Nc ≥ b and ≥1,
```
where `b` is the original `bSize`, not just a new free scalar.
Consequently, with `C_o := 2(C+1)^2+C+4/3`,
```
Gcut_j ≤ d^0_j (C_o x^eps(B0+Nc)+G_V).                  (Other)
```
No additional lift, rank or place-weight factor is hidden in `C_o`. The retained `f,m` occur in `B0` itself. Thus the generator-row non-Sha terms are closed conditional on the displayed original package; other prime rows are outside this generator-specific investigation.

At one fixed scale there is also the sharper pre-weakening form
```
Gcut_j ≤ d^0_j(2(C+1)^2 U^3 + 4/3 + C x^C + G_V).
```
This is a genuine local inequality, not a mesh replacement for (Other).

## 5. The one remaining arithmetic inequality and uniformity

To finish the goal it is now sufficient (and used below as the exact remaining bound) to prove for one fixed selected-mesh class a `C_V≥0` independent of `j`, `x`, shift and record such that
```
G_V = vvTerm(g_0)+vvTerm(g_1) ≤ C_V x^eps(B0+Nc),       (V)
```
or explicitly
```
Σ_{k=0}^1 log g_k Σ_{e=1}^{t-1} shaLen_{g_k}(e)
  ≤ C_V x^eps (fmb x^eps + |T_2|kb x^(2eps)/n^2).
```
Then, with common threshold and `C_o` from the retained package,
```
Gcut_j ≤ (C_o+C_V) d^0_j x^eps(B0+Nc).
```
No global `Summable(vvTerm D)` or historical total Selmer-window assumption is needed in the cut or the non-Sha bound. To emphasize the input/result distinction: `ShaFinOdd` is required both to obtain the original `AdmT` package and to make the displayed `G_V` a genuine two-prime Sha estimate (`NData.sha_eq`). It is a separate unproved premise and is not supplied by balance, but it is still not a total window estimate. Crucially, neither mere Sha finiteness nor balance supplies (V).

If (V) is constant on selected scales, the same is true of `C_o+C_V` (and of `C_o` deriving from the fixed `C` in original AdmT). If the original package starts at `X_A`, `large_eventually` gives `X_L`, and (V) starts at `X_V`, all sufficiently large selected mesh points have the bound with this one constant. No lattice invariance is needed; only the original estimates must use one `C` and the Sha estimate must use one `C_V`. `StarH`/AdmT original inputs do not follow merely from top-set balance and must be supplied on every selected point or proved. If `G_V=0`, set `C_V=0`. If `d^0_j=0`, the same nonnegativity forces zero generator contribution without dividing by the rank.

At a single fixed scale, `x^eps(B0+Nc)>0` lets one absorb `G_V` into a scale-dependent ratio. This is not a proof of (V) or mesh-uniformity. No larger fixed exponent was normalized away: by monotonicity, any `r≥1` can replace `eps` by `r eps` with the same constants. Larger `r` does not eliminate (V).

## 6. Exact status and verification record

**Closed conventionally:** (CutLe), its quotient-surjection proof, and the original-to-trim generator transfer whenever the original table is supplied. Also proved are the explicit non-Sha scale estimates and (Other) with `Co=2(C+1)^2+C+4/3`.

**Open on the actual family:** the original AdmT/table inputs and `ShaFinOdd`, and (V), which retains exactly the two generator-prime Sha contributions. No direct bound on those Sha terms has been produced. Untouched prime-2/other-prime matters from earlier reports are not being relabelled as this generator-specific obstruction.

**Standalone Lean:** `GeneratorBoundsCoefficient.lean` was rerun by the coordinator under Lean 4.33.1, exit 0; `budget_bounds`, `generator_other_terms_budget`, and `generator_full_budget` report only `propext, Classical.choice, Quot.sound`. It checks the displayed scalar absorption but contains no Hecke, lattice, Sha or selected family.

**No pinned replay**, no revision of the formal source, no numerical arithmetic bound for the two Sha terms, and no invariance or RH conclusion. The appropriate response status is therefore **PARTIAL**, with (V) the displayed first open inequality on the selected data, not a counterexample.
