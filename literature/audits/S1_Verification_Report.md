# Source audit S1: automorphic foundations and representation theory

23 November 2026. Agent S1 of the parallel external-source fidelity audit (master prompt `RH_Master_Parallel_External_Source_Audit_Prompt_S1_to_S6.md`). Written by Claude for Jimmie Adriazola. This pass wrote only in `Final_External_Source_Fidelity/Source_Audit_S1/`. It did not edit the global ledger, the manuscript, any other agent's directory or the Lean tree.

## 1. Scope and assignment

The assignment base is `Published_Reconciliation.tsv` and `External_Theorem_Ledger.tsv` as of 23 November. S1 took ownership of 95 `Published` declarations and 7 existing ledger rows.

- New source groups (class N): HC68/MW95 (18), CasselmanWallach (2), JacquetShalika1981 (3), Bernstein1984 (1), GelfandKazhdan (2), Tadic1986 (2), DixmierMalliavin (1), Henniart1993 (1), Borel1976 (1), Shalika1974 (1), MoeglinWaldspurger1989 (1), ClozelDelorme (1), GL2Newforms (1), LanglandsClass (6), BorelWallach (1), Jantzen (1), SerreLinRep (1), LabesseWaldspurger (1). Total 45.
- Widenings and named statements (classes F and L) of the rows PCVB-C-10, PCVB-C-11, PCVB-C-15, PCVB-C-16, PCVB-E-14, PCVB-Fth-4, PCVB-Fth-6: 48 declarations.
- `ArthurClozelStrongTC` (PCVB-D-18, GL cyclic base change) and `FlathFactorisation` (class A under the verified row GC-1.2).
- The ledger rows PCVB-C-10, C-11, C-15, C-16, Fth-4, Fth-6, E-14 as aggregates.

Transfers. The five depth-zero statements under PCVB-E-14 (`DepthZeroJacquetInjective`, `DepthZeroSupport`, `DepthZeroInduction`, `MoyPrasadJacquetIso`, `DepthZeroCuspidalLL`) belong to S3 (depth-zero types, local Langlands) and were not audited. The unitary-group parts of PCVB-D-18 (Labesse base change: `BaseChangeIsobaric`, `BaseChangeDefiniteUnitary`, `BaseChangeIsobaricTransfer`, `BaseChangeDefiniteUnitaryGroup`) belong to S2. `ClozelCohomological` and `ClozelCohC` (class A under GC-1.2) belong to S3. The Kudla-filtration half of PCVB-Fth-6 and the `StrongApproxSU` part of PCVB-C-11 belong to S2. Ownership of `BesselUniquenessReal` (PCVB-C-16) and `LabesseWaldspurger` is ambiguous between S1 and S2 and is listed in `Blockers.md`.

## 2. Method and access

For every row the exact imported statement is the Lean `Published` definition, copied verbatim into section 4, with the auxiliary definitions it depends on read in the Lean tree where the comparison needed them (normalized induction `parInd`, normalized Jacquet module `jac`, `segTerm`, `IsSegmentClass`, `IsLSeg`, `Linked`, `IsOrderedForm`, `HasPairEps`, `IsInvIntegral`, `cellFunctor`, `SizeMatrix`, and for the cusp-form cluster `IsAutFun`, `IsCuspFun`, `IsUnifModerate`, `height`). The human manuscript does not state any of these inputs, so the Lean interface is the statement compared.

Sources were read as page images in the built-in browser (numdam, GDZ, Cambridge Core) and, for navigation only, through page fetches. A row is marked VERIFIED only where the theorem text itself was read on the page.

Read in full at the cited pages:
- Zelevinsky, Ann. Sci. ENS 13 (1980), sections 1, 3, 4, 6, 7, 8.6, 9, 10 (pp. 169-205).
- Henniart, Invent. Math. 113 (1993), pp. 339-340 (Théorème 1.1 and Corollaire).
- Tadić, Ann. Sci. ENS 19 (1986), pp. 335-340 (Theorems A-D and the char-0 Appendix remark).
- Casselman, Canad. J. Math. 41 (1989), pp. 385-386 (main theorem).

Located through page fetches but not read on the page: Bernstein-Zelevinsky, Ann. Sci. ENS 10 (1977), Theorem 2.5, 2.8, 2.12, 4.2 (used only for `IrreducibleAdmissible`, with Z80 1.1 and 1.4 carrying the rest), and Langlands LNM 544 (IAS retyped copy), Lemma 3.1 and 3.7.

Not accessible in this session (no institutional sign-in in the browser): Harish-Chandra LNM 62, Moeglin-Waldspurger 1995, Wallach RRG II, Jacquet-Shalika 1981, Shalika 1974, Jacquet-Piatetski-Shapiro-Shalika 1983, Dixmier-Malliavin 1978, Gelfand-Kazhdan 1975, Bernstein LNM 1041, Jantzen, Serre's Linear Representations, Arthur-Clozel, the Corvallis volumes (AMS ebook), Schmid 1975. Open-access sources that exist but were not reached in this pass: Harish-Chandra Acta Math. 116 (1966), Harish-Chandra Trans. AMS 75 (1953), Green Trans. AMS 80 (1955), Moeglin-Waldspurger Ann. Sci. ENS 22 (1989), Borel Invent. Math. 35 (1976), Clozel-Delorme Invent. Math. 77 (1984), Casselman Math. Ann. 201 (1973), Langlands' 1973 classification preprint, Jiang-Sun-Zhu and Sun-Zhu (arXiv).

## 3. Main findings

1. **The Bernstein-Zelevinsky / Zelevinsky block is supported by the published text.** The geometric lemma (`GeometricLemma`, 132 route uses; `GeometricLemmaFiltration`, 26), the polynomial structure of the Grothendieck ring (`ZelevinskyPolynomialRing`, 111; `GrothendieckRingPolynomial`, 1), segment representations (22), irreducibility of products with disjoint lines (22), the generic classification (11) and the finiteness bundle `BernsteinZelevinskyFiniteness` (201) all match Zelevinsky 1980 (with BZ 1977 Thm 2.5) in the normalized conventions the Lean tree uses. The induction and Jacquet functors in Lean are normalized by $\delta_P^{1/2}$ exactly as in BZ 1977 1.8 and Zelevinsky 1980 1.1.
2. **The Langlands-quotient (L-form) statements are not in Zelevinsky 1980.** `StandardCosocleGL` (53), `LanglandsExhaustionGL` (32) and `LanglandsMultisegments` (31) use cosocles of products of $\langle\Delta\rangle^t$. Zelevinsky 1980 proves the socle form (6.1) and the involution on the Grothendieck ring (9.12), but not the unique-quotient form for representations. A Langlands-quotient source (Silberger 1978 with Z80 9.3, or Rodier's Bourbaki 587) has to be opened.
3. **`TotallyDisjointProductIrreducible` (10) is stronger than BZ 1977 Thm 4.2**, which covers products of cuspidal representations only. No source was located for arbitrary irreducible factors with cuspidal supports at distance at least 2. A short geometric-lemma proof is sketched in section 4; it should be written or sourced.
4. **`LocalConverseGL` matches Henniart's Théorème 1.1** (the $n\times(n-1)$ form, generic $\tau$) after a written bridge from the archive's `HasPairEps` (an identity for all right-invariant functionals on test functions) to the JPSS functional equation at $s=1/2$.
5. **`BernsteinUnitaryProductIrreducible` (45) is stated over every non-archimedean local field**, but the only source opened (Tadić 1986 Theorem D) proves it for characteristic zero. Proposed MISMATCH_REPAIRABLE: add `CharZero` (every route use is at a completion of a number field) or open Bernstein LNM 1041.
6. **Casselman-Wallach (301 route uses) follows from Casselman 1989's main theorem** by a short written deduction (closure of the image is a moderate-growth globalization; uniqueness gives the extension, closed range and the Sobolev bound).
7. **The Harish-Chandra / Moeglin-Waldspurger cluster remains SOURCE_NOT_LOCATED**, including `CuspRapidDecay` (878 route uses) and `HarishChandraFinite` (342). The primary texts are paywalled in this session. For `CuspRapidDecay` the deduction from the Siegel-set form (MW I.2.18) to the archive's quotient-height form is written in section 4 and is two lines, so only the MW statement itself needs to be confirmed. The archive's hypotheses (left $G(F)$-invariance, finite-level smoothness, smoothness at infinity, uniform moderate growth, cuspidality along stabilizers of isotropic subspaces, no $K$- or $Z$-finiteness) are those of MW's lemma as recalled, which must be checked on the page.
8. **`FlathFactorisation` is stated for arbitrary irreducible unitary representations of $U(V)(\mathbb A_F)$**, without admissibility. Flath's theorem is for admissible representations. The verified row GC-1.2 cites Flath for `IsLocComp`; S3 and the reconciliation agent should check whether GC-1.2's use passes through the unitary form.

Information, not evidence: the reconciliation TSV records an unconditional archive proof for 69 of the 95 declarations, including `CuspRapidDecay`, `HarishChandraFinite` and `CasselmanWallach`. By the ground rules a Lean proof does not discharge a human citation. Where a source cannot be found, those proofs are the natural place to extract a written proof.

The Berger 2002 recheck for `DeRhamPotSemistable` / GC-1.7 is assigned to S4 and was not done here.


## 4. Row-by-row record

Rows are ordered by route-use count. Each entry gives the exact imported statement (the Lean `Published` definition, verbatim), the source, the comparison and the status. For rows that were not opened the entry records what has to be checked.


### PUB:CuspRapidDecay

- Declaration: `GlobalTheory.Published.CuspRapidDecay` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/ExistsNormLeHeightPow.lean:28); route consumers 878; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995); Harish-Chandra, Automorphic forms on semisimple Lie groups, LNM 62 (1968)
- Location: MW95 I.2.18 (rapid decrease of smooth cuspidal functions of uniform moderate growth); HC68 ch. I
- Imported statement (Lean, verbatim):

```lean
def CuspRapidDecay : Prop :=
  ∀ (D : D7) (θ : D.what₂.Tau → (Ainf D.host.F ⊗[D.host.F] D.host.E →+* ℂ)), IsInfFam θ →
    ∀ (V : HSp D) (e : LieInf V → GA D V), IsExpFam θ V e →
      ∀ φ : GA D V → ℂ, IsAutFun V φ → IsSmoothInf V e φ → IsUnifModerate θ V e φ → IsCuspFun V φ →
        GlobalTheory.CuspDecay.IsRapidDecay θ V φ
```
- What remains / notes: not opened: paywalled (no institutional access in this session). Once MW I.2.18 is confirmed for functions that are left G(F)-invariant, right-invariant under an open subgroup of G(A_f), smooth at infinity, of uniform moderate growth and cuspidal along all proper parabolics, the Lean form follows in two lines: if |phi(g)| <= C_N ||g||^{-N} on a Siegel set S with G(A)=G(F)S (MW I.2.1), then for any g pick g'=gamma g in S; since inf_gamma ||gamma g|| <= ||g'||, |phi(g)| inf_gamma||gamma g||^N <= C_N. Height comparability (MW I.2.2) covers the Lean height (product of operator norms at the places tau and coordinate sup-norms at finite v).
- Conventions and normalizations: Lean setting: G = U(V) over a CM extension E/F (V nondegenerate hermitian), as an F-group; IsAutFun includes finite-level smoothness; IsCuspFun = vanishing constant terms along unipotent radicals of stabilizers of isotropic subspaces (maximal parabolics), equivalent to all proper parabolics. No K-finiteness or Z-finiteness is assumed in Lean, so MW's version for uniformly moderate smooth functions (not only automorphic forms) is the one needed.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:HarishChandraFinite

- Declaration: `GlobalTheory.Published.HarishChandraFinite` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/HarishChandraFinite.lean:50); route consumers 342; reconciliation class L PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra, Automorphic forms on semisimple Lie groups, LNM 62 (1968) Theorem 1
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def HarishChandraFinite : Prop :=
  ∀ (D : D7) (θ : D.what₂.Tau → (Ainf D.host.F ⊗[D.host.F] D.host.E →+* ℂ)), IsInfFam θ →
  ∀ (V : HSp D) (U : Subgroup (GA D V)), IsOpen (U : Set (GA D V)) →
  ∀ (ε : D.what₂.Tau → Fin V.rank → Bool) (fr : D.what₂.Tau → Matrix (Fin V.rank) (Fin V.rank) ℂ),
    IsFrameFam V ε fr →
  ∀ (W : D.what₂.Tau → Type) [∀ τ, AddCommGroup (W τ)] [∀ τ, Module ℂ (W τ)] [∀ τ, FiniteDimensional ℂ (W τ)]
    (ρ : ∀ τ, Representation ℂ (Formalism.REAL.KG (ε τ)) (W τ)), (∀ τ, IsContRep (ρ τ)) →
  ∀ c : D.what₂.Tau → ℕ → ℂ,
    FiniteDimensional ℂ (Submodule.span ℂ (forms θ V U ε fr ρ c))
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:CasselmanWallach

- Declaration: `GlobalTheory.Published.CasselmanWallach` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/HasDRepIffHasDerivAt.lean:98); route consumers 301; reconciliation class N ; archive proof: unconditional.
- Status: **VERIFIED_DERIVED** (confidence medium)
- Source: Casselman, Canonical extensions of Harish-Chandra modules to representations of G, Canad. J. Math. 41 (1989) 385-438
- Location: Introduction pp.385-386 (main theorem: unique moderate-growth smooth globalization, functorial and exact; closed range); proofs in sections 9-10 and Wallach RRG II ch.11
- Imported statement (Lean, verbatim):

```lean
def CasselmanWallach : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool)
    (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)), IsURepOn (UJset ε) σ → IsIrredOn (UJset ε) σ →
    ∀ (E : Type) [AddCommGroup E] [Module ℂ E] [UniformSpace E] [IsUniformAddGroup E] [CompleteSpace E] [T2Space E]
      (p : ℕ → Seminorm ℂ E) (π dπ : Matrix (Fin n) (Fin n) ℂ → (E →L[ℂ] E)), IsSmoothModRep ε p π dπ →
      ∀ T₀ : H →ₗ[ℂ] E, IsGKMap ε σ π dπ T₀ →
        ∃ T : H →ₗ[ℂ] E, (∀ v, IsKFin ε σ v → T v = T₀ v) ∧ IsSmoothGMap ε σ p π T ∧
          (∀ T' : H →ₗ[ℂ] E, (∀ v, IsKFin ε σ v → T' v = T₀ v) → IsSmoothGMap ε σ p π T' →
            ∀ w, SmoothVec (lieSet ε) σ w → T' w = T w) ∧
          IsClosed (T '' {w | SmoothVec (lieSet ε) σ w}) ∧
          ((∃ v, IsKFin ε σ v ∧ T₀ v ≠ 0) →
            ∀ S : List (List (Matrix (Fin n) (Fin n) ℂ)), (∀ l ∈ S, ∀ X ∈ l, X ∈ lieSet ε) →
              ∃ q : Seminorm ℂ E, Continuous q ∧ ∀ w, SmoothVec (lieSet ε) σ w → sobNorm σ S w ≤ q (T w))
```
- Comparison and deduction: Let V = K-finite vectors of the irreducible unitary sigma of U(p,q) (an irreducible Harish-Chandra module) and T0: V -> E a (g,K)-map into a smooth moderate-growth Frechet rep E. If T0 = 0 take T = 0. Otherwise T0 is injective. Let W be the closure of T0(V) in E: a closed G-stable subspace, hence smooth of moderate growth. For each K-type, the isotypic projector of E is continuous and T0(V)(type) is finite dimensional, hence closed, so W_K = T0(V). Thus W and H^infty are both moderate-growth smooth globalizations of V; by Casselman's uniqueness (canonical topological iso) there is a G-iso H^infty -> W extending T0. Uniqueness of the extension: V is dense in H^infty. Image closed: it is W. Sobolev bound: the iso is topological, so Sobolev seminorms on H^infty are dominated by a continuous seminorm of E.
- Conventions and normalizations: Casselman's moderate growth (Frechet, ||pi(g)v||_p <= ||g||^N ||v||_nu) vs Lean IsSmoothModRep: not unfolded line by line; U(p,q) is the real points of a connected reductive group, as Casselman requires.
- Manuscript consequence: citation correction only

### PUB:BernsteinZelevinskyFiniteness

- Declaration: `GlobalTheory.Published.BernsteinZelevinskyFiniteness` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/HasFiniteLengthOfIsIrreducible.lean:49); route consumers 201; reconciliation class F PCVB-E-14; archive proof: unconditional.
- Status: **VERIFIED_DERIVED** (confidence medium)
- Source: Bernstein-Zelevinsky, Induced representations of reductive p-adic groups I, Ann. Sci. ENS (4) 10 (1977) 441-472; Zelevinsky, Induced representations of reductive p-adic groups II. On irreducible representations of GL(n), Ann. Sci. ENS (4) 13 (1980) 165-210
- Location: BZ77 Thm 2.5 (p.447); Z80 Prop 1.4 (p.171) and Prop 1.1(d) (p.170)
- Imported statement (Lean, verbatim):

```lean
def BernsteinZelevinskyFiniteness : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k],
    IrreducibleAdmissible k ∧ JacquetFiniteLength k ∧ InductionFiniteLength k ∧
      InductionContragredient k
```
- Comparison and deduction: IrreducibleAdmissible: BZ77 Thm 2.5 (stated; proof cited to Jacquet 1975 and, for GL_n, BZ76 ch. II). JacquetFiniteLength and InductionFiniteLength: Z80 1.4. InductionContragredient: Z80 1.1(d) gives (i rho)~ = i(rho~) abstractly; the explicit pairing <f',f> = int_K <f'(k),f(k)> dk is G-invariant for normalized induction (the integrand on P\G is delta_P-equivariant and int_{P\G} = int_K by G = PK), injective (restriction to K is Ind_{K cap P}^K), and surjective because for each open compact K' both sides are sums over P\G/K' of (rho^{H})^* = rho~^{H} with H compact open.
- Conventions and normalizations: normalized induction in Lean (deltaHalf) and in BZ77 1.8 / Z80.
- Manuscript consequence: citation correction only; the pairing formula needs the short written argument

### PUB:AutomorphicFormsFiniteGL

- Declaration: `GlobalTheory.Published.AutomorphicFormsFiniteGL` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/ExistsSpanFormsNeBot.lean:23); route consumers 190; reconciliation class L PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra, Automorphic forms on semisimple Lie groups, LNM 62 (1968) Theorem 1 (GL_a)
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def AutomorphicFormsFiniteGL : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (a : ℕ) (L : Subgroup (GL (Fin a) (Af E))),
    IsOpen (L : Set (GL (Fin a) (Af E))) →
  ∀ (W : Type) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (ρ : Representation ℂ (Kinf E a) W),
    AutFin.IsContRep ρ →
  ∀ c : (E →+* ℂ) → ℂ → ℂ, FiniteDimensional ℂ (Submodule.span ℂ (AutFinGL.forms L ρ c))
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:GeometricLemma

- Declaration: `GlobalTheory.Published.GeometricLemma` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/ExistsCellOfIsSubquotient.lean:205); route consumers 132; reconciliation class L PCVB-Fth-6; archive proof: unconditional.
- Status: **VERIFIED_DERIVED** (confidence high)
- Source: Zelevinsky, Induced representations of reductive p-adic groups II. On irreducible representations of GL(n), Ann. Sci. ENS (4) 13 (1980) 165-210
- Location: Theorem 1.2-1.3 (pp.170-171) and Proposition 1.6 (p.172), with Proposition 1.4 (p.171)
- Imported statement (Lean, verbatim):

```lean
def GeometricLemma : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k],
    JacquetOfInducedFiltration k ∧ CellSemisimplification k
```
- Comparison and deduction: Conjunction of JacquetOfInducedFiltration (= GeometricLemmaFiltration, Z80 1.2-1.3) and CellSemisimplification. The latter is the Grothendieck-group form of Z80 1.6: F_w(rho_1 (x)...(x) rho_r) is glued from the representations i(sigma_1)(x)...(x)i(sigma_s), sigma_j = sigma_{1j}^{(k_1)}(x)...(x)sigma_{rj}^{(k_r)}, one for each choice of composition factors sigma_i^{(k_i)} of r(rho_i). Since r(rho_i) has finite length (Z80 1.4), taking Jordan-Holder multiplicities of an irreducible tau of the target Levi gives jhMult(tau, F_w(rho)) = sum_s prod_i jhMult(s_i, r(rho_i)) * jhMult(tau, (x)_j x_i s_ij), with T the finite set of tuples occurring in some r(rho_i). This is the Lean formula.
- Conventions and normalizations: as GeometricLemmaFiltration
- Manuscript consequence: citation correction only

### PUB:ZelevinskyPolynomialRing

- Declaration: `GlobalTheory.Published.ZelevinskyPolynomialRing` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/ExistsCellOfIsSubquotient.lean:209); route consumers 111; reconciliation class F PCVB-E-14; archive proof: unconditional.
- Status: **VERIFIED_DERIVED** (confidence high)
- Source: Zelevinsky, Induced representations of reductive p-adic groups II. On irreducible representations of GL(n), Ann. Sci. ENS (4) 13 (1980) 165-210
- Location: Corollary 7.5 (p.193); ring structure 1.7 (pp.172-173); <Delta> defined in 3.1
- Imported statement (Lean, verbatim):

```lean
def ZelevinskyPolynomialRing : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k],
    ∃ (Z : ∀ Δ : Segment k, IrrCl (GL (Fin (Δ.len * Δ.d)) k))
      (Ψ : GrothGL k ≃+ MvPolynomial (Segment k) ℤ),
      IsSegmentClass k Z ∧ IsProductIso k Ψ ∧
        ∀ Δ, Ψ (Finsupp.single ⟨Δ.len * Δ.d, Z Δ⟩ 1) = MvPolynomial.X Δ
```
- Comparison and deduction: Z80 7.5: R = (+)_n R(G_n) with product induced by x is a polynomial ring over Z in the indeterminates <Delta>. Take Z(Delta) = class of <Delta>; IsSegmentClass holds by 3.1 (embedding characterization) and Frobenius reciprocity 1.1(b) (Jacquet-module characterization: r(pi) = rho(x)...(x)rho' gives a nonzero hence injective map pi -> rho x...x rho'). The additive iso Psi: R -> Z[X_Delta] is multiplicative on classes of finite-length products because x is exact (1.1(a)) and R(G_0)=Z gives Psi(unit)=1.
- Conventions and normalizations: Lean GrothGL is the free abelian group on pairs (n, irreducible class), = Z80's R.
- Manuscript consequence: citation correction only

### PUB:DiscreteSeriesClassification

- Declaration: `GlobalTheory.Published.DiscreteSeriesClassification` (Development/AbelianVarietyTheory/PublishedTheorems/DiscreteSeriesUnitary₂/DiscreteSeriesClassificationIff.lean:11); route consumers 92; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra, Discrete series for semisimple Lie groups II, Acta Math. 116 (1966), Theorem 16
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def DiscreteSeriesClassification : Prop :=
  ∀ n : ℕ, ∃ (H : (Fin n → Bool) → (Fin n → ℝ) → Type) (_ : ∀ ε lam, NormedAddCommGroup (H ε lam))
    (_ : ∀ ε lam, InnerProductSpace ℂ (H ε lam))
    (π : ∀ ε lam, Matrix (Fin n) (Fin n) ℂ → (H ε lam →L[ℂ] H ε lam)),
    (∀ (ε : Fin n → Bool) (lam : Fin n → ℝ),
      (StrictAnti lam ∧ ∀ a, ∃ m : ℤ, lam a - ((n : ℝ) - 1) / 2 = (m : ℝ)) →
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Conventions and normalizations: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:GreenCuspidal

- Declaration: `GlobalTheory.Published.GreenCuspidal` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/GreenCuspidalIff.lean:8); route consumers 88; reconciliation class L PCVB-C-15; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Green, The characters of the finite general linear groups, Trans. AMS 80 (1955)
- Location: parametrization of cuspidal characters of GL_d(F_g) by regular characters / irreducible polynomials
- Imported statement (Lean, verbatim):

```lean
def GreenCuspidal : Prop := GlobalTheory.GLq.Green
```
- What remains / notes: not opened in this pass (open access available; not reached) (Trans. AMS open archive)
- Conventions and normalizations: Lean value formula tau theta(y) = (-1)^{d-1} sum_i theta(z^{g^i}) on elliptic regular y; sign convention to be checked against Green.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:StandardCosocleGL

- Declaration: `GlobalTheory.Published.StandardCosocleGL` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/StandardCosocleGL.lean:10); route consumers 53; reconciliation class L PCVB-E-14; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Langlands classification for GL_n in the L(Delta) form
- Location: Z80 states only the <Delta>-form (6.1) and 9.1/9.7/9.12; the unique-irreducible-QUOTIENT form for <D_1>^t x...x<D_r>^t (D_i not preceding D_j for i<j) is not stated in Z80
- Imported statement (Lean, verbatim):

```lean
def StandardCosocleGL : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] [CharZero k]
    (𝔪 : Multiset (Segment k)) (h N : ℕ) (x : Fin h → IrrGL k) (hd : ∑ a, (x a).1 = N), LFactors 𝔪 x →
    ∃ π : IrrRep (GL (Fin N) k), IsCosocle π.ρ (prodIrr x hd)
```
- What remains / notes: Candidate sources: Silberger, The Langlands quotient theorem for p-adic groups, Math. Ann. 236 (1978) combined with Z80 9.3; Rodier, Seminaire Bourbaki 587 (1982); Kudla, PSPM 55 (1994) section 2. None opened.
- Conventions and normalizations: ordering convention: Lean IsOrderedForm (no D_i precedes D_j for i<j) with cosocle; must match the chamber/ordering of the cited Langlands quotient theorem.
- Manuscript consequence: citation correction

### PUB:DiscreteSeriesUpqUnique

- Declaration: `GlobalTheory.Published.DiscreteSeriesUpqUnique` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/DiscreteSeriesUpqUniqueOfClassification.lean:10); route consumers 50; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1966 Thm 16 (uniqueness by parameter)
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def DiscreteSeriesUpqUnique : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (lam : Fin n → ℝ), Formalism.QuantumDeterminants.IsHCParam lam →
    ∀ (H H' : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
      [NormedAddCommGroup H'] [InnerProductSpace ℂ H']
      (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)) (σ' : Matrix (Fin n) (Fin n) ℂ → (H' →L[ℂ] H')),
      Formalism.MainNotions.S.IsDS ε lam σ → Formalism.MainNotions.S.IsDS ε lam σ' →
      ∃ U : H ≃ₗᵢ[ℂ] H', ∀ g ∈ Formalism.MainNotions.S.UJset ε, ∀ v, U (σ g v) = σ' g (U v)
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Conventions and normalizations: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:BernsteinUnitaryProductIrreducible

- Declaration: `GlobalTheory.Published.BernsteinUnitaryProductIrreducible` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/BernsteinUnitaryProductIrreducible.lean:10); route consumers 45; reconciliation class N ; archive proof: unconditional.
- Status: **MISMATCH_REPAIRABLE** (confidence medium)
- Source: Tadic, Classification of unitary representations in irreducible representations of general linear group (non-archimedean case), Ann. Sci. ENS (4) 19 (1986) 335-382 (Theorem D); primary source Bernstein, P-invariant distributions on GL(N) ..., LNM 1041 (1984) not opened (paywalled)
- Location: Tadic Thm D(i)+(ii), pp.338-339
- Imported statement (Lean, verbatim):

```lean
def BernsteinUnitaryProductIrreducible : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k]
    (r t : ℕ) (V W : Type) [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
    (π₁ : Representation ℂ (GL (Fin r) k) V) (π₂ : Representation ℂ (GL (Fin t) k) W),
    IsSmooth π₁ → π₁.IsIrreducible → IsUnitarisable π₁ →
    IsSmooth π₂ → π₂.IsIrreducible → IsUnitarisable π₂ →
    (prod₂ π₁ π₂).IsIrreducible
```
- Comparison and deduction: For char k = 0: pi_1, pi_2 irreducible unitarizable are products of elements of B (D(ii)); pi_1 x pi_2 is then a product of elements of B, irreducible by D(i).
- Conventions and normalizations: The Lean statement has no CharZero hypothesis (any non-archimedean local field). Tadic's unconditional proof is for char 0. Bernstein 1984 was not opened, so the positive-characteristic case is unsupported here.
- Manuscript consequence: additional hypothesis already satisfied: every route use is at completions of number fields (char 0); add CharZero k to the cited form, or open Bernstein LNM 1041

### PUB:LanglandsExhaustionGL

- Declaration: `GlobalTheory.Published.LanglandsExhaustionGL` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/LanglandsExhaustionGL.lean:10); route consumers 32; reconciliation class L PCVB-E-14; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: as StandardCosocleGL
- Location: as StandardCosocleGL
- Imported statement (Lean, verbatim):

```lean
def LanglandsExhaustionGL : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] [CharZero k]
    (x : IrrGL k), ∃ 𝔪 : Multiset (Segment k), IsL 𝔪 x.rep
```
- What remains / notes: Every irreducible is an L-form quotient. Same missing source.
- Conventions and normalizations: as StandardCosocleGL
- Manuscript consequence: citation correction

### PUB:JacquetShalikaRigidity

- Declaration: `GlobalTheory.Published.JacquetShalikaRigidity` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/StrongMultiplicityOne.lean:189); route consumers 32; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Jacquet-Shalika, On Euler products and the classification of automorphic forms II, Amer. J. Math. 103 (1981)
- Location: Theorem 4.4 (isobaric strong multiplicity one)
- Imported statement (Lean, verbatim):

```lean
def JacquetShalikaRigidity : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (ι κ : Type) [Fintype ι] [Fintype κ]
    (m : ι → ℕ) (m' : κ → ℕ) (π : ∀ i, CG E (m i)) (π' : ∀ j, CG E (m' j)),
    (∀ i, 1 ≤ m i) → (∀ j, 1 ≤ m' j) →
    (∀ᶠ w : HeightOneSpectrum (𝓞 E) in Filter.cofinite, ∃ (B : ι → Multiset ℂˣ) (B' : κ → Multiset ℂˣ),
      (∀ i, (π i).HasSat w (B i)) ∧ (∀ j, (π' j).HasSat w (B' j)) ∧ ∑ i, B i = ∑ j, B' j) →
    ∃ s : ι ≃ κ, ∀ i, (⟨m i, π i⟩ : Σ a, CG E a) = ⟨m' (s i), π' (s i)⟩
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Conventions and normalizations: Lean compares Satake multisets almost everywhere and concludes equality of the multisets of cuspidal constituents (with ranks); matches JS 4.4 shape.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:LanglandsMultisegments

- Declaration: `GlobalTheory.Published.LanglandsMultisegments` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/LanglandsMultisegments.lean:10); route consumers 31; reconciliation class L PCVB-E-14; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: as StandardCosocleGL
- Location: as StandardCosocleGL
- Imported statement (Lean, verbatim):

```lean
def LanglandsMultisegments : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] [CharZero k],
    (∀ (𝔪 𝔫 : Multiset (Segment k)) (x : IrrGL k), IsL 𝔪 x.rep → IsL 𝔫 x.rep → 𝔪 = 𝔫) ∧
    ∀ (𝔪 𝔫 : Multiset (Segment k)) (x : Fin 2 → IrrGL k) (y : IrrGL k) (hd : ∑ a, (x a).1 = y.1),
      IsL 𝔪 (x 0).rep → IsL 𝔫 (x 1).rep → IsL (𝔪 + 𝔫) y.rep → IsSubquotient y.rep (prodIrr x hd)
```
- What remains / notes: Uniqueness of the L-multisegment and L(m+n) a subquotient of L(m) x L(n). Same missing source (the <Delta>-form analogue is Z80 6.1(b) and 7.1).
- Conventions and normalizations: as StandardCosocleGL
- Manuscript consequence: citation correction

### PUB:DepthZeroJacquetInjective

- Declaration: `GlobalTheory.Published.DepthZeroJacquetInjective` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisGeometry₂/DepthZeroJacquetInjective.lean:10); route consumers 30; reconciliation class L PCVB-E-14; archive proof: unconditional.
- Status: **TRANSFER_TO_S3**
- Source: Moy-Prasad, Comment. Math. Helv. 71 (1996)

- Imported statement (Lean, verbatim):

```lean
def DepthZeroJacquetInjective : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] (n s : ℕ) (d : Fin s → ℕ)
    (e : (Σ a, Fin (d a)) ≃ Fin n) (π : Irr k n) (v : π.V),
    v ∈ fixed π.π (KOne k (Fin n) ⊔ (unipRad k e ⊓ KO k (Fin n))) →
    (Submodule.Quotient.mk v : Jacquet π.π (unipRad k e)) = 0 → v = 0
```
- What remains / notes: Depth-zero / Moy-Prasad statements under PCVB-E-14; family S3 (depth-zero types, LLC). Not audited by S1.

### PUB:CuspTraceClass

- Declaration: `GlobalTheory.Published.CuspTraceClass` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/CuspDiscreteDecompositionOfTraceClass.lean:21); route consumers 29; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995); Gelfand-Graev-Piatetski-Shapiro (1969)
- Location: MW95 I.2.? / Gelfand-PS: R(f) on L^2_cusp is trace class for f in C_c^infty
- Imported statement (Lean, verbatim):

```lean
def CuspTraceClass : Prop :=
  ∀ (D : D7) (V : HSp D) (μ : Measure (GA D V)) [μ.IsHaarMeasure] [μ.IsMulRightInvariant],
    ∀ f ∈ CcGA V, IsTraceClass (RcuspOp V μ f)
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Conventions and normalizations: Lean f in CcGA V (compactly supported smooth) for U(V); check smoothness class.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:GelfandKazhdanDual

- Declaration: `GlobalTheory.Published.GelfandKazhdanDual` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisGeometry₂/GelfandKazhdanDual.lean:10); route consumers 29; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Gelfand-Kazhdan (1975); Bernstein-Zelevinsky, Russian Math. Surveys 31:3 (1976) section 7
- Location: pi~ = pi o (transpose-inverse) locally, globalized by multiplicity one
- Imported statement (Lean, verbatim):

```lean
def GelfandKazhdanDual : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (n : ℕ) (π : CuspSub E n), Paired π π invTOp
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Conventions and normalizations: Lean Paired pi pi invTOp: confirm the pairing is the global integral pairing.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:GeometricLemmaFiltration

- Declaration: `GlobalTheory.Published.GeometricLemmaFiltration` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/GeometricLemmaFiltration.lean:6); route consumers 26; reconciliation class L PCVB-Fth-6; archive proof: unconditional.
- Status: **VERIFIED_EXACT** (confidence high)
- Source: Zelevinsky, Induced representations of reductive p-adic groups II. On irreducible representations of GL(n), Ann. Sci. ENS (4) 13 (1980) 165-210
- Location: Theorem 1.2 (p.170) and 1.3 (p.171); special case of BZ77 Lemma 2.12
- Imported statement (Lean, verbatim):

```lean
def GeometricLemmaFiltration : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k],
    GlobalTheory.SmGL.JacquetOfInducedFiltration k
```
- Comparison and deduction: Z80 1.3: there is an ordering w_1..w_k of W^{beta,gamma} (independent of rho) and, for every smooth rho, a filtration 0=tau_0<...<tau_k=r o i(rho) with tau_i/tau_{i-1} = F_{w_i}(rho), F_w = i o w o r. Z80 1.6 identifies W^{beta,gamma} with the size matrices (row sums n_i, column sums m_j), which is the Lean SizeMatrix; cellFunctor = relInd o swapBlocks o relJac is F_w. Arbitrary bijections e, e' and block identifications f, g are conjugations by permutation matrices, which do not change isomorphism classes.
- Conventions and normalizations: Lean parInd is normalized (twist by deltaHalf, modExp = sum_{b>a}|m_b| - sum_{b<a}|m_b| for the upper block parabolic) and jac is normalized (twist by deltaHalf^{-1}); Z80 uses the normalized functors of BZ77 1.8-1.9. Match.
- Manuscript consequence: citation correction only (cite Z80 Thm 1.2 and 1.3)

### PUB:DixmierMalliavinFactorisation

- Declaration: `GlobalTheory.Published.DixmierMalliavinFactorisation` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/IsClosedEmbeddingOfLocallyCompact.lean:14); route consumers 26; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Dixmier-Malliavin, Bull. Sci. Math. 102 (1978) 305-330
- Location: Theoreme 3.3
- Imported statement (Lean, verbatim):

```lean
def DixmierMalliavinFactorisation : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [MeasurableSpace G] [BorelSpace G]
    (n : Type) [Fintype n] [DecidableEq n] (ι : G →* Matrix n n ℂ),
    Topology.IsClosedEmbedding (ι.toHomUnits : G → GL n ℂ) →
    ∀ (μ : Measure G) [μ.IsHaarMeasure], ∀ V ∈ 𝓝 (1 : G), ∀ f ∈ CcMat ι,
      ∃ (N : ℕ) (g h : Fin N → G → ℂ),
        (∀ i, g i ∈ CcMat ι ∧ h i ∈ CcMat ι ∧ tsupport (g i) ⊆ V ∧ tsupport (h i) ⊆ tsupport f) ∧
        f = ∑ i, conv μ (g i) (h i)
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Conventions and normalizations: Lean: G with closed embedding into GL_n(C) (a linear Lie group), f in C_c^infty pulled back from matrices; finite sum of convolutions g_i*h_i with supports in V and in supp f.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:SegmentRepresentation

- Declaration: `GlobalTheory.Published.SegmentRepresentation` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/SegmentRepresentation.lean:15); route consumers 22; reconciliation class F PCVB-E-14; archive proof: unconditional.
- Status: **VERIFIED_EXACT** (confidence high)
- Source: Zelevinsky, Induced representations of reductive p-adic groups II. On irreducible representations of GL(n), Ann. Sci. ENS (4) 13 (1980) 165-210
- Location: 3.1 (pp.180-181), with 2.10
- Imported statement (Lean, verbatim):

```lean
def SegmentRepresentation : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k]
    (d l : ℕ), 0 < d → 0 < l → ∀ σ : IrrRep (GL (Fin d) k), IsCuspidal σ.ρ →
      ∃ S : Subrepresentation (multiProd (consecBlocks l d) (segTerm σ.ρ l)),
        S.toRepresentation.IsIrreducible ∧
        (∀ S' : Subrepresentation (multiProd (consecBlocks l d) (segTerm σ.ρ l)),
          S'.toRepresentation.IsIrreducible → S' = S) ∧
        Nonempty ((jac (consecBlocks l d) S.toRepresentation).Equiv (piTensor (segTerm σ.ρ l)))
```
- Comparison and deduction: Z80 3.1: for a segment Delta=[rho, nu^{l-1} rho], <Delta> is the irreducible representation with r(<Delta>) = rho (x) nu rho (x)...(x) nu^{l-1} rho, equivalently the unique irreducible submodule of rho x nu rho x ... x nu^{l-1} rho. Lean segTerm a = sigma (x) |det|^a, increasing in a, with consecBlocks the standard blocks: same statement (existence, uniqueness of the irreducible subrepresentation, Jacquet module).
- Conventions and normalizations: normalized r and i in both; nu = |det| in both; increasing order of exponents matches.
- Manuscript consequence: citation correction only

### PUB:UnlinkedProductIrreducible

- Declaration: `GlobalTheory.Published.UnlinkedProductIrreducible` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisGeometry₂/UnlinkedProductIrreducible.lean:10); route consumers 22; reconciliation class F PCVB-E-14; archive proof: unconditional.
- Status: **VERIFIED_DERIVED** (confidence high)
- Source: Zelevinsky, Induced representations of reductive p-adic groups II. On irreducible representations of GL(n), Ann. Sci. ENS (4) 13 (1980) 165-210
- Location: 6.1(c), 6.5 (pp.188-189), 8.6 Proposition (pp.196-197), 1.1(c)
- Imported statement (Lean, verbatim):

```lean
def UnlinkedProductIrreducible : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] (r t s s' : ℕ)
    (π₁ : Irr k r) (π₂ : Irr k t) (d : Fin s → ℕ) (d' : Fin s' → ℕ) (σ : ∀ a, Irr k (d a)) (σ' : ∀ b, Irr k (d' b)),
    IsCuspSupport π₁.π d (fun a => (σ a).π) → IsCuspSupport π₂.π d' (fun b => (σ' b).π) →
    (∀ a b (h : d a = d' b) (α : ℂˣ),
      ¬ Nonempty ((h ▸ σ a : Irr k (d' b)).π.Equiv (twist (σ' b).π (detChar (Fin (d' b)) (unrChar k α))))) →
    (prod₂ π₁.π π₂.π).IsIrreducible
```
- Comparison and deduction: The hypothesis says no cuspidal sigma_a in supp(pi_1) is an unramified twist of any sigma'_b in supp(pi_2); in particular the straight lines Pi = {nu^k rho} meeting supp(pi_1) and supp(pi_2) are disjoint. Write pi_1 = <a>, pi_2 = <b> (6.1(c)) and split a, b along lines. By 8.6, <a> = prod over lines of <a_Pi>, <b> similarly, and <a+b> = product over all lines, which is irreducible. Transitivity of induction (1.1(c)) identifies pi_1 x pi_2 with that product.
- Conventions and normalizations: hypothesis in Lean (all unramified twists, alpha in C^x) is stronger than the straight-line condition (nu^k, k in Z); harmless.
- Manuscript consequence: citation correction only

### PUB:GenericUnitaryDualGL

- Declaration: `GlobalTheory.Published.GenericUnitaryDualGL` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/IsComplementaryProductOfIsCuspidal.lean:29); route consumers 22; reconciliation class N ; archive proof: unconditional.
- Status: **VERIFIED_DERIVED** (confidence medium)
- Source: Tadic, Classification of unitary representations in irreducible representations of general linear group (non-archimedean case), Ann. Sci. ENS (4) 19 (1986) 335-382
- Location: Theorem D (pp.338-339) with Z80 9.7 (pp.198-199)
- Imported statement (Lean, verbatim):

```lean
def GenericUnitaryDualGL : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] [CharZero k]
    (N : ℕ) (V : Type) [AddCommGroup V] [Module ℂ V] (π : Representation ℂ (GL (Fin N) k) V),
    IsSmooth π → π.IsIrreducible → IsUnitarisable π → IsGeneric π → GenericUnitary.IsComplementaryProduct π
```
- Comparison and deduction: By Thm D(ii), pi = pi_1 x...x pi_k, pi_i in B. If pi is generic, each factor is generic (a product is non-degenerate iff each factor is, Z80 9.7 via 9.12/derivatives), and u(delta,n) is non-degenerate iff n = 1 (its Zelevinsky dual multisegment has n segments; Z80 9.7(b)). So every factor is delta or nu^alpha delta x nu^{-alpha} delta, which is the Lean complementary-product form.
- Conventions and normalizations: char 0 as UnitaryDualGL; genericity bridge as GenericUnlinkedGL.
- Manuscript consequence: citation correction only

### PUB:FlathFactorisation

- Declaration: `GlobalTheory.Published.FlathFactorisation` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/ExistsFactorisationCuspidal.lean:36); route consumers 22; reconciliation class A GC-1.2; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Flath, Decomposition of representations into tensor products, Corvallis PSPM 33.1 (1979)
- Location: tensor product theorem
- Imported statement (Lean, verbatim):

```lean
def FlathFactorisation : Prop :=
  ∀ (F E : Type) [Field F] [NumberField F] [Field E] [NumberField E] [Algebra F E] (σ : E →ₐ[F] E), IsCMExt F E σ →
    ∀ (n : ℕ) (J : Matrix (Fin n) (Fin n) E), IsHermND σ J →
      ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] (π : GAd σ J →* (H →L[ℂ] H)), IsIrrUnitary π →
        ∃ (R : ∀ v, IrrU (GPl σ J v)) (ξ : ∀ v, (R v).H) (B : (∀ v, (R v).H) → H), Flath.IsUnramFactorisation R ξ π B
```
- What remains / notes: not opened: paywalled (no institutional access in this session) (AMS ebook)
- Conventions and normalizations: Lean takes an arbitrary irreducible UNITARY representation of U(V)(A_F) (no admissibility hypothesis). Flath's main theorem is for irreducible admissible representations; the unitary version needs G(A) type I / (G_v,K_v) Gelfand pairs at almost all v. Check that the cited source covers the unitary form, or add admissibility.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:DepthZeroSupport

- Declaration: `GlobalTheory.Published.DepthZeroSupport` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/DepthZeroSupport.lean:12); route consumers 21; reconciliation class L PCVB-E-14; archive proof: unconditional.
- Status: **TRANSFER_TO_S3**
- Source: Moy-Prasad, Comment. Math. Helv. 71 (1996)

- Imported statement (Lean, verbatim):

```lean
def DepthZeroSupport : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] (n : ℕ) (π : Irr k n)
    (s : ℕ) (d : Fin s → ℕ) (σ : ∀ a, Irr k (d a)), IsCuspSupport π.π d (fun a => (σ a).π) →
    (∃ v ∈ fixed π.π (KOne k (Fin n)), v ≠ 0) → ∀ a, ∃ v ∈ fixed (σ a).π (KOne k (Fin (d a))), v ≠ 0
```
- What remains / notes: Depth-zero / Moy-Prasad statements under PCVB-E-14; family S3 (depth-zero types, LLC). Not audited by S1.

### PUB:DiscreteSeriesUpqExists

- Declaration: `GlobalTheory.Published.DiscreteSeriesUpqExists` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/DiscreteSeriesUpqExistsIffDsExists.lean:11); route consumers 18; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1966 Thm 16; Hecht-Schmid, Invent. Math. 31 (1975) (lowest K-type)
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def DiscreteSeriesUpqExists : Prop :=
  ∀ (N : ℕ) (ε : Fin N → Bool) (lam : Fin N → ℝ),
    (StrictAnti lam ∧ ∀ a, ∃ m : ℤ, lam a - ((N : ℝ) - 1) / 2 = (m : ℝ)) →
    ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H)
      (σ : Matrix (Fin N) (Fin N) ℂ → (H →L[ℂ] H)),
      CompleteSpace H ∧ Nontrivial H ∧
      IsURepOn {g | gᴴ * Jm ε * g = Jm ε} σ ∧
      IsIrredOn {g | gᴴ * Jm ε * g = Jm ε} σ ∧
      (∀ v w : H, MemLp (coefOn (ε := ε) σ v w) 2 (muG ε)) ∧
      (∃ S : Submodule ℂ H, IsKTypeOf ε σ (lam + rhoN ε - rhoC ε) S) ∧
      ∀ (μ : Fin N → ℝ) (S : Submodule ℂ H), IsKTypeOf ε σ μ S →
        nsq (lam + rhoN ε - rhoC ε + (2 : ℝ) • rhoC ε) ≤ nsq (μ + (2 : ℝ) • rhoC ε)
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Conventions and normalizations: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:FormalDegreeCompactDual

- Declaration: `GlobalTheory.Published.FormalDegreeCompactDual` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/FormalDegreeCompactDualIff.lean:8); route consumers 18; reconciliation class L PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1966 (formal degree); Atiyah-Schmid
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def FormalDegreeCompactDual : Prop :=
  ∀ (cd : CDHaar) (sc : ∀ n : ℕ, (Fin n → Bool) → NNReal),
    (∀ (n : ℕ) (ε : Fin n → Bool) (P Q : ℕ) (e : Fin P ⊕ Fin Q ≃ Fin n),
      (∀ i, ε (e (Sum.inl i)) = true) → (∀ j, ε (e (Sum.inr j)) = false) →
      ∀ A : Set (Formalism.REAL.UJ ε), MeasurableSet A →
        ((sc n ε : ENNReal) • Formalism.REAL.muG ε) A =
          cd.cd P Q {g | ∃ a ∈ A, umat a = Matrix.reindex e e (UpqT.mat g)}) →
    ∀ (N : ℕ) (ε : Fin N → Bool) (lam : Fin N → ℝ),
      (StrictAnti lam ∧ ∀ a, ∃ m : ℤ, lam a - ((N : ℝ) - 1) / 2 = (m : ℝ)) →
      ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
        (σ : Matrix (Fin N) (Fin N) ℂ → (H →L[ℂ] H)) (w : H), IsDS ε lam σ → w ≠ 0 →
        ‖w‖ ^ 4 / ∫ g, ‖inner ℂ w (σ (umat g) w)‖ ^ 2 ∂((sc N ε : ENNReal) • Formalism.REAL.muG ε) =
          (∏ a : Fin N, ∏ b ∈ Finset.univ.filter (fun b : Fin N => a < b), |lam a - lam b|) /
            ∏ a : Fin N, ∏ b ∈ Finset.univ.filter (fun b : Fin N => a < b),
              (((b : ℕ) : ℝ) - ((a : ℕ) : ℝ))
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Conventions and normalizations: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:LocalConverseGL

- Declaration: `GlobalTheory.Published.LocalConverseGL` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/LocalConverseGL.lean:12); route consumers 16; reconciliation class N ; archive proof: unconditional.
- Status: **VERIFIED_DERIVED** (confidence medium)
- Source: Henniart, Caracterisation de la correspondance de Langlands locale par les facteurs epsilon de paires, Invent. Math. 113 (1993) 339-350
- Location: Theoreme 1.1 (p.340)
- Imported statement (Lean, verbatim):

```lean
def LocalConverseGL : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] [CharZero k]
    (ψ : AddChar k Circle), Continuous ψ → ψ ≠ 1 → ∀ (m : ℕ), 0 < m →
    ∀ π₁ π₂ : IrrRep (GL (Fin (m + 1)) k), IsCuspidal π₁.ρ → IsCuspidal π₂.ρ →
      (∀ τ : IrrRep (GL (Fin m) k), ∃ e : ℂ, HasPairEps ψ π₁.ρ τ.ρ e ∧ HasPairEps ψ π₂.ρ τ.ρ e) →
      Nonempty (π₁.ρ.Equiv π₂.ρ)
```
- Comparison and deduction: Henniart Thm 1.1: n>=2, pi, pi' irreducible admissible generic reps of GL_n(F); if gamma(pi x tau,s,psi)=gamma(pi' x tau,s,psi) for every irreducible admissible generic tau of GL_{n-1}(F), then pi = pi'. Bridge to Lean (n = m+1): (1) cuspidal implies generic. (2) For non-generic tau the Lean hypothesis HasPairEps is vacuous (only l'=0). (3) For generic tau: IsInvIntegral = right GL_m-invariant functional on C_c^infty(N_m\GL_m) (test functions); such functionals are multiples of the invariant integral. For pi cuspidal, W(diag(g,1)) is compactly supported mod N, so g -> W(diag(g,1))W'(g) and the tilde version are test functions, and the Lean identity is the JPSS n x (n-1) functional equation at s=1/2 (for m=n-1, w_{n,m}=1, no extra unipotent integral). Hence HasPairEps(e) iff e = c(tau) gamma(1/2, pi x tau, psi), c(tau) independent of pi. (4) Replacing tau by tau|det|^t gives equality for all s. So the Lean hypothesis is Henniart's.
- Conventions and normalizations: gamma vs epsilon: for cuspidal pi on GL_{m+1} and tau on GL_m, L-factors are 1. Any convention difference in JPSS's sign omega_tau(-1)^{n-1} or the long element is a factor independent of pi and cancels. JPSS (Amer. J. Math. 105 (1983)) was not opened; the functional-equation form is recalled.
- Manuscript consequence: citation correction only

### PUB:AdmissibleReal

- Declaration: `UpperTheory.V.Published.AdmissibleReal` (Development/AutomorphicArithmetic/AutomorphicVarieties/PublishedTheorems/GelfandKazhdanReal.lean:107); route consumers 15; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra, Automorphic forms on semisimple Lie groups, LNM 62 (1968); Borel-Jacquet (Corvallis) 4.3
- Location: finite multiplicity of K-types in a cuspidal automorphic representation of GL_a over totally real F
- Imported statement (Lean, verbatim):

```lean
def AdmissibleReal : Prop :=
  ∀ (F : Type) [Field F] [NumberField F] [IsTotallyReal F] (a : ℕ) (π : TR.CuspSub F a)
    (U : Subgroup (GL (Fin a) (Af F))), IsOpen (U : Set (GL (Fin a) (Af F))) →
    ∀ (d : ℕ) (ξ : TR.Kinf F a →* Matrix (Fin d) (Fin d) ℂ), ∃ W : Submodule ℂ π.V, FiniteDimensional ℂ W ∧
      ∀ f : (Fin d → ℂ) →ₗ[ℂ] π.V, (∀ k v, f (ξ k *ᵥ v) = π.op (.cpt k) (f v)) → (∀ u ∈ U, ∀ v, π.finPart u (f v) = f v) →
        LinearMap.range f ≤ W
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:InducedSimpleLowestAlcove

- Declaration: `GlobalTheory.Published.InducedSimpleLowestAlcove` (Development/AbelianVarietyTheory/PublishedTheorems/GlobalTheta/WeylDualWeylLatticesAgreeOfLowestAlcove.lean:19); route consumers 15; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Jantzen, Representations of Algebraic Groups, 2nd ed. (2003)
- Location: II.5.6 (H^0(lambda) simple for lambda in the closure of the lowest alcove)
- Imported statement (Lean, verbatim):

```lean
def InducedSimpleLowestAlcove : Prop :=
  ∀ (p : ℕ), p.Prime → ∀ (k : Type) [Field k] [CharP k p] (N : ℕ) (lam : DomWeight N),
    (∀ i j : Fin N, i < j → lam.w i - lam.w j + ((j : ℕ) - (i : ℕ) : ℤ) ≤ (p : ℤ)) →
    nablaSq k N lam ≠ ⊥ ∧
      ∀ M : Submodule k (MvPolynomial (Fin N × Fin N) k), M ≤ nablaSq k N lam →
        IsGLSubmodule k N lam M → M = ⊥ ∨ M = nablaSq k N lam
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Conventions and normalizations: Lean condition lambda_i - lambda_j + (j-i) <= p for i<j is <lambda+rho, alpha^vee> <= p for positive roots of GL_N: the closed lowest alcove, as in II.5.6.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:BrauerDegreeZero

- Declaration: `GlobalTheory.Published.BrauerDegreeZero` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/BrauerDegreeZero.lean:12); route consumers 15; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Serre, Linear Representations of Finite Groups, ch. 10
- Location: Brauer's induction theorem (Thm 19/20) and its degree-zero corollary
- Imported statement (Lean, verbatim):

```lean
def BrauerDegreeZero : Prop :=
  ∀ (G : Type) [Group G] [Fintype G] (V : Type) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (ρ : Representation ℂ G V),
    ∃ (r : ℕ) (H : Fin r → Subgroup G) (χ : ∀ i, H i →* ℂˣ) (c : Fin r → ℤ), ∀ g : G,
      LinearMap.trace ℂ V (ρ g) - (Module.finrank ℂ V : ℂ) =
        ∑ i, (c i : ℂ) * (indFun (H i) (fun x => (χ i x : ℂ)) g - indFun (H i) (fun _ => 1) g)
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Conventions and normalizations: Lean needs chi - dim(V)*1 in span_Z{Ind_H(chi_H) - Ind_H(1)}; this is not Brauer's theorem verbatim (Brauer gives chi = sum c_i Ind chi_i). The degree-zero form must be located (e.g. Serre ch.10 corollary or Tate, Corvallis 'Number theoretic background' 1.?) or derived.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:SchurOrthogonalitySquareIntegrable

- Declaration: `GlobalTheory.Published.SchurOrthogonalitySquareIntegrable` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/SchurOrthogonalitySquareIntegrable.lean:14); route consumers 15; reconciliation class L PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Godement 1948; Dixmier, C*-algebras 14.3
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def SchurOrthogonalitySquareIntegrable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure] [μ.Regular]
    [μ.IsMulRightInvariant]
    (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (π : G →* (H →L[ℂ] H)),
    (∀ g v, ‖π g v‖ = ‖v‖) →
    (∀ v, Continuous fun g => π g v) →
    (∀ S : Submodule ℂ H, IsClosed (S : Set H) → (∀ g, ∀ v ∈ S, π g v ∈ S) → S = ⊥ ∨ S = ⊤) →
    (∃ v₀ w₀ : H, v₀ ≠ 0 ∧ w₀ ≠ 0 ∧ MemLp (fun g => ⟪w₀, π g v₀⟫_ℂ) 2 μ) →
    (∀ v w : H, MemLp (fun g => ⟪w, π g v⟫_ℂ) 2 μ) ∧
    ∃ d : ℝ, 0 < d ∧ ∀ v w v' w' : H,
      Integrable (fun g => ⟪w, π g v⟫_ℂ * star ⟪w', π g v'⟫_ℂ) μ ∧
      ∫ g, ⟪w, π g v⟫_ℂ * star ⟪w', π g v'⟫_ℂ ∂μ = ⟪v', v⟫_ℂ * ⟪w, w'⟫_ℂ / (d : ℂ)
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:CuspFormsBoundedGL

- Declaration: `GlobalTheory.Published.CuspFormsBoundedGL` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/CuspDiscreteDecompositionGL.lean:113); route consumers 14; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995)
- Location: MW95 I.2.18 for GL_a with |phi| invariant under the split centre
- Imported statement (Lean, verbatim):

```lean
def CuspFormsBoundedGL : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (a : ℕ) (φ : Sm E a), IsCuspForm φ →
    (∀ t g, ‖φ.1 (splitCentre E a t * g)‖ = ‖φ.1 g‖) → ∃ C : ℝ, ∀ g, ‖φ.1 g‖ ≤ C
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:JacquetShalikaBound

- Declaration: `GlobalTheory.Published.JacquetShalikaBound` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/StrongMultiplicityOne.lean:197); route consumers 14; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Jacquet-Shalika, On Euler products ... I, Amer. J. Math. 103 (1981)
- Location: Corollary 2.5: q^{-1/2} < |alpha| < q^{1/2}
- Imported statement (Lean, verbatim):

```lean
def JacquetShalikaBound : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (a : ℕ) (π : CG E a), π.IsUnitary →
    ∀ (w : HeightOneSpectrum (𝓞 E)) (B : Multiset ℂˣ), π.HasSat w B → ∀ α ∈ B,
      (Ideal.absNorm w.asIdeal : ℝ) ^ (-(1 / 2) : ℝ) < ‖(α : ℂ)‖ ∧ ‖(α : ℂ)‖ < (Ideal.absNorm w.asIdeal : ℝ) ^ (1 / 2 : ℝ)
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Conventions and normalizations: Lean hypothesis pi.IsUnitary on CG E a: confirm it means unitary cuspidal (generic) as in JS.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:DepthZeroInduction

- Declaration: `GlobalTheory.Published.DepthZeroInduction` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/DepthZeroInduction.lean:10); route consumers 13; reconciliation class L PCVB-E-14; archive proof: unconditional.
- Status: **TRANSFER_TO_S3**
- Source: Moy-Prasad, Comment. Math. Helv. 71 (1996)

- Imported statement (Lean, verbatim):

```lean
def DepthZeroInduction : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] [CharZero k]
    (x : IrrGL k) (s : Multiset (IrrGL k)), HasSupport x.rep s →
    (∀ y ∈ s, fixed y.rep (KOne k (Fin y.1)) ≠ ⊥) → fixed x.rep (KOne k (Fin x.1)) ≠ ⊥
```
- What remains / notes: Depth-zero / Moy-Prasad statements under PCVB-E-14; family S3 (depth-zero types, LLC). Not audited by S1.

### PUB:CuspDecayBound

- Declaration: `GlobalTheory.Published.CuspDecayBound` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/UnifModGrowthOfIsUnifModerate.lean:17); route consumers 12; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995)
- Location: MW95 I.2.18 and its proof (uniform constants in terms of finitely many derivatives)
- Imported statement (Lean, verbatim):

```lean
def CuspDecayBound : Prop :=
  ∀ (D : D7) (θ : D.what₂.Tau → (Ainf D.host.F ⊗[D.host.F] D.host.E →+* ℂ)), IsInfFam θ →
    ∀ (V : HSp D) (U : Subgroup (GA D V)), IsOpen (U : Set (GA D V)) → ∀ A N : ℕ,
      ∃ (L : Finset (List (D.what₂.Tau × Matrix (Fin V.rank) (Fin V.rank) ℂ))) (C : ℝ),
        (∀ l ∈ L, ∀ p ∈ l, p.2 ∈ lieAt V p.1) ∧
        ∀ φ : GA D V → ℂ, IsAutFun V φ → (∀ k ∈ U, k ∈ GfC V → ∀ g, φ (g * k) = φ g) →
          (∀ (k : ℕ) (τs : Fin k → D.what₂.Tau) (Xs : Fin k → Matrix (Fin V.rank) (Fin V.rank) ℂ),
            (∀ i, Xs i ∈ lieAt V (τs i)) → ∀ g,
              ContDiff ℝ ∞ fun t : Fin k → ℝ => φ (g * (List.ofFn fun i => oneP θ V (τs i) (Xs i) (t i)).prod)) →
          (∀ l : List (D.what₂.Tau × Matrix (Fin V.rank) (Fin V.rank) ℂ), (∀ p ∈ l, p.2 ∈ lieAt V p.1) →
            ModGrowthExp V A (l.foldr (fun p f => Rder θ V p.1 p.2 f) φ)) →
          IsCuspFun V φ →
          ∀ c : List (D.what₂.Tau × Matrix (Fin V.rank) (Fin V.rank) ℂ) → ℝ,
            (∀ l ∈ L, ∀ g, ‖(l.foldr (fun p f => Rder θ V p.1 p.2 f) φ) g‖ ≤ c l * height V g ^ A) →
            ∀ g, ‖φ g‖ * quotHeight V g ^ N ≤ C * ∑ l ∈ L, c l
```
- What remains / notes: not opened: paywalled (no institutional access in this session). Lean asks for a uniform bound C*sum c_l in terms of finitely many derivative bounds; this quantitative form is stronger than the bare statement and must be read off the proof.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:GenericUnlinkedGL

- Declaration: `GlobalTheory.Published.GenericUnlinkedGL` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/GenericUnlinkedGL.lean:10); route consumers 11; reconciliation class L PCVB-E-14; archive proof: unconditional.
- Status: **VERIFIED_DERIVED** (confidence medium)
- Source: Zelevinsky, Induced representations of reductive p-adic groups II. On irreducible representations of GL(n), Ann. Sci. ENS (4) 13 (1980) 165-210
- Location: 9.1 (p.197), 9.7 Theorem (b) (pp.198-199); 'non-degenerate' as in BZ77
- Imported statement (Lean, verbatim):

```lean
def GenericUnlinkedGL : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] [CharZero k]
    (N : ℕ) (V : Type) [AddCommGroup V] [Module ℂ V] (π : Representation ℂ (GL (Fin N) k) V),
    IsSmooth π → π.IsIrreducible → IsGeneric π →
    ∃ (h : ℕ) (Δ : Fin h → Segment k) (x : Fin h → IrrGL k) (hd : ∑ a, (x a).1 = N),
      (∀ i j, i ≠ j → ¬ (Δ i).Linked (Δ j)) ∧ (∀ i, IsLSeg (Δ i) (x i).rep) ∧ Nonempty (π.Equiv (prodIrr x hd))
```
- Comparison and deduction: Z80 9.7(b): any non-degenerate irreducible omega is <D_1>^t x...x <D_r>^t with no two D_i linked, the multiset unique. Z80 9.1: <D>^t is the unique irreducible quotient of rho x nu rho x...x rho', which is the Lean IsLSeg (cosocle of the increasing segment product). Linked (Lean) = Z80 4.1.
- Conventions and normalizations: Bridge 'Z80 non-degenerate (highest derivative pi^{(n)} != 0)' = 'Lean IsGeneric (nonzero psi-Whittaker functional)' is the BZ77 identification of the highest derivative with the twisted Jacquet module; recalled, not re-read in this pass.
- Manuscript consequence: citation correction only

### PUB:DiscreteSeriesCoverExists

- Declaration: `GlobalTheory.Published.DiscreteSeriesCoverExists` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/DiscreteSeriesCoverExistsIff.lean:10); route consumers 11; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1966
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def DiscreteSeriesCoverExists : Prop :=
  ∀ (p q : ℕ) (T : GrpData p q) (lam : Ix p q → ℚ), IsParam lam → ∃ R : DSRep T, HasParam R lam
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Conventions and normalizations: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:GreenRegularCharacters

- Declaration: `GlobalTheory.Published.GreenRegularCharacters` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/GreenRegularCharacters.lean:13); route consumers 11; reconciliation class L PCVB-C-15; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Green 1955
- Location: as GreenCuspidal
- Imported statement (Lean, verbatim):

```lean
def GreenRegularCharacters : Prop :=
  ∀ (g : ℕ) [Fact g.Prime] (d : ℕ), 0 < d → ∀ (K : Type) [Field K] [Algebra (ZMod g) K], Module.finrank (ZMod g) K = d →
    ∃ τ : (Kˣ →* ℂˣ) → Gn g d → ℂ,
      (∀ θ, IsRegularChar g d θ → IsCusp (τ θ) ∧ τ θ 1 = ∏ i ∈ Finset.Ico 1 d, ((g : ℂ) ^ i - 1) ∧
        ∀ y : Gn g d, Irreducible (y : Mt g d).charpoly → ∀ z : Kˣ, aeval (z : K) (y : Mt g d).charpoly = 0 →
          τ θ y = (-1) ^ (d - 1) * ∑ i ∈ Finset.range d, ((θ (z ^ g ^ i) : ℂˣ) : ℂ)) ∧
      (∀ θ θ', IsRegularChar g d θ → IsRegularChar g d θ' → (τ θ = τ θ' ↔ ∃ i < d, θ' = θ ^ g ^ i)) ∧
      ∀ χ : Gn g d → ℂ, IsCusp χ → ∃ θ, IsRegularChar g d θ ∧ χ = τ θ
```
- What remains / notes: not opened in this pass (open access available; not reached) (Trans. AMS open archive)
- Conventions and normalizations: as GreenCuspidal
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:TotallyDisjointProductIrreducible

- Declaration: `GlobalTheory.Published.TotallyDisjointProductIrreducible` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisGeometry₂/TotallyDisjointProductIrreducible.lean:10); route consumers 10; reconciliation class F PCVB-E-14; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Bernstein-Zelevinsky, Induced representations of reductive p-adic groups I, Ann. Sci. ENS (4) 10 (1977) 441-472 Thm 4.2 (cuspidal case only); Zelevinsky, Induced representations of reductive p-adic groups II. On irreducible representations of GL(n), Ann. Sci. ENS (4) 13 (1980) 165-210
- Location: BZ77 Thm 4.2 (p.454) covers rho_1 x...x rho_r for CUSPIDAL rho_i only
- Imported statement (Lean, verbatim):

```lean
def TotallyDisjointProductIrreducible : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] (r t s s' : ℕ)
    (π₁ : Irr k r) (π₂ : Irr k t) (d : Fin s → ℕ) (d' : Fin s' → ℕ) (σ : ∀ a, Irr k (d a)) (σ' : ∀ b, Irr k (d' b)),
    IsCuspSupport π₁.π d (fun a => (σ a).π) → IsCuspSupport π₂.π d' (fun b => (σ' b).π) →
    (∀ a b (h : d a = d' b) (j : ℤ), |j| ≤ 1 →
      ¬ Nonempty ((h ▸ σ a : Irr k (d' b)).π.Equiv (twist (σ' b).π (detChar (Fin (d' b)) (absPow k (j : ℂ)))))) →
    (prod₂ π₁.π π₂.π).IsIrreducible
```
- What remains / notes: No located source states irreducibility of pi_1 x pi_2 for arbitrary irreducible pi_i whose cuspidal supports have no pair rho, rho' with rho' in {nu^{-1}rho, rho, nu rho}. Suggested proof: the hypothesis implies that no segment of the Zelevinsky multisegment of pi_1 is linked or juxtaposed with one of pi_2; a geometric-lemma argument (pi_1 (x) pi_2 occurs once in r(pi_1 x pi_2)) plus pi_1 x pi_2 = pi_2 x pi_1 then gives irreducibility. Needs a source or a written proof.
- Manuscript consequence: local proof insertion or citation

### PUB:LanglandsLemmaUnitary

- Declaration: `GlobalTheory.Published.LanglandsLemmaUnitary` (Development/AbelianVarietyTheory/PublishedTheorems/Divisors₂/LanglandsSquareIntegrable.lean:18); route consumers 10; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Langlands LNM 544 Lemma 3.7; Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995) I.3.4-I.3.5
- Location: cuspidal components along standard parabolics: existence/uniqueness, vanishing criterion, cuspidal exponents
- Imported statement (Lean, verbatim):

```lean
def LanglandsLemmaUnitary : Prop :=
  ∀ (F E : Type) [Field F] [NumberField F] [Field E] [NumberField E] [Algebra F E] (σ : E →ₐ[F] E), IsCMExt F E σ →
    ∀ (n : ℕ) (J : Matrix (Fin n) (Fin n) E), IsHermND σ J →
      ∀ (r : ℕ) (X Y : Matrix (Fin n) (Fin r) E), IsWittFrame σ J X Y →
        ∀ (K : Subgroup (GAd σ J)), IsMaxCpt σ J K →
          ∀ (T : Finset (Fin r)) (φ : GAd σ J → ℂ), IsAutOn σ J X Y T K φ →
            (∀ S, T ⊆ S → ∃! φc, IsCuspComp σ J X Y S K φ φc) ∧
            ((∀ S, T ⊆ S → IsCuspComp σ J X Y S K φ 0) → φ = 0) ∧
            (φ ≠ 0 → ∃ S, T ⊆ S ∧ ∃ s, IsCuspExp σ J X Y S K φ s)
```
- What remains / notes: Langlands LNM 544 (IAS retyped copy) was opened: Lemma 3.7 (pp.34-36) is the vanishing criterion in the classical Gamma\G setting; the adelic unitary-group form and the existence/uniqueness of cuspidal components (MW I.3.4) were not verified. not opened: paywalled (no institutional access in this session) for MW.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:DiscreteSeriesHermitianUnique

- Declaration: `GlobalTheory.Published.DiscreteSeriesHermitianUnique` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesHermitianUniqueOfClassification.lean:13); route consumers 10; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1966 + transport between forms
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def DiscreteSeriesHermitianUnique : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (lam : Fin n → ℝ), Formalism.QuantumDeterminants.IsHCParam lam →
    ∀ (J P P' : Matrix (Fin n) (Fin n) ℂ), IsUnit P → IsUnit P' →
      Pᴴ * Formalism.REAL.Jm ε * P = J → P'ᴴ * Formalism.REAL.Jm ε * P' = J →
    ∀ (H H' : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
      [NormedAddCommGroup H'] [InnerProductSpace ℂ H']
      (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)) (σ' : Matrix (Fin n) (Fin n) ℂ → (H' →L[ℂ] H')),
      Formalism.MainNotions.S.IsDS ε lam σ → Formalism.MainNotions.S.IsDS ε lam σ' →
      ∃ U : H' ≃ₗᵢ[ℂ] H, ∀ g ∈ Formalism.QuantumDeterminants.UH J, ∀ w,
        U (σ' (P' * g * P'⁻¹) w) = σ (P * g * P⁻¹) (U w)
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Conventions and normalizations: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:EisensteinIsotropicLine

- Declaration: `GlobalTheory.Published.EisensteinIsotropicLine` (Development/AbelianVarietyTheory/PublishedTheorems/Divisors₂/EisensteinIsotropicLine.lean:84); route consumers 9; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995) II.1, IV; Langlands LNM 544
- Location: Eisenstein series on U(V) induced from the line stabilizer: convergence for Re s > (n-1)/2, constant term with c(s), meromorphy, functional equation c(s)c(-s)=1
- Imported statement (Lean, verbatim):

```lean
def EisensteinIsotropicLine : Prop :=
  ∀ (F E : Type) [Field F] [NumberField F] [Field E] [NumberField E] [Algebra F E] (σ : E →ₐ[F] E), IsCMExt F E σ →
    Algebra.Unramified (𝓞 F) (𝓞 E) →
    ∀ (n : ℕ) (J : Matrix (Fin n) (Fin n) E), IsHermND σ J →
      ∀ (r : ℕ) (X Y : Matrix (Fin n) (Fin (r + 1)) E), IsWittFrame σ J X Y →
      ∀ (x y : Matrix (Fin n) (Fin 1) E), x = X.submatrix id (fun _ => 0) → y = Y.submatrix id (fun _ => 0) →
      ∀ (L : Submodule (𝓞 E) (Fin n → E)) (a : GL (Fin n) (AF F ⊗[F] E)), IsAdapted σ J X Y L a →
      ∀ h : GAd σ J → ℝ,
        (∀ g, ∃ p, ∃ l : (AF F ⊗[F] E)ˣ, (matHom _ σ J p).1 * adMat F x = l.1 • adMat F x ∧
          ∃ k ∈ levelAll σ J L a, g = p * k) →
        (∀ p, ∀ l : (AF F ⊗[F] E)ˣ, (matHom _ σ J p).1 * adMat F x = l.1 • adMat F x →
          ∀ k ∈ levelAll σ J L a, h (p * k) = absE F E l) →
      ∃ (Eis : ℂ → GAd σ J → ℂ) (c : ℂ → ℂ),
        (∀ T : Set (ratPts σ J), (∀ γ : ratPts σ J, ∃! t, t ∈ T ∧ ∃ l : (AF F ⊗[F] E)ˣ,
            (matHom _ σ J (γ * t⁻¹ : ratPts σ J).1).1 * adMat F x = l.1 • adMat F x) →
          ∀ s : ℂ, ((n : ℝ) - 1) / 2 < s.re → ∀ g,
            HasSum (fun t : T => (h (t.1.1 * g) : ℂ) ^ (s + ((n : ℂ) - 1) / 2)) (Eis s g)) ∧
        (∀ w ∈ ratPts σ J, (matHom _ σ J w).1 * adMat F y = adMat F x →
          ∀ (μ : Measure (unipRad σ J x)) (𝓕 : Set (unipRad σ J x)), μ.IsHaarMeasure →
            IsFundamentalDomain ((ratPts σ J).subgroupOf (unipRad σ J x)) 𝓕 μ → μ 𝓕 = 1 →
            ∀ s : ℂ, ((n : ℝ) - 1) / 2 < s.re → ∀ g,
              Integrable (fun u : unipRad σ J x => (h (w * u * g) : ℂ) ^ (s + ((n : ℂ) - 1) / 2)) μ ∧
              ∫ u : unipRad σ J x, (h (w * u * g) : ℂ) ^ (s + ((n : ℂ) - 1) / 2) ∂μ =
                c s * (h g : ℂ) ^ (-s + ((n : ℂ) - 1) / 2)) ∧
        MeromorphicOn c Set.univ ∧
        (∀ s₀ : ℂ, ∃ (k : ℕ) (U : Set ℂ) (H : ℂ → GAd σ J → ℂ), U ∈ 𝓝 s₀ ∧
          (∀ s ∈ U, s ≠ s₀ → ∀ g, H s g = (s - s₀) ^ k * Eis s g) ∧ (∀ s ∈ U, IsSmoothModerate σ J (H s)) ∧
          ∀ μ, IsModerateForm σ J μ → DifferentiableOn ℂ (fun s => μ (H s)) U) ∧
        ∀ s₀ : ℂ, ∀ᶠ s in 𝓝[≠] s₀, c s * c (-s) = 1 ∧ ∀ g, Eis s g = c s * Eis (-s) g
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Conventions and normalizations: convention-sensitive: s normalization (exponent s+(n-1)/2), Haar measure on the unipotent radical with vol(fundamental domain)=1, unramified E/F hypothesis.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:KFiniteVectorsUnitary

- Declaration: `GlobalTheory.Published.KFiniteVectorsUnitary` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/IsIrrKSubOfIsKTypeOf.lean:64); route consumers 9; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra, Representations of semisimple Lie groups I-III, Trans. AMS 75 (1953)
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def KFiniteVectorsUnitary : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    [Nontrivial H] (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)),
    IsURepOn (UJset ε) σ → IsIrredOn (UJset ε) σ →
    IsAdmissible ε σ ∧
    (∀ v : H, IsKFin ε σ v → AnalyticOnUJ ε fun g => σ g v) ∧
    Dense (kFinSub ε σ : Set H) ∧
    IsLieStable ε σ (kFinSub ε σ) ∧
    ∀ S : Submodule ℂ H, S ≤ kFinSub ε σ → IsLieStable ε σ S → S = ⊥ ∨ S = kFinSub ε σ
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:MoyPrasadJacquetIso

- Declaration: `GlobalTheory.Published.MoyPrasadJacquetIso` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisGeometry₂/MoyPrasadJacquetIsoTrivial.lean:10); route consumers 9; reconciliation class L PCVB-E-14; archive proof: unconditional.
- Status: **TRANSFER_TO_S3**
- Source: Moy-Prasad, Comment. Math. Helv. 71 (1996)

- Imported statement (Lean, verbatim):

```lean
def MoyPrasadJacquetIso : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] (n s : ℕ) (d : Fin s → ℕ)
    (e : (Σ a, Fin (d a)) ≃ Fin n) (V : Type) [AddCommGroup V] [Module ℂ V] (π : Representation ℂ (GL (Fin n) k) V),
    IsAdmissible π →
    Set.BijOn (fun v : V => (Submodule.Quotient.mk v : Jacquet π (unipRad k e)))
      (fixed π (KOne k (Fin n) ⊔ (unipRad k e ⊓ KO k (Fin n))))
      (fixed (jacU e π) ((KOne k (Fin n) ⊔ (unipRad k e ⊓ KO k (Fin n))).comap (leviEmb k e)))
```
- What remains / notes: Depth-zero / Moy-Prasad statements under PCVB-E-14; family S3 (depth-zero types, LLC). Not audited by S1.

### PUB:TemperedProductOfSquareIntegrable

- Declaration: `GlobalTheory.Published.TemperedProductOfSquareIntegrable` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisGeometry₂/TemperedProductOfSquareIntegrable.lean:9); route consumers 8; reconciliation class F PCVB-E-14; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: partial: Zelevinsky, Induced representations of reductive p-adic groups II. On irreducible representations of GL(n), Ann. Sci. ENS (4) 13 (1980) 165-210 9.3, 9.7(a)
- Location: Z80 9.7(a) gives irreducibility of products of unlinked <D>^t; unitary square-integrables with unitary central characters give nested, hence unlinked, segments
- Imported statement (Lean, verbatim):

```lean
def TemperedProductOfSquareIntegrable : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] [CharZero k] (N : ℕ), 1 ≤ N →
    ∀ (V : Type) [AddCommGroup V] [Module ℂ V] (π : Representation ℂ (GL (Fin N) k) V), IsSmooth π → π.IsIrreducible →
      (IsTemperedCoeff π ↔ ∃ (h : ℕ) (δ : Fin h → IrrGL k) (hd : ∑ i, (δ i).1 = N),
        (∀ i, 1 ≤ (δ i).1 ∧ IsSqIntCoeff (δ i).rep) ∧ Nonempty (π.Equiv (prodIrr δ hd)))
```
- What remains / notes: Missing: the characterization of temperedness (tempered irreducible = subrepresentation of unitary induction from square-integrable; Harish-Chandra / Silberger / Waldspurger 2003 Prop. III.4.1; or Jacquet 1977 for GL_n). Not opened.
- Conventions and normalizations: Lean IsTemperedCoeff and IsSqIntCoeff are coefficient conditions; must be matched to the source's definition of tempered.
- Manuscript consequence: citation correction

### PUB:StrongMultOneReal

- Declaration: `UpperTheory.V.Published.StrongMultOneReal` (Development/AutomorphicArithmetic/AutomorphicVarieties/PublishedTheorems/GelfandKazhdanReal.lean:96); route consumers 8; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Jacquet-Shalika 1981 II; Piatetski-Shapiro, Multiplicity one theorems (Corvallis 1979)
- Location: strong multiplicity one for cuspidal reps of GL_a over F
- Imported statement (Lean, verbatim):

```lean
def StrongMultOneReal : Prop :=
  ∀ (F : Type) [Field F] [NumberField F] [IsTotallyReal F] (a : ℕ), 1 ≤ a → ∀ π π' : TR.CuspSub F a,
    (∀ᶠ w : HeightOneSpectrum (𝓞 F) in Filter.cofinite, ∃ B, π.HasSat w B ∧ π'.HasSat w B) → π.Iso π'
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:GenericityGL

- Declaration: `GlobalTheory.Published.GenericityGL` (Development/AbelianVarietyTheory/PublishedTheorems/Divisors₂/IsGenericIffIsGenericFor.lean:176); route consumers 7; reconciliation class F PCVB-E-14; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Rodier, Whittaker models for admissible representations of reductive p-adic split groups, PSPM 26 (1973); BZ77
- Location: heredity of Whittaker functionals under parabolic induction
- Imported statement (Lean, verbatim):

```lean
def GenericityGL : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k]
    (ψ : AddChar k Circle), Continuous ψ → ψ ≠ 1 →
    ∀ (N c : ℕ) (m : Fin c → ℕ) (e : (Σ a, Fin (m a)) ≃ Fin N) (W : Type) [AddCommGroup W] [Module ℂ W]
      (ρ : Representation ℂ (Levi k fun a => Fin (m a)) W), IsSmooth ρ → GlobalTheory.Whittaker.IsGeneric ψ (parInd e ρ) →
      ∃ l : Module.Dual ℂ W, l ≠ 0 ∧ ∀ u : Levi k fun a => Fin (m a), (∀ a, u a ∈ unipB k (Fin (m a))) →
        ∀ v, l (ρ u v) = (∏ a, (ψ (superDiag (u a)) : ℂ)) * l v
```
- What remains / notes: Lean: if parInd(rho) is psi-generic then rho has a nonzero (Levi) psi-Whittaker functional. Not opened.
- Conventions and normalizations: Whittaker character conventions (superdiagonal sum) to be matched.
- Manuscript consequence: citation correction

### PUB:CuspDecaySobolev

- Declaration: `GlobalTheory.Published.CuspDecaySobolev` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/ExistsGrowthSobNeTopOfIsAutFunSm.lean:18); route consumers 7; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995)
- Location: MW95 I.2.18 proof (Sobolev-type uniform bound)
- Imported statement (Lean, verbatim):

```lean
def CuspDecaySobolev : Prop :=
  ∀ (D : D7) (θ : InfFam D), IsInfFam θ →
    ∀ (V : HSp D) (U : Subgroup (GA D V)), IsOpen (U : Set (GA D V)) → ∀ N M : ℕ,
      ∃ (d : ℕ) (C : ℝ≥0), ∀ φ : GA D V → ℂ, IsAutFun V φ → (∀ k ∈ U, k ∈ GfC V → ∀ g, φ (g * k) = φ g) →
        φ ∈ SmFun θ V → (∀ k, growthSob θ V k N φ ≠ ∞) → IsCuspFun V φ →
          decaySize V M φ ≤ C * growthSob θ V d N φ
```
- What remains / notes: not opened: paywalled (no institutional access in this session). Quantitative uniformity; check against the printed proof.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:CuspSemisimpleReal

- Declaration: `UpperTheory.V.Published.CuspSemisimpleReal` (Development/AutomorphicArithmetic/AutomorphicVarieties/PublishedTheorems/CuspSemisimpleReal.lean:81); route consumers 7; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995)
- Location: cusp forms with a Casimir eigenvalue lie in the span of cuspidal automorphic subrepresentations
- Imported statement (Lean, verbatim):

```lean
def CuspSemisimpleReal : Prop :=
  ∀ (F : Type) [Field F] [NumberField F] [IsTotallyReal F] (a : ℕ) (φ : TR.Sm F a), TR.IsCuspForm φ →
    (∃ s : ℂ, TR.lie F a (TR.oneL F a) φ = s • φ) → φ ∈ ⨆ π : TR.CuspSub F a, π.V
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:BorelCasselman

- Declaration: `GlobalTheory.Published.BorelCasselman` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/BorelCasselman.lean:10); route consumers 7; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Borel, Admissible representations of a semi-simple group over a local field with vectors fixed under an Iwahori subgroup, Invent. Math. 35 (1976)
- Location: Lemma 4.7 (V^I -> (V_N)^{T_0} bijective)
- Imported statement (Lean, verbatim):

```lean
def BorelCasselman : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k]
    (n : Type) [Fintype n] [DecidableEq n] [LinearOrder n]
    (V : Type) [AddCommGroup V] [Module ℂ V] (π : Representation ℂ (GL n k) V),
    IsAdmissible π → Function.Bijective (iwahoriProj π)
```
- What remains / notes: not opened in this pass (open access available; not reached) (GDZ)
- Conventions and normalizations: Jacquet module normalization (twist) irrelevant for bijectivity.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:GreenSeriesSt

- Declaration: `GlobalTheory.Published.GreenSeriesSt` (Development/AbelianVarietyTheory/PublishedTheorems/PublishedFoundations/GreenSeriesSt.lean:7); route consumers 7; reconciliation class L PCVB-C-15; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Green 1955
- Location: Green series
- Imported statement (Lean, verbatim):

```lean
def GreenSeriesSt : Prop :=
  ∀ (g : ℕ) [Fact g.Prime] (N : ℕ), ∃ τ : (ZMod g)[X] → GlobalTheory.BadShare.GG g N → ℂ, 0 < N → GlobalTheory.BadShare.IsSeries τ
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:DepthZeroCuspidalLL

- Declaration: `GlobalTheory.Published.DepthZeroCuspidalLL` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/DepthZeroCuspidalLL.lean:16); route consumers 7; reconciliation class L PCVB-E-14; archive proof: none found.
- Status: **TRANSFER_TO_S3**
- Source: Moy-Prasad, Comment. Math. Helv. 71 (1996)

- Imported statement (Lean, verbatim):

```lean
def DepthZeroCuspidalLL : Prop :=
  ∀ (E Ω : Type) [Field E] [NumberField E] [Field Ω] [Algebra E Ω] [IsAlgClosure E Ω] (A : ValuationSubring Ω)
    (w : HeightOneSpectrum (𝓞 E)) (h : IsPlaceOver A w) (rc : IrrGL (w.adicCompletion E) → WD h), IsRecLit h rc →
    ∀ x : IrrGL (w.adicCompletion E), x.IsCusp →
      (fixed x.rep (KOne (w.adicCompletion E) (Fin x.1)) ≠ ⊥ ↔ IsTameWD (rc x))
```
- What remains / notes: Depth-zero / Moy-Prasad statements under PCVB-E-14; family S3 (depth-zero types, LLC). Not audited by S1.

### PUB:UnitaryDualGL

- Declaration: `GlobalTheory.Published.UnitaryDualGL` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/IsSquareIntegrable.lean:26); route consumers 5; reconciliation class N ; archive proof: none found.
- Status: **VERIFIED_DERIVED** (confidence medium-high)
- Source: Tadic, Classification of unitary representations in irreducible representations of general linear group (non-archimedean case), Ann. Sci. ENS (4) 19 (1986) 335-382
- Location: Theorem D (pp.338-339), proved in sections 7-8 and, without the involution conjecture, in the Appendix for char F = 0
- Imported statement (Lean, verbatim):

```lean
def UnitaryDualGL : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k] [CharZero k]
    (N : ℕ) (V : Type) [AddCommGroup V] [Module ℂ V] (π : Representation ℂ (GL (Fin N) k) V),
    IsSmooth π → π.IsIrreducible → IsUnitarisable π →
    ∃ (u : List (IrrGL k)) (τ : List (IrrGL k × ℝ)), (∀ x ∈ u, IsUnitarySpeh x) ∧
      (∀ p ∈ τ, IsUnitarySpeh p.1 ∧ 0 < p.2 ∧ p.2 < 1 / 2) ∧
      ∃ (h : ℕ) (x : Fin h → IrrGL k) (hd : ∑ a, (x a).1 = N), List.ofFn x = GenericUnitary.factors u τ ∧
        Nonempty (π.Equiv (prodIrr x hd))
```
- Comparison and deduction: Tadic Thm D: let B be the set of u(delta,n) and nu^alpha u(delta,n) x nu^{-alpha} u(delta,n), delta unitary square-integrable, n>=1, 0<alpha<1/2. (i) products of elements of B are irreducible unitarizable; (ii) every irreducible unitarizable sigma is a product of elements of B, unique up to permutation. u(delta,n) = unique irreducible quotient of nu^{(n-1)/2}delta x...x nu^{-(n-1)/2}delta, which is the Lean IsSpeh (cosocle of spehFactor, exponents (d-1)/2 - i). Lean's list form follows by transitivity of induction.
- Conventions and normalizations: Lean requires CharZero k, matching Tadic's char-0 Appendix. The proof uses Bernstein 1984 (U0) and the unitarity of u(delta,n) proved in the paper by global methods.
- Manuscript consequence: citation correction only

### PUB:CuspBounded

- Declaration: `GlobalTheory.Published.CuspBounded` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/ExistsQuotHeightMulExpInfLe.lean:15); route consumers 5; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995)
- Location: MW95 I.2.18 (boundedness of cuspidal functions and their derivatives)
- Imported statement (Lean, verbatim):

```lean
def CuspBounded : Prop :=
  ∀ (D : D7) (θ : D.what₂.Tau → (Ainf D.host.F ⊗[D.host.F] D.host.E →+* ℂ)), IsInfFam θ →
    ∀ (V : HSp D) (φ : GA D V → ℂ), IsAutFun V φ →
      (∀ (k : ℕ) (τs : Fin k → D.what₂.Tau) (Xs : Fin k → Matrix (Fin V.rank) (Fin V.rank) ℂ),
        (∀ i, Xs i ∈ lieAt V (τs i)) → ∀ g,
          ContDiff ℝ ∞ fun t : Fin k → ℝ => φ (g * (List.ofFn fun i => oneP θ V (τs i) (Xs i) (t i)).prod)) →
      (∃ N : ℕ, ∀ l : List (D.what₂.Tau × Matrix (Fin V.rank) (Fin V.rank) ℂ), (∀ p ∈ l, p.2 ∈ lieAt V p.1) →
        ∀ x, ∃ C : ℝ, ∀ g ∈ GinfC V,
          ‖(l.foldr (fun p f => Rder θ V p.1 p.2 f) φ) (x * g)‖ ≤ C * normInf θ V g ^ N) →
      IsCuspFun V φ →
      ∀ l : List (D.what₂.Tau × Matrix (Fin V.rank) (Fin V.rank) ℂ), (∀ p ∈ l, p.2 ∈ lieAt V p.1) →
        ∃ C : ℝ, ∀ g, ‖(l.foldr (fun p f => Rder θ V p.1 p.2 f) φ) g‖ ≤ C
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:CuspidalMultiplicityOne

- Declaration: `GlobalTheory.Published.CuspidalMultiplicityOne` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/CuspidalMultiplicityOne.lean:13); route consumers 5; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Shalika, The multiplicity one theorem for GL_n, Ann. of Math. 100 (1974)
- Location: Theorem 5.5 / multiplicity one
- Imported statement (Lean, verbatim):

```lean
def CuspidalMultiplicityOne : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (a : ℕ) (π π' : CuspSub E a),
    CG.mk π = CG.mk π' → π.V = π'.V
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:BorelInjC

- Declaration: `UpperTheory.V.Published.BorelInjC` (Development/AutomorphicArithmetic/AutomorphicVarieties/PublishedTheorems/GelfandKazhdanReal.lean:39); route consumers 5; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Borel, Stable real cohomology of arithmetic groups (1974); Borel-Wallach, Continuous cohomology (2000) ch. VII
- Location: cuspidal cohomology injects into cohomology
- Imported statement (Lean, verbatim):

```lean
def BorelInjC : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (a : ℕ), 1 ≤ a →
    ∀ (U : Subgroup (GL (Fin a) (Af E))), IsOpen (U : Set (GL (Fin a) (Af E))) → IsCompact (U : Set (GL (Fin a) (Af E))) →
    ∀ (Ξ : GlobalTheory.GKCoh.AlgRep E a) (S : Finset (CuspSub E a)), (∀ π ∈ S, ∀ π' ∈ S, π.Iso π' → π = π') →
      (∀ π ∈ S, GlobalTheory.GKCoh.IsCohFor π Ξ ∧ HasFixed π.finPart U) → (S.card : Cardinal) ≤ cohDim ⊤ U (ratC Ξ)
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:GelfandKazhdanReal

- Declaration: `UpperTheory.V.Published.GelfandKazhdanReal` (Development/AutomorphicArithmetic/AutomorphicVarieties/PublishedTheorems/GelfandKazhdanReal.lean:100); route consumers 4; reconciliation class N ; archive proof: conditional on other Published statements.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Gelfand-Kazhdan; Shalika 1974 (real places)
- Location: archimedean analogue
- Imported statement (Lean, verbatim):

```lean
def GelfandKazhdanReal : Prop :=
  ∀ (F : Type) [Field F] [NumberField F] [IsTotallyReal F] (a : ℕ) (π : TR.CuspSub F a),
    ∃ B : π.V →ₗ[ℂ] π.V →ₗ[ℂ] ℂ, (∀ φ, (∀ ψ, B φ ψ = 0) → φ = 0) ∧ (∀ ψ, (∀ φ, B φ ψ = 0) → ψ = 0) ∧
      (∀ k φ ψ, B (π.op (.fin k) φ) (π.op (.fin (invT a (Af F) k)) ψ) = B φ ψ) ∧
      (∀ k φ ψ, B (π.op (.cpt k) φ) (π.op (.cpt k) ψ) = B φ ψ) ∧
      ∀ X φ ψ, B (π.op (.lie X) φ) ψ + B φ (π.op (.lie (TR.toL (-(Matrix.of X)ᵀ))) ψ) = 0
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:HolomorphicDiscreteSeries

- Declaration: `GlobalTheory.Published.HolomorphicDiscreteSeries` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/HolomorphicDiscreteSeries.lean:43); route consumers 4; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra, Amer. J. Math. 78 (1956)
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def HolomorphicDiscreteSeries : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (lam : Fin n → ℝ), IsHCParam lam → IsHolChamber ε lam →
    ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)),
      IsDS ε lam σ → IsLowestWeightOver ε lam σ
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Conventions and normalizations: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:DiscreteSeriesLowestKType

- Declaration: `GlobalTheory.Published.DiscreteSeriesLowestKType` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesLowestKTypeOfClassification.lean:10); route consumers 4; reconciliation class L PCVB-C-10; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Schmid, Some properties of square-integrable representations, Ann. of Math. 102 (1975); Hecht-Schmid 1975
- Location: Blattner lowest K-type
- Imported statement (Lean, verbatim):

```lean
def DiscreteSeriesLowestKType : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (lam : Fin n → ℝ), Formalism.QuantumDeterminants.IsHCParam lam →
    (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
      (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)), Formalism.MainNotions.S.IsDS ε lam σ →
      Formalism.MainNotions.S.IsKTypeOf ε σ (Formalism.QuantumDeterminants.lowK ε lam) (Formalism.MainNotions.S.lowKSub ε lam σ)) ∧
    ∀ (H H' : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
      [NormedAddCommGroup H'] [InnerProductSpace ℂ H']
      (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)) (σ' : Matrix (Fin n) (Fin n) ℂ → (H' →L[ℂ] H')),
      Formalism.MainNotions.S.IsDS ε lam σ → Formalism.MainNotions.S.IsDS ε lam σ' →
      ∃ U : H ≃ₗᵢ[ℂ] H', ∀ g ∈ Formalism.MainNotions.S.UJset ε, ∀ v, U (σ g v) = σ' g (U v)
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:WeylBranching

- Declaration: `GlobalTheory.Published.WeylBranching` (Development/AbelianVarietyTheory/PublishedTheorems/PublishedFoundations/FiniteIntertwining.lean:129); route consumers 4; reconciliation class L PCVB-Fth-4; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Weyl; Zhelobenko, Compact Lie groups and their representations
- Location: Gelfand-Tsetlin branching U(n+1) -> U(n), GL_{n+1}(C) -> GL_n(C)
- Imported statement (Lean, verbatim):

```lean
def WeylBranching : Prop :=
  ∀ (n N : ℕ) (h : n + 1 = N), 1 ≤ n → ∀ lam : DomWeight N,
    BranchesAlong (MonoidHom.id (GL (Fin n) ℂ)) h lam ∧ BranchesAlong (unitaryIncl n) h lam
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:EisensteinResidueLine

- Declaration: `GlobalTheory.Published.EisensteinResidueLine` (Development/AbelianVarietyTheory/PublishedTheorems/Divisors₂/EisensteinResidueLine.lean:14); route consumers 3; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995); Langlands LNM 544
- Location: nonzero residue at s=(n-1)/2
- Imported statement (Lean, verbatim):

```lean
def EisensteinResidueLine : Prop :=
  ∀ (F E : Type) [Field F] [NumberField F] [Field E] [NumberField E] [Algebra F E] (σ : E →ₐ[F] E), IsCMExt F E σ →
    Algebra.Unramified (𝓞 F) (𝓞 E) →
    ∀ (n : ℕ) (J : Matrix (Fin n) (Fin n) E), IsHermND σ J →
      ∀ (r : ℕ) (X Y : Matrix (Fin n) (Fin (r + 1)) E), IsWittFrame σ J X Y →
      ∀ (x : Matrix (Fin n) (Fin 1) E), x = X.submatrix id (fun _ => 0) →
      ∀ (L : Submodule (𝓞 E) (Fin n → E)) (a : GL (Fin n) (AF F ⊗[F] E)), IsAdapted σ J X Y L a →
      ∀ h : GAd σ J → ℝ,
        (∀ g, ∃ p, ∃ l : (AF F ⊗[F] E)ˣ, (matHom _ σ J p).1 * adMat F x = l.1 • adMat F x ∧
          ∃ k ∈ levelAll σ J L a, g = p * k) →
        (∀ p, ∀ l : (AF F ⊗[F] E)ˣ, (matHom _ σ J p).1 * adMat F x = l.1 • adMat F x →
          ∀ k ∈ levelAll σ J L a, h (p * k) = absE F E l) →
      ∀ T : Set (ratPts σ J), (∀ γ : ratPts σ J, ∃! t, t ∈ T ∧ ∃ l : (AF F ⊗[F] E)ˣ,
            (matHom _ σ J (γ * t⁻¹ : ratPts σ J).1).1 * adMat F x = l.1 • adMat F x) →
      ∃ R : ℂ, R ≠ 0 ∧ ∀ g : GAd σ J,
        Tendsto (fun s : ℂ => (s - ((n : ℂ) - 1) / 2) * ∑' t : T, (h (t.1.1 * g) : ℂ) ^ (s + ((n : ℂ) - 1) / 2))
          (𝓝[{s : ℂ | ((n : ℝ) - 1) / 2 < s.re}] (((n : ℂ) - 1) / 2)) (𝓝 R)
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Conventions and normalizations: as EisensteinIsotropicLine
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:NewformRep

- Declaration: `UpperTheory.V.Published.NewformRep` (Development/AutomorphicArithmetic/AutomorphicVarieties/PublishedTheorems/GelfandKazhdanReal.lean:159); route consumers 3; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Casselman, On some results of Atkin and Lehner, Math. Ann. 201 (1973); Gelbart 1975
- Location: newform -> cuspidal automorphic representation with given Hecke polynomials
- Imported statement (Lean, verbatim):

```lean
def NewformRep : Prop :=
  ∀ (k : ℕ), 2 ≤ k → ∀ (f : Newform k) (j : ℤ), ∃ π : TR.CuspSub ℚ 2,
    (∀ v, π.HasInfChar v {1 / 2 + (j : ℂ), 3 / 2 - (k : ℂ) + (j : ℂ)}) ∧
    ∀ w : HeightOneSpectrum (𝓞 ℚ), ¬ normV w ∣ f.M → ∃ B, π.HasSat w B ∧
      ((algSat 2 (normV w) B).map fun b => X - C ((normV w : ℂ) ^ j * b)).prod = f.heckePoly (normV w)
```
- What remains / notes: not opened in this pass (open access available; not reached) (GDZ)
- Conventions and normalizations: convention-sensitive: infinitesimal character {1/2+j, 3/2-k+j} and twist by |.|^j in the Hecke polynomial; arithmetic vs analytic normalization.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:PseudoCoefficientUpq

- Declaration: `GlobalTheory.Published.PseudoCoefficientUpq` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/PseudoCoefficientUpqTrivial.lean:12); route consumers 3; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Clozel-Delorme, Le theoreme de Paley-Wiener invariant pour les groupes de Lie reductifs, Invent. Math. 77 (1984)
- Location: existence of K-finite pseudo-coefficients of discrete series
- Imported statement (Lean, verbatim):

```lean
def PseudoCoefficientUpq : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (X : Type) [NormedAddCommGroup X] [InnerProductSpace ℂ X]
    (σ : Matrix (Fin n) (Fin n) ℂ → (X →L[ℂ] X)) (h : GlobalTheory.Dec.IsSqIntIrr ε σ)
    (μ : Measure (Formalism.REAL.UJ ε)) [μ.IsHaarMeasure],
    haveI := h.1
    ∃ f : Formalism.REAL.UJ ε → ℂ, IsBiFinite (Formalism.REAL.KG ε) f ∧ IsPseudoCoeff (ujMat ε) μ (ujRep h.2.2.1) f
```
- What remains / notes: not opened in this pass (open access available; not reached) (GDZ)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:DiscreteSpectrumResidual

- Declaration: `GlobalTheory.Published.DiscreteSpectrumResidual` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisCohomology₂/DiscreteSpectrumResidual.lean:13); route consumers 3; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Le spectre residuel de GL(n), Ann. Sci. ENS 22 (1989) 605-674
- Location: Theoreme (introduction) and I.11 (residual spectrum = Speh representations)
- Imported statement (Lean, verbatim):

```lean
def DiscreteSpectrumResidual : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (N : ℕ), 1 ≤ N →
    (∀ V : Submodule ℂ (Sm E N), IsDiscrete V →
      ∃ (a d : ℕ) (π : CuspSub E a), π.IsUnitary ∧ IsNormalised π ∧ IsSpehOf V π d) ∧
    (∀ (a d : ℕ) (π : CuspSub E a), d * a = N → IsNormalised π →
      ∃! V : Submodule ℂ (Sm E N), IsDiscrete V ∧ IsSpehOf V π d) ∧
    (∀ V : Submodule ℂ (Sm E N), IsDiscrete V → ∀ (a d a' d' : ℕ) (π : CuspSub E a) (π' : CuspSub E a'),
      IsNormalised π → IsNormalised π' → IsSpehOf V π d → IsSpehOf V π' d' →
        d = d' ∧ (⟨a, CG.mk π⟩ : Σ b, CG E b) = ⟨a', CG.mk π'⟩) ∧
    (∀ V V' : Submodule ℂ (Sm E N), IsDiscrete V → IsDiscrete V' → IsIsoGL V V' → V = V') ∧
    ∀ V : Submodule ℂ (Sm E N), IsDiscrete V → ∀ (a d : ℕ) (π : CuspSub E a),
      IsNormalised π → IsSpehOf V π d → ∀ w, (∃ σ σ', π.IsLocComp w σ ∧ IsLocCompGL V w σ') ∧
        ∀ σ σ', π.IsLocComp w σ → IsLocCompGL V w σ' →
          GlobalTheory.LocGL.IsSpeh (GlobalTheory.LocGL.IrrGL.of σ.ρ σ.smooth σ.irred) d σ'.ρ
```
- What remains / notes: not opened in this pass (open access available; not reached) (numdam)
- Conventions and normalizations: Lean bundles existence, uniqueness, multiplicity one and local components (local Speh); the local-component clause also needs Jacquet's description.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:AutomorphicFormsFiniteUnitary

- Declaration: `GlobalTheory.Published.AutomorphicFormsFiniteUnitary` (Development/AbelianVarietyTheory/PublishedTheorems/DiscreteSeriesUnitary₂/AutomorphicFormsFiniteUnitaryIff.lean:11); route consumers 3; reconciliation class L PCVB-C-11; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra, Automorphic forms on semisimple Lie groups, LNM 62 (1968) Theorem 1 (alias Dec.AutFinite)
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def AutomorphicFormsFiniteUnitary : Prop := GlobalTheory.Dec.AutFinite
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:BesselUniquenessReal

- Declaration: `GlobalTheory.Published.BesselUniquenessReal` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/BesselFormsTrivialNeBot.lean:136); route consumers 3; reconciliation class L PCVB-C-16; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Jiang-Sun-Zhu, Ann. of Math. 172 (2010); Sun-Zhu, Ann. of Math. 175 (2012)
- Location: multiplicity one for real unitary Bessel models
- Imported statement (Lean, verbatim):

```lean
def BesselUniquenessReal : Prop :=
  ∀ (n m r : ℕ) (J : Matrix (Fin n) (Fin n) ℂ) (J₀ : Matrix (Fin m) (Fin m) ℂ) (F : Matrix (Fin n) (Fin m) ℂ)
    (e : Matrix (Fin n) (Fin r) ℂ) (z : Fin n → ℂ), IsFrame J J₀ F e z →
    ∀ χ : Matrix (Fin n) (Fin n) ℂ → ℂ, IsGeneric J e z χ →
    ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
      (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)), IsURepOn (UH J) σ → IsIrredOn (UH J) σ →
    ∀ (W : Type) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
      (π₀ : Matrix (Fin m) (Fin m) ℂ → Module.End ℂ W), IsContIrred (UH J₀) π₀ →
      Module.rank ℂ (besselForms J J₀ F e χ σ π₀ (smSub J σ)) ≤ 1
```
- What remains / notes: not opened in this pass (open access available; not reached) (arXiv); ownership possibly S2 (unitary groups)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:CasselmanWallachLift

- Declaration: `GlobalTheory.Published.CasselmanWallachLift` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/CasselmanWallachLift.lean:12); route consumers 2; reconciliation class N ; archive proof: unconditional.
- Status: **VERIFIED_DERIVED** (confidence medium)
- Source: Casselman, Canonical extensions of Harish-Chandra modules to representations of G, Canad. J. Math. 41 (1989) 385-438
- Location: as CasselmanWallach
- Imported statement (Lean, verbatim):

```lean
def CasselmanWallachLift : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool)
    (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)), IsURepOn (UJset ε) σ → IsIrredOn (UJset ε) σ →
    ∀ (E : Type) [AddCommGroup E] [Module ℂ E] [UniformSpace E] [IsUniformAddGroup E] [CompleteSpace E] [T2Space E]
      (p : ℕ → Seminorm ℂ E) (π dπ : Matrix (Fin n) (Fin n) ℂ → (E →L[ℂ] E)), IsSmoothModRep ε p π dπ →
      ∀ T₀ : H →ₗ[ℂ] E, IsGKMap ε σ π dπ T₀ →
        ∃ T : H →ₗ[ℂ] E, (∀ v, IsKFin ε σ v → T v = T₀ v) ∧ IsSmoothGMap ε σ p π T ∧
          ∀ T' : H →ₗ[ℂ] E, (∀ v, IsKFin ε σ v → T' v = T₀ v) → IsSmoothGMap ε σ p π T' →
            ∀ w, SmoothVec (lieSet ε) σ w → T' w = T w
```
- Comparison and deduction: First two clauses of CasselmanWallach.
- Conventions and normalizations: as CasselmanWallach
- Manuscript consequence: citation correction only

### PUB:LabesseWaldspurger

- Declaration: `GlobalTheory.Published.LabesseWaldspurger` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/LabesseWaldspurger.lean:61); route consumers 2; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Labesse-Waldspurger, La formule des traces tordue d'apres le Friday Morning Seminar, CRM Monograph 31 (2013)
- Location: convergence inputs of the twisted trace formula
- Imported statement (Lean, verbatim):

```lean
def LabesseWaldspurger : Prop :=
  (ExpFamilyIntegral ∧ FamilySmooth ∧ FamilyProduct) ∧
  ∀ (D : D7) (V : HSp D) (Φ : WittFrame V) (L : _) (a : _), Φ.IsGood D.sp.cm L a →
    OrthogonalY Φ (levelAll D.sp.cm.sig V.gram L a) ∧
    ∀ (μ : Measure (GA D V)) [μ.IsHaarMeasure],
      KernelConvergence Φ (levelAll D.sp.cm.sig V.gram L a) μ ∧ WeightedOrbital Φ (levelAll D.sp.cm.sig V.gram L a) μ
```
- What remains / notes: not opened: paywalled (no institutional access in this session); the Lean statement is a bespoke conjunction for unitary groups in the D7 setting; ownership possibly S2.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:GrothendieckRingPolynomial

- Declaration: `GlobalTheory.Published.GrothendieckRingPolynomial` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/GrothendieckRingPolynomial.lean:10); route consumers 1; reconciliation class F PCVB-E-14; archive proof: unconditional.
- Status: **VERIFIED_DERIVED** (confidence high)
- Source: Zelevinsky, Induced representations of reductive p-adic groups II. On irreducible representations of GL(n), Ann. Sci. ENS (4) 13 (1980) 165-210
- Location: Corollary 7.5 (p.193), 3.1, 1.1
- Imported statement (Lean, verbatim):

```lean
def GrothendieckRingPolynomial : Prop :=
  ∀ (k : Type) [Field k] [ValuativeRel k] [TopologicalSpace k] [IsNonarchimedeanLocalField k]
    (Z : ∀ Δ : Segment k, IrrCl (GL (Fin (Δ.len * Δ.d)) k)), IsSegmentClass k Z →
      ∃ Ψ : GrothGL k ≃+ MvPolynomial (Segment k) ℤ, Ψ (GrothGL.unit k) = 1 ∧
        (∀ (r t : ℕ) (V W : Type) [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
          (π₁ : Representation ℂ (GL (Fin r) k) V) (π₂ : Representation ℂ (GL (Fin t) k) W)
          (h₁ : HasFiniteLength π₁) (h₂ : HasFiniteLength π₂), IsSmooth π₁ → IsSmooth π₂ →
            ∀ h : HasFiniteLength (prod₂ π₁ π₂), Ψ (clsGL (prod₂ π₁ π₂) h) = Ψ (clsGL π₁ h₁) * Ψ (clsGL π₂ h₂)) ∧
        ∀ Δ, Ψ (Finsupp.single ⟨Δ.len * Δ.d, Z Δ⟩ 1) = MvPolynomial.X Δ
```
- Comparison and deduction: For any Z with IsSegmentClass, the embedding clause and uniqueness of the irreducible submodule (Z80 3.1) force Z(Delta) = [<Delta>]. Then as ZelevinskyPolynomialRing.
- Conventions and normalizations: as above
- Manuscript consequence: citation correction only

### PUB:CuspRapidDecaySiegelGL

- Declaration: `GlobalTheory.Published.CuspRapidDecaySiegelGL` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/CuspRapidDecaySiegelGL.lean:11); route consumers 1; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995)
- Location: MW95 I.2.18 for GL_a (Siegel-set form)
- Imported statement (Lean, verbatim):

```lean
def CuspRapidDecaySiegelGL : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (a : ℕ) (φ : Sm E a), IsCuspForm φ →
    ∀ ω : Set (AdelicGLn.AdelicGL E a), IsCompact ω →
      ω ⊆ (adelicBorel (K := E) (n := a) : Set (AdelicGLn.AdelicGL E a)) →
      (∀ b ∈ ω, (IdeleGroup.ideleModule E (Matrix.GeneralLinearGroup.det b) : ℝ) = 1) →
      ∀ t : ℝ, 0 < t → ∀ lam : Fin a → ℝ, ∃ C : ℝ,
        ∀ b ∈ ω, ∀ (r : Fin a → ℝ) (hr : ∀ i, 0 < r i), (∀ i j : Fin a, (j : ℕ) = i + 1 → t * r j ≤ r i) →
          ∏ i, r i = 1 → ∀ k ∈ maxCompact (K := E) (n := a),
            ‖φ.1 (b * diagUnits a (fun i => posIdele (r i) (hr i)) * k)‖ ≤ C * ∏ i, r i ^ lam i
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:LanglandsSquareIntegrable

- Declaration: `GlobalTheory.Published.LanglandsSquareIntegrable` (Development/AbelianVarietyTheory/PublishedTheorems/Divisors₂/LanglandsSquareIntegrable.lean:10); route consumers 1; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995) I.4.11; Langlands LNM 544 Lemma 5.?
- Location: Langlands' square-integrability criterion via cuspidal exponents
- Imported statement (Lean, verbatim):

```lean
def LanglandsSquareIntegrable : Prop :=
  ∀ (F E : Type) [Field F] [NumberField F] [Field E] [NumberField E] [Algebra F E] (σ : E →ₐ[F] E), IsCMExt F E σ →
    ∀ (n : ℕ) (J : Matrix (Fin n) (Fin n) E), IsHermND σ J →
      ∀ (r : ℕ) (X Y : Matrix (Fin n) (Fin r) E), IsWittFrame σ J X Y →
        ∀ (K : Subgroup (GAd σ J)), IsMaxCpt σ J K →
          ∀ (T : Finset (Fin r)) (φ : GAd σ J → ℂ), IsAutOn σ J X Y T K φ →
            (IsSqIntOn σ J X Y T φ ↔ ∀ S, T ⊆ S → ∀ s, IsCuspExp σ J X Y S K φ s → NegExp S T s)
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:LeviCentreFiniteUnitary

- Declaration: `GlobalTheory.Published.LeviCentreFiniteUnitary` (Development/AbelianVarietyTheory/PublishedTheorems/Divisors₂/LeviCentreFiniteUnitary.lean:13); route consumers 1; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995) I.3
- Location: constant terms of Z-finite forms are Z-finite on the Levi
- Imported statement (Lean, verbatim):

```lean
def LeviCentreFiniteUnitary : Prop :=
  ∀ {F E : Type} [Field F] [NumberField F] [Field E] [NumberField E] [Algebra F E] {σ : E →ₐ[F] E} {n n₁ : ℕ}
    (Y : Spc F E n) (Y₁ : Spc F E n₁) (H : Plane E n n₁), IsCMExt F E σ →
    (∀ i j, σ (Y.J j i) = -Y.J i j) → n = n₁ + 2 → form σ Y.J H.x H.x = 0 → form σ Y.J H.y H.y = 0 → form σ Y.J H.x H.y = 1 →
    (∀ u, form σ Y.J (H.ι *ᵥ u) H.x = 0 ∧ form σ Y.J (H.ι *ᵥ u) H.y = 0) → H.ιᵀ * Y.J * H.ι.map σ = Y₁.J → Y.J.det ≠ 0 →
    Y₁.J.det ≠ 0 → ∀ ψ : UA σ Y.J → ℂ, (∀ u ∈ unip σ Y H, ∀ x, ψ (u * x) = ψ x) →
    ∀ c : E, c ≠ 0 → IsHermND σ (c • Y.J.map σ) → IsHermND σ (c • Y₁.J.map σ) →
    (∀ φ : GAd σ (c • Y.J.map σ) → ℂ, (∀ (g : UA σ Y.J) (g' : GAd σ (c • Y.J.map σ)), g.1 = g'.1 → φ g' = ψ g) →
      GlobalTheory.UAut.IsSm σ (c • Y.J.map σ) φ ∧
        FiniteDimensional ℂ (Submodule.span ℂ {u | ∃ z, GlobalTheory.UAut.IsCentral σ (c • Y.J.map σ) z ∧ u = GlobalTheory.UAut.dop z φ})) →
    ∀ (h : UA σ Y.J) (g : UA σ Y₁.J → ℂ), (∀ h₁ m, IsLevi (W₁ := Y₁) H 1 h₁ m → g h₁ = ψ (m * h)) →
    ∀ φ₁ : GAd σ (c • Y₁.J.map σ) → ℂ, (∀ (g₁ : UA σ Y₁.J) (g' : GAd σ (c • Y₁.J.map σ)), g₁.1 = g'.1 → φ₁ g' = g g₁) →
      FiniteDimensional ℂ (Submodule.span ℂ {u | ∃ z, GlobalTheory.UAut.IsCentral σ (c • Y₁.J.map σ) z ∧ u = GlobalTheory.UAut.dop z φ₁})
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:LeviBlockCentreFinite

- Declaration: `GlobalTheory.Published.LeviBlockCentreFinite` (Development/AbelianVarietyTheory/PublishedTheorems/Divisors₂/LeviBlockCentreFinite.lean:18); route consumers 1; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995) I.3
- Location: as above for GL_d blocks of the Levi
- Imported statement (Lean, verbatim):

```lean
def LeviBlockCentreFinite : Prop :=
  ∀ (F E : Type) [Field F] [NumberField F] [Field E] [NumberField E] [IsTotallyComplex E] [Algebra F E]
    (σ : E →ₐ[F] E), IsCMExt F E σ → ∀ (n : ℕ) (J : Matrix (Fin n) (Fin n) E), IsHermND σ J →
    ∀ (r : ℕ) (X Y : Matrix (Fin n) (Fin r) E), IsWittFrame σ J X Y → ∀ (K : Subgroup (GAd σ J)), IsMaxCpt σ J K →
    ∀ (S : Finset (Fin r)) (l d : ℕ) (h : l + d ≤ r) (ι : GlobalTheory.CuspRep.GA E d →* GAd σ J) (Xb Yb : Matrix (Fin n) (Fin d) E),
      Xb = X.submatrix id (fun j => ⟨l + j.val, by omega⟩) → Yb = Y.submatrix id (fun j => ⟨l + j.val, by omega⟩) →
      (∃ (Φ : AF F ⊗[F] E ≃+* AdeleRing (𝓞 E) E) (j : Ainf F ⊗[F] E ≃+* InfiniteAdeleRing E),
        Continuous Φ ∧ Continuous Φ.symm ∧ (∀ x : E, j ((1 : Ainf F) ⊗ₜ[F] x) = algebraMap E (InfiniteAdeleRing E) x) ∧
        (∀ z, Φ z = (j (GlobalTheory.LFun.infTens F E z), GlobalTheory.LFun.finAdEquiv F E (GlobalTheory.LFun.finTens F E z))) ∧
        ∀ g : GlobalTheory.CuspRep.GA E d, (matHom _ σ J (ι g)).1 =
          1 + adMat F Xb * (g.1.map Φ.symm - 1) * adMat F (cT (σ : E →+* E) Yb * J) +
            adMat F Yb * (cT (sigR (AF F) σ) ((g⁻¹).1.map Φ.symm) - 1) * adMat F (cT (σ : E →+* E) Xb * J)) →
      1 ≤ d → (∀ j : Fin r, l ≤ j.val → j.val + 1 < l + d → j ∉ S) → (∃ k ∈ S, k.val + 1 = l + d) →
      (l = 0 ∨ ∃ p ∈ S, p.val + 1 = l) →
      ∀ (φ : GAd σ J → ℂ), GlobalTheory.StdPar.IsAutOn σ J X Y S K φ → ∀ g₀ : GAd σ J,
        ∀ f : GlobalTheory.CuspRep.Sm E d, (∀ x, f.1 x = φ (ι x * g₀)) →
          FiniteDimensional ℂ (Submodule.span ℂ ((fun z : Module.End ℂ (GlobalTheory.CuspRep.Sm E d) => z f) '' GlobalTheory.CuspRep.Zalg E d))
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:LeviCentreInducedUnitary

- Declaration: `GlobalTheory.Published.LeviCentreInducedUnitary` (Development/AbelianVarietyTheory/PublishedTheorems/Divisors₂/LeviCentreInducedUnitary.lean:13); route consumers 1; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995) II
- Location: Z-finiteness of forms induced from Z-finite Levi data
- Imported statement (Lean, verbatim):

```lean
def LeviCentreInducedUnitary : Prop :=
  ∀ {F E : Type} [Field F] [NumberField F] [Field E] [NumberField E] [Algebra F E] {σ : E →ₐ[F] E} {n n₁ : ℕ}
    (Y : Spc F E n) (Y₁ : Spc F E n₁) (H : Plane E n n₁), IsCMExt F E σ →
    (∀ i j, σ (Y.J j i) = -Y.J i j) → n = n₁ + 2 → form σ Y.J H.x H.x = 0 → form σ Y.J H.y H.y = 0 → form σ Y.J H.x H.y = 1 →
    (∀ u, form σ Y.J (H.ι *ᵥ u) H.x = 0 ∧ form σ Y.J (H.ι *ᵥ u) H.y = 0) → H.ιᵀ * Y.J * H.ι.map σ = Y₁.J →
    ∀ ψ : UA σ Y.J → ℂ, (∀ u ∈ unip σ Y H, ∀ x, ψ (u * x) = ψ x) →
    ∀ χ : Chr F E, Continuous (fun t : (AE F E)ˣ => (χ t : ℂ)) →
    (∀ t m, IsLevi (W₁ := Y₁) H t 1 m → ∀ x, ψ (m * x) = (χ t : ℂ) * ψ x) →
    ∀ c : E, c ≠ 0 → IsHermND σ (c • Y.J.map σ) → IsHermND σ (c • Y₁.J.map σ) →
    ∀ φ : GAd σ (c • Y.J.map σ) → ℂ, (∀ (g : UA σ Y.J) (g' : GAd σ (c • Y.J.map σ)), g.1 = g'.1 → φ g' = ψ g) →
      GlobalTheory.UAut.IsSm σ (c • Y.J.map σ) φ →
    ∀ V : Submodule ℂ (GAd σ (c • Y₁.J.map σ) → ℂ), FiniteDimensional ℂ V → (∀ v ∈ V, GlobalTheory.UAut.IsSm σ (c • Y₁.J.map σ) v) →
      (∀ v ∈ V, ∀ z, GlobalTheory.UAut.IsCentral σ (c • Y₁.J.map σ) z → GlobalTheory.UAut.dop z v ∈ V) →
    ∀ Kc : Set (UA σ Y.J), (∀ x : UA σ Y.J, ∃ u ∈ unip σ Y H, ∃ t h₁ m, IsLevi (W₁ := Y₁) H t h₁ m ∧ ∃ k ∈ Kc, x = u * m * k) →
      (∀ k ∈ Kc, ∃ v ∈ V, ∀ (h₁ : UA σ Y₁.J) (m : UA σ Y.J) (g' : GAd σ (c • Y₁.J.map σ)),
        IsLevi (W₁ := Y₁) H 1 h₁ m → h₁.1 = g'.1 → v g' = ψ (m * k)) →
      FiniteDimensional ℂ (Submodule.span ℂ {u | ∃ z, GlobalTheory.UAut.IsCentral σ (c • Y.J.map σ) z ∧ u = GlobalTheory.UAut.dop z φ})
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:AdmissibleClosure

- Declaration: `GlobalTheory.Published.AdmissibleClosure` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/IsAdmissibleSubOfFiniteDimensional.lean:144); route consumers 1; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1953
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def AdmissibleClosure : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)), IsURepOn (UJset ε) σ →
    ∀ V : Submodule ℂ H, IsGKSub ε σ V → IsAdmissibleSub ε σ V →
      (∀ g ∈ UJset ε, ∀ w ∈ V.topologicalClosure, σ g w ∈ V.topologicalClosure) ∧
        ∀ w ∈ V.topologicalClosure, IsKFin ε σ w → w ∈ V
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:ArthurClozelStrongTC

- Declaration: `GlobalTheory.Published.ArthurClozelStrongTC` (Development/AbelianVarietyTheory/PublishedTheorems/GaloisGeometry₂/ArthurClozelStrongTC.lean:13); route consumers 1; reconciliation class L PCVB-D-18; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Arthur-Clozel, Simple algebras, base change ..., Ann. Math. Studies 120 (1989)
- Location: cyclic base change for GL_a, prime degree: cuspidal pi not fixed by twisting lifts to a cuspidal
- Imported statement (Lean, verbatim):

```lean
def ArthurClozelStrongTC : Prop :=
  ∀ (K M : Type) [Field K] [NumberField K] [IsTotallyComplex K] [Field M] [NumberField M] [IsTotallyComplex M] [Algebra K M]
    [IsGalois K M], (Module.finrank K M).Prime → ∀ (a : ℕ), 1 ≤ a → ∀ π : CuspSub K a,
    (∀ η : HChar K, IsNormChar M η → ¬ SelfTw (CG.mk π).HasSat η) → ∃ P : CuspSub M a, GalCut.IsLift π P
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:CuspDiscreteDecompositionGL

- Declaration: `GlobalTheory.Published.CuspDiscreteDecompositionGL` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/CuspDiscreteDecompositionGL.lean:104); route consumers 0; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995); Gelfand-Graev-PS
- Location: discreteness of the cuspidal spectrum of GL_a
- Imported statement (Lean, verbatim):

```lean
def CuspDiscreteDecompositionGL : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (a : ℕ) (μ : Measure (GA E a)) [μ.IsHaarMeasure]
    [μ.IsMulRightInvariant], IsDiscreteSum (Rcusp μ)
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:CuspFiniteVectorsGL

- Declaration: `GlobalTheory.Published.CuspFiniteVectorsGL` (Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/CuspDiscreteDecompositionGL.lean:108); route consumers 0; reconciliation class N ; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Moeglin-Waldspurger, Spectral decomposition and Eisenstein series, Cambridge Tracts 113 (1995)
- Location: irreducible subrepresentations of L^2_cusp have admissible finite parts
- Imported statement (Lean, verbatim):

```lean
def CuspFiniteVectorsGL : Prop :=
  ∀ (E : Type) [Field E] [NumberField E] [IsTotallyComplex E] (a : ℕ) (μ : Measure (GA E a)) [μ.IsHaarMeasure]
    [μ.IsMulRightInvariant] (H : Submodule ℂ (L2 (latticeGL E a) μ)), H ≤ L2cusp μ →
      IsIrredSubrep (R (latticeGL E a) μ) H → ∃ π : CuspSub E a, IsFinitePartOf μ π H
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:Langlands.Induced

- Declaration: `GlobalTheory.Published.Langlands.Induced` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/LanglandsClassification.lean:19); route consumers 0; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Langlands, On the classification of irreducible representations of real algebraic groups (1973), Math. Surveys Monogr. 31 (1989)
- Location: classification for U(p,q): standard modules, Langlands quotients, character identities
- Imported statement (Lean, verbatim):

```lean
def Induced : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (I : IndModule ε),
    IsAdmRep ε I.ρ ∧ HasFiniteLength ε I.ρ ∧ IsGKSub ε I.ρ (kFinVec ε I.ρ) ∧
    (∀ w, IsKFin ε I.ρ w ↔ ∃ f : I.fns, IsKFinFun f.1 ∧ I.ι f = w) ∧
    (∀ f : I.fns, IsKFinFun f.1 → ∀ X ∈ lieSet ε,
      ∃ f' : I.fns, IsRightDeriv X f.1 f'.1 ∧ dRep I.ρ X (I.ι f) = I.ι f') ∧
    ∀ f ∈ I.fns, ∀ f' ∈ I.dualFns, ∀ y : UJ ε,
      ∫ k : KG ε, ⟪f' (k * y), f (k * y)⟫_ℂ ∂muK ε = ∫ k : KG ε, ⟪f' k, f k⟫_ℂ ∂muK ε
```
- What remains / notes: not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:Langlands.Quotient

- Declaration: `GlobalTheory.Published.Langlands.Quotient` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/LanglandsClassification.lean:28); route consumers 0; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Langlands, On the classification of irreducible representations of real algebraic groups (1973), Math. Surveys Monogr. 31 (1989)
- Location: classification for U(p,q): standard modules, Langlands quotients, character identities
- Imported statement (Lean, verbatim):

```lean
def Quotient : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (I : IndModule ε), I.Positive → ∀ ν : Measure (UJ ε), IsHaarSub I.Nbar ν →
    (∀ f ∈ I.fns, IsKFinFun f → ∃ h ∈ I.oppFns, IsKFinFun h ∧ I.IsIntegral ν f h) ∧
    (∀ f ∈ I.fns, IsKFinFun f → ∀ X ∈ lieSet ε, ∀ f' h h', IsRightDeriv X f f' → I.IsIntegral ν f h →
      I.IsIntegral ν f' h' → IsRightDeriv X h h') ∧
    ∃ Z : Submodule ℂ I.H, (Z : Set I.H) = I.intKer ν ∧ IsGKSub ε I.ρ Z ∧ Z ≠ kFinVec ε I.ρ ∧
      (∀ Y, IsGKSub ε I.ρ Y → Y = kFinVec ε I.ρ ∨ Y ≤ Z) ∧
      ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H) (_ : CompleteSpace H)
        (π : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)), IsIrrAdm ε π ∧ IsFactor ε I.ρ Z (kFinVec ε I.ρ) π
```
- What remains / notes: not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:Langlands.Limit

- Declaration: `GlobalTheory.Published.Langlands.Limit` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/LanglandsClassification.lean:47); route consumers 0; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Langlands, On the classification of irreducible representations of real algebraic groups (1973), Math. Surveys Monogr. 31 (1989)
- Location: classification for U(p,q): standard modules, Langlands quotients, character identities
- Imported statement (Lean, verbatim):

```lean
def Limit : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (D : Datum ε), D.Positive → ∀ ν' : Measure (UJ ε), IsHaarSub D.Nbar ν' →
    ∃ c : ℝ, 0 < c ∧
      (∀ φ ∈ indFun ⊤ D.j D.W (fun _ => (1 : ℂ →L[ℂ] ℂ)) (rho n D.j),
        Integrable φ ν' ∧ ∫ k : KG ε, φ k ∂muK ε = c * ∫ u, φ u ∂ν') ∧
      ∀ f ∈ D.fns, IsKFinFun f → ∀ f' ∈ D.dualFns, IsKFinFun f' → ∀ x, InChamber x →
        ∀ t : ℝ → UJ ε, (∀ r, IsSplit ε D.W (r • x) (t r)) →
          Integrable (fun u => ⟪f' 1, f u⟫_ℂ) ν' ∧
          Tendsto (fun r : ℝ => Complex.exp (r * pairing D.j (rho n D.j - D.s) x) *
              ∫ k : KG ε, ⟪f' k, f (k * t r)⟫_ℂ ∂muK ε) atTop (𝓝 (c * ∫ u, ⟪f' 1, f u⟫_ℂ ∂ν'))
```
- What remains / notes: not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:Langlands.StandardSpan

- Declaration: `GlobalTheory.Published.Langlands.StandardSpan` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/LanglandsClassification.lean:58); route consumers 0; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Langlands, On the classification of irreducible representations of real algebraic groups (1973), Math. Surveys Monogr. 31 (1989)
- Location: classification for U(p,q): standard modules, Langlands quotients, character identities
- Imported statement (Lean, verbatim):

```lean
def StandardSpan : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (b : ℕ) (W₀ : Flag n b), IsMinimalFlag ε W₀ →
    ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
      (π : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)) (hπ : IsIrrAdm ε π),
      ∃ (N : ℕ) (I : Fin N → IndModule ε) (c : Fin N → ℤ),
        (∀ i, (I i).IsStandard W₀) ∧ (∀ i l, (I i).Equiv (I l).toDatum → i = l) ∧ (∀ i, c i ≠ 0) ∧
        (∀ (H' : Type) [NormedAddCommGroup H'] [InnerProductSpace ℂ H'] [CompleteSpace H']
          (π' : Matrix (Fin n) (Fin n) ℂ → (H' →L[ℂ] H')), IsIrrAdm ε π' →
          ((mult ε π π').toNat : ℤ) = ∑ i, c i * (mult ε (I i).ρ π').toNat) ∧
        (∀ i χ, HasInfChar ε χ (I i).ρ ↔ HasInfChar ε χ π) ∧
        ∀ (μ : Measure (UJ ε)) [μ.IsHaarMeasure], ∀ f ∈ GlobalTheory.Orb.CcMat (GlobalTheory.Orb.ujMat ε),
          (∀ i, IsTraceClass (repOp (I i).rep μ f)) ∧
          HasTrace (repOp (groupRep ε hπ.2.1.1) μ f) (∑ i, c i * trace (repOp (I i).rep μ f))
```
- What remains / notes: not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:Langlands.StandardIndependent

- Declaration: `GlobalTheory.Published.Langlands.StandardIndependent` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/LanglandsClassification.lean:72); route consumers 0; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Langlands, On the classification of irreducible representations of real algebraic groups (1973), Math. Surveys Monogr. 31 (1989)
- Location: classification for U(p,q): standard modules, Langlands quotients, character identities
- Imported statement (Lean, verbatim):

```lean
def StandardIndependent : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (b : ℕ) (W₀ : Flag n b), IsMinimalFlag ε W₀ →
    ∀ (N : ℕ) (I : Fin N → IndModule ε) (c : Fin N → ℤ),
      (∀ i, (I i).IsStandard W₀) → (∀ i l, (I i).Equiv (I l).toDatum → i = l) →
      (∀ (H' : Type) [NormedAddCommGroup H'] [InnerProductSpace ℂ H'] [CompleteSpace H']
        (π' : Matrix (Fin n) (Fin n) ℂ → (H' →L[ℂ] H')), IsIrrAdm ε π' →
        ∑ i, c i * (mult ε (I i).ρ π').toNat = 0) → c = 0
```
- What remains / notes: not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:Langlands.TemperedLevi

- Declaration: `GlobalTheory.Published.Langlands.TemperedLevi` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/LanglandsClassification.lean:80); route consumers 0; reconciliation class N ; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Langlands, On the classification of irreducible representations of real algebraic groups (1973), Math. Surveys Monogr. 31 (1989)
- Location: classification for U(p,q): standard modules, Langlands quotients, character identities
- Imported statement (Lean, verbatim):

```lean
def TemperedLevi : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (D : Datum ε) (b : ℕ) (W' : Flag n b), IsIsoFlag ε (fun _ => 1) W' →
    (∀ i, D.W i ∈ Set.range W') → W' (Fin.last b) = D.W (Fin.last D.a) →
    ∃ (U : Type) (_ : NormedAddCommGroup U) (_ : InnerProductSpace ℂ U) (_ : CompleteSpace U)
      (τ : Matrix (Fin n) (Fin n) ℂ → (U →L[ℂ] U)) (y : Fin b → ℝ), IsIrrTempered (leviOne ε W') τ ∧
      ∀ μ : Measure ↥(KG ε ⊓ D.M), μ.IsHaarMeasure → IsProbabilityMeasure μ →
        ∃ ι : indFun D.M (fun _ => 1) W' τ (fun l => Complex.I * y l) →ₗ[ℂ] D.V,
          IsIndModel D.M (KG ε ⊓ D.M) μ _ D.σ ι
```
- What remains / notes: not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:AdmissibleCoefficientsAnalytic

- Declaration: `GlobalTheory.Published.AdmissibleCoefficientsAnalytic` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/AdmissibleCoefficientsAnalytic.lean:12); route consumers 0; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1953
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def AdmissibleCoefficientsAnalytic : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (π : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)), IsAdmRep ε π →
    ∀ v w : H, IsKFin ε π v → IsKFin ε π w → AnalyticOnUJ ε fun g => ⟪w, π g v⟫_ℂ
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:LeviSubmoduleDense

- Declaration: `GlobalTheory.Published.LeviSubmoduleDense` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/AdmissibleCoefficientsAnalytic.lean:17); route consumers 0; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1953
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def LeviSubmoduleDense : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (a : ℕ) (j : Fin a → ℕ) (W : Flag n a), IsIsoFlag ε j W → (∀ i, 1 ≤ j i) →
    ∀ (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
      (σ : Matrix (Fin n) (Fin n) ℂ → (V →L[ℂ] V)), IsURepOn (mats (leviOne ε W)) σ → IsIrredOn (mats (leviOne ε W)) σ →
      ∀ S : Submodule ℂ V, S ≠ ⊥ → (∀ v ∈ S, IsKFinIn (leviOne ε W) σ v) →
        (∀ X : Matrix (Fin n) (Fin n) ℂ, (∀ t : ℝ, NormedSpace.exp (t • X) ∈ mats (leviOne ε W)) →
          ∀ v ∈ S, ∃ v' ∈ S, HasDerivAt (fun t : ℝ => σ (NormedSpace.exp (t • X)) v) v' 0) →
        Dense (S : Set V)
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:CharacterRegularity

- Declaration: `GlobalTheory.Published.CharacterRegularity` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesCharacter.lean:271); route consumers 0; reconciliation class F PCVB-C-11; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra regularity theorem (Trans. AMS 119 (1965))
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def CharacterRegularity : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (μ : Measure (UJ ε)) [μ.IsHaarMeasure] (V : Type) [NormedAddCommGroup V]
    [InnerProductSpace ℂ V] [CompleteSpace V] (π : Matrix (Fin n) (Fin n) ℂ → (V →L[ℂ] V)) (h : IsIrrAdm ε π),
    ∃ Θ, IsGlobalChar μ (groupRep ε h.2.1.1) Θ
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:DiscreteSeriesCharacter

- Declaration: `GlobalTheory.Published.DiscreteSeriesCharacter` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesCharacter.lean:276); route consumers 0; reconciliation class F PCVB-C-11; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1966
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def DiscreteSeriesCharacter : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (μ : Measure (UJ ε)) [μ.IsHaarMeasure] (V : Type) [NormedAddCommGroup V]
    [InnerProductSpace ℂ V] [CompleteSpace V] (lam : Fin n → ℝ) (σ : Matrix (Fin n) (Fin n) ℂ → (V →L[ℂ] V)),
    IsHCParam lam → IsDS ε lam σ → ∀ h : IsURepOn (UJset ε) σ, ∃ Θ, IsGlobalChar μ (ujRep h) Θ ∧
      ∀ θ : Fin n → ℝ, IsRegSS (ujMat ε (torusPt ε θ)) → Θ (torusPt ε θ) = dsChar ε lam θ
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Conventions and normalizations: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:WeylIntegrationFormula

- Declaration: `GlobalTheory.Published.WeylIntegrationFormula` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesCharacter.lean:282); route consumers 0; reconciliation class F PCVB-C-11; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra; Knapp, Representation theory of semisimple groups, Prop. 5.27
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def WeylIntegrationFormula : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool), (∃ 𝒯 : Finset (Subgroup (UJ ε)), IsCartanSystem 𝒯) ∧
    (∀ T : Subgroup (UJ ε), IsCartanSub T → weylOrder T ≠ 0) ∧
    ∀ (μ : Measure (UJ ε)) [μ.IsHaarMeasure] (𝒯 : Finset (Subgroup (UJ ε))), IsCartanSystem 𝒯 →
      ∀ dt : ∀ T : Subgroup (UJ ε), Measure T, (∀ T ∈ 𝒯, (dt T).IsHaarMeasure) →
        ∀ F : UJ ε → ℝ≥0∞, Measurable F →
          ∫⁻ g, F g ∂μ = ∑ T ∈ 𝒯, (weylOrder T : ℝ≥0∞)⁻¹ *
            ∫⁻ t : T, ‖weylDisc (ujMat ε t)‖ₑ * ∫⁻ q, F (q.out⁻¹ * t * q.out) ∂quotMeas T (dt T) μ ∂dt T
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:InducedCharacterSupport

- Declaration: `GlobalTheory.Published.InducedCharacterSupport` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesCharacter.lean:291); route consumers 0; reconciliation class F PCVB-C-11; archive proof: none found.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: van den Ban / Harish-Chandra
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def InducedCharacterSupport : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (μ : Measure (UJ ε)) [μ.IsHaarMeasure] (a : ℕ) (j : Fin a → ℕ) (W : Flag n a),
    IsIsoFlag ε j W → (∀ i, 1 ≤ j i) → a ≠ 0 →
    ∀ (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V] [Nontrivial V]
      (σ : Matrix (Fin n) (Fin n) ℂ → (V →L[ℂ] V)), IsURepOn (mats (leviOne ε W)) σ → IsIrredOn (mats (leviOne ε W)) σ →
      ∀ (s : Fin a → ℂ) (X : Type) [NormedAddCommGroup X] [InnerProductSpace ℂ X] [CompleteSpace X]
        (ρ : Matrix (Fin n) (Fin n) ℂ → (X →L[ℂ] X)) (ι : indFun (ε := ε) ⊤ j W σ s →ₗ[ℂ] X),
        IsIndModel ⊤ (KG ε) (muK ε) _ ρ ι → ∀ h : IsCRepOn (UJset ε) ρ, ∃ Θ, IsGlobalChar μ (groupRep ε h) Θ ∧
          ∀ g, IsRegSS (ujMat ε g) → (∀ x, x * g * x⁻¹ ∉ flagM ε W) → Θ g = 0
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:KFiniteAnalyticUJ

- Declaration: `GlobalTheory.Published.KFiniteAnalyticUJ` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/HarishChandraModulesOn.lean:37); route consumers 0; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1953
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def KFiniteAnalyticUJ : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool) (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    [Nontrivial H] (σ : Matrix (Fin n) (Fin n) ℂ → (H →L[ℂ] H)),
    IsURepOn (UJset ε) σ → IsIrredOn (UJset ε) σ →
    ∀ v : H, IsKFin ε σ v → AnalyticOnUJ ε fun g => σ g v
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:InfinitesimalEquivalence

- Declaration: `GlobalTheory.Published.InfinitesimalEquivalence` (Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/IsAdmissibleSubOfFiniteDimensional.lean:151); route consumers 0; reconciliation class F PCVB-C-11; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Harish-Chandra 1953
- Location: see source
- Imported statement (Lean, verbatim):

```lean
def InfinitesimalEquivalence : Prop :=
  ∀ (n : ℕ) (ε : Fin n → Bool)
    (H₁ : Type) [NormedAddCommGroup H₁] [InnerProductSpace ℂ H₁] [CompleteSpace H₁] [Nontrivial H₁]
    (H₂ : Type) [NormedAddCommGroup H₂] [InnerProductSpace ℂ H₂] [CompleteSpace H₂] [Nontrivial H₂]
    (σ₁ : Matrix (Fin n) (Fin n) ℂ → (H₁ →L[ℂ] H₁)) (σ₂ : Matrix (Fin n) (Fin n) ℂ → (H₂ →L[ℂ] H₂)),
    IsURepOn (UJset ε) σ₁ → IsIrredOn (UJset ε) σ₁ → IsURepOn (UJset ε) σ₂ → IsIrredOn (UJset ε) σ₂ →
    ∀ e : kFinVec ε σ₁ ≃ₗ[ℂ] kFinVec ε σ₂, IsGKHom ε σ₁ σ₂ e.toLinearMap →
      ∃ (U : H₁ ≃ₗᵢ[ℂ] H₂) (c : ℝ), 0 < c ∧ (∀ g ∈ UJset ε, ∀ x, U (σ₁ g x) = σ₂ g (U x)) ∧
        ∀ v : kFinVec ε σ₁, U v = (c : ℂ) • (e v : H₂)
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:CuspidalExists

- Declaration: `GlobalTheory.Published.CuspidalExists` (Development/AbelianVarietyTheory/PublishedTheorems/PublishedFoundations/BlockTriangularOfSubOne.lean:215); route consumers 0; reconciliation class F PCVB-C-15; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Green 1955
- Location: existence of cuspidal irreducibles of GL_{n+1}(F_q)
- Imported statement (Lean, verbatim):

```lean
def CuspidalExists : Prop :=
  ∀ (k : Type) [Field k] [Fintype k] (n : ℕ),
    ∃ (d : ℕ) (ρ : Representation ℂ (GL (Fin (n + 1)) k) (Fin d → ℂ)), ρ.IsIrreducible ∧ IsCuspidal ρ
```
- What remains / notes: not opened in this pass (open access available; not reached)
- Manuscript consequence: citation correction (precise theorem number) once verified

### PUB:CuspidalRestrictsToInduced

- Declaration: `GlobalTheory.Published.CuspidalRestrictsToInduced` (Development/AbelianVarietyTheory/PublishedTheorems/PublishedFoundations/BlockTriangularOfSubOne.lean:219); route consumers 0; reconciliation class F PCVB-C-15; archive proof: unconditional.
- Status: **SOURCE_NOT_LOCATED**
- Source: proposed: Gelfand, Representations of the full linear group over a finite field (1970); Zelevinsky LNM 869
- Location: restriction of a cuspidal to the mirabolic is the Gelfand-Graev induced representation
- Imported statement (Lean, verbatim):

```lean
def CuspidalRestrictsToInduced : Prop :=
  ∀ (k : Type) [Field k] [Fintype k] (n : ℕ) (ψ₀ : AddChar k ℂ), ψ₀ ≠ 1 →
    ∀ (V : Type) [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
      (ρ : Representation ℂ (GL (Fin (n + 1)) k) V), ρ.IsIrreducible → IsCuspidal ρ →
      Nonempty ((restrictMirab n ρ).Equiv (mirabInduced n ψ₀))
```
- What remains / notes: not opened: paywalled (no institutional access in this session)
- Manuscript consequence: citation correction (precise theorem number) once verified

## 5. Existing ledger rows owned by S1

| Row | Old status | Proposed status | Reason |
|---|---|---|---|
| PCVB-Fth-6 | SOURCE_NOT_LOCATED | VERIFIED_DERIVED for the geometric-lemma part; split | `GeometricLemma` and `GeometricLemmaFiltration` verified (Z80 1.2, 1.3, 1.6). The Kudla filtration of the Weil representation's Jacquet module is a separate obligation for S2. |
| PCVB-E-14 | NEEDS_SPECIALIST_CHECK | SOURCE_NOT_LOCATED (partially verified) | BZ/Zelevinsky members verified except `TotallyDisjointProductIrreducible`, `TemperedProductOfSquareIntegrable`, `GenericityGL` and the three L-form statements. Depth-zero members transferred to S3. Recommend splitting E-14 into E-14a (Zelevinsky classification, S1), E-14b (L-form classification, S1), E-14c (depth zero, S3), E-14d (LLC, S3). |
| PCVB-C-11 | SOURCE_NOT_LOCATED | SOURCE_NOT_LOCATED | 21 members, none opened (paywall or not reached). `StrongApproxSU` to S2. |
| PCVB-C-10 | SOURCE_NOT_LOCATED | SOURCE_NOT_LOCATED | Schmid 1975 not accessible. |
| PCVB-C-15 | SOURCE_NOT_LOCATED | SOURCE_NOT_LOCATED | Green 1955 is open access but was not reached. |
| PCVB-C-16 | SOURCE_NOT_LOCATED | SOURCE_NOT_LOCATED | arXiv sources not reached; ownership S1/S2 to adjudicate. |
| PCVB-Fth-4 | SOURCE_NOT_LOCATED | SOURCE_NOT_LOCATED | classical branching law; no source opened. |

Widenings (master prompt section 8). The reconciliation proposed widening PCVB-C-11 by 16 statements and PCVB-E-14 by 8. The audit confirms these are not covered by one source each: PCVB-C-11's members draw on at least six distinct Harish-Chandra papers plus Godement and Knapp, and PCVB-E-14's on Zelevinsky 1980, BZ 1977, Tadić, a Langlands-quotient source and Moy-Prasad. Both rows should be split by source as in section 4 instead of being widened.

## 6. Final self-audit

1. Every assigned declaration (95) and every owned ledger row (7) appears in `Proposed_Ledger_Updates.tsv`.
2. Every VERIFIED row names a primary source and a theorem location that was read on the page (Z80, Henniart, Tadić, Casselman), with BZ 1977 Thm 2.5 for the admissibility clause.
3. Every VERIFIED_DERIVED row has its deduction written in section 4.
4. Convention-sensitive rows have explicit normalization notes: normalized induction and Jacquet functors (all BZ/Z rows), segment orientation (`segTerm`, `IsLSeg`, `IsSpeh`), the gamma/epsilon and functional-equation normalization (`LocalConverseGL`), moderate growth (`CasselmanWallach`), heights (`CuspRapidDecay`).
5. No proposed status rests on an abstract or a secondary citation. Page fetches were used to find locations; the verified statements were read as page images.
6. Every unresolved row is in `Blockers.md`.
7. The global ledger, the manuscript and other agents' directories were not edited.
8. Transferred rows are marked TRANSFER_TO_S3 in both TSVs and listed in section 1.

## 7. Summary by status (95 declarations)

| Status | Count | Route uses covered |
|---|---:|---:|
| VERIFIED_EXACT | 2 | 48 |
| VERIFIED_DERIVED | 11 | 824 |
| MISMATCH_REPAIRABLE | 1 | 45 |
| MISMATCH_SERIOUS | 0 | 0 |
| SOURCE_NOT_LOCATED | 76 | see TSV |
| NOT_EXTERNAL_OBLIGATION | 0 | 0 |
| TRANSFER_TO_S3 (not audited) | 5 | 80 |

- Total assigned obligations: 102 (95 declarations, 7 ledger rows).
- VERIFIED_EXACT: 2. VERIFIED_DERIVED: 11 (plus PCVB-Fth-6's geometric-lemma part).
- MISMATCH_REPAIRABLE: 1. MISMATCH_SERIOUS: 0.
- SOURCE_NOT_LOCATED: 76 declarations and 6 ledger rows.
- NOT_EXTERNAL_OBLIGATION: 0.
- Unresolved blockers: 77 declaration-level (76 SOURCE_NOT_LOCATED, 1 MISMATCH_REPAIRABLE) and 4 ownership items, grouped by source in `Blockers.md`.
