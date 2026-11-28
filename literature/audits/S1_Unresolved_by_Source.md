# Blockers (S1)

Unresolved items only, grouped by the source that would close them, heaviest route use first. 'Paywalled' means the source could not be opened in this session; signing in to a university library in the built-in browser (Springer, JSTOR, Cambridge, AMS ebooks) would let a later pass read it directly.

## A. Mismatch awaiting repair

- `BernsteinUnitaryProductIrreducible` (45 route uses). Stated for every non-archimedean local field; verified only for characteristic 0 (Tadić 1986, Theorem D). Repair: add `CharZero k` to the cited form (all route uses are at completions of number fields, to be confirmed from the consumers) or open Bernstein, LNM 1041 (1984).

## B. SOURCE_NOT_LOCATED, by source

### Moeglin-Waldspurger (972 route uses)

- `CuspRapidDecay` (878): MW95 I.2.18 (rapid decrease of smooth cuspidal functions of uniform moderate growth); HC68 ch. I. not opened: paywalled (no institutional access in this session). Once MW I.2.18 is confirmed for functions that are left G(F)-invariant, right-invariant under an open subgroup of G(A_f), smooth at infinity, of uniform moderate growth and cuspidal along all proper parabolics, the Lean form follows in two lines: if |phi(g)| <= C_N ||g||^{-N} on a Siegel set S with G(A)=G(F)S (MW I.2.1), then for any g pick g'=gamma g in S; since inf_gamma ||gamma g|| <= ||g'||, |phi(g)| inf_gamma||gamma g||^N <= C_N. Height comparability (MW I.2.2) covers the Lean height (product of operator norms at the places tau and coordinate sup-norms at finite v). Conventions: Lean setting: G = U(V) over a CM extension E/F (V nondegenerate hermitian), as an F-group; IsAutFun includes finite-level smoothness; IsCuspFun = vanishing constant terms along unipotent radicals of stabilizers of isotropic subspaces (maximal parabolics), equivalent to all proper parabolics. No K-finiteness or Z-finiteness is assumed in Lean, so MW's version for uniformly moderate smooth functions (not only automorphic forms) is the one needed.
- `CuspTraceClass` (29): MW95 I.2.? / Gelfand-PS: R(f) on L^2_cusp is trace class for f in C_c^infty. not opened: paywalled (no institutional access in this session) Conventions: Lean f in CcGA V (compactly supported smooth) for U(V); check smoothness class.
- `CuspFormsBoundedGL` (14): MW95 I.2.18 for GL_a with |phi| invariant under the split centre. not opened: paywalled (no institutional access in this session)
- `CuspDecayBound` (12): MW95 I.2.18 and its proof (uniform constants in terms of finitely many derivatives). not opened: paywalled (no institutional access in this session). Lean asks for a uniform bound C*sum c_l in terms of finitely many derivative bounds; this quantitative form is stronger than the bare statement and must be read off the proof.
- `EisensteinIsotropicLine` (9): Eisenstein series on U(V) induced from the line stabilizer: convergence for Re s > (n-1)/2, constant term with c(s), meromorphy, functional equation c(s)c(-s)=1. not opened: paywalled (no institutional access in this session) Conventions: convention-sensitive: s normalization (exponent s+(n-1)/2), Haar measure on the unipotent radical with vol(fundamental domain)=1, unramified E/F hypothesis.
- `CuspDecaySobolev` (7): MW95 I.2.18 proof (Sobolev-type uniform bound). not opened: paywalled (no institutional access in this session). Quantitative uniformity; check against the printed proof.
- `CuspSemisimpleReal` (7): cusp forms with a Casimir eigenvalue lie in the span of cuspidal automorphic subrepresentations. not opened: paywalled (no institutional access in this session)
- `CuspBounded` (5): MW95 I.2.18 (boundedness of cuspidal functions and their derivatives). not opened: paywalled (no institutional access in this session)
- `EisensteinResidueLine` (3): nonzero residue at s=(n-1)/2. not opened: paywalled (no institutional access in this session) Conventions: as EisensteinIsotropicLine
- `DiscreteSpectrumResidual` (3): Theoreme (introduction) and I.11 (residual spectrum = Speh representations). not opened in this pass (open access available; not reached) (numdam) Conventions: Lean bundles existence, uniqueness, multiplicity one and local components (local Speh); the local-component clause also needs Jacquet's description.
- `CuspRapidDecaySiegelGL` (1): MW95 I.2.18 for GL_a (Siegel-set form). not opened: paywalled (no institutional access in this session)
- `LanglandsSquareIntegrable` (1): Langlands' square-integrability criterion via cuspidal exponents. not opened: paywalled (no institutional access in this session)
- `LeviCentreFiniteUnitary` (1): constant terms of Z-finite forms are Z-finite on the Levi. not opened: paywalled (no institutional access in this session)
- `LeviBlockCentreFinite` (1): as above for GL_d blocks of the Levi. not opened: paywalled (no institutional access in this session)
- `LeviCentreInducedUnitary` (1): Z-finiteness of forms induced from Z-finite Levi data. not opened: paywalled (no institutional access in this session)
- `CuspDiscreteDecompositionGL` (0): discreteness of the cuspidal spectrum of GL_a. not opened: paywalled (no institutional access in this session)
- `CuspFiniteVectorsGL` (0): irreducible subrepresentations of L^2_cusp have admissible finite parts. not opened: paywalled (no institutional access in this session)

### Harish-Chandra (655 route uses)

- `HarishChandraFinite` (342): see source. not opened: paywalled (no institutional access in this session)
- `AutomorphicFormsFiniteGL` (190): see source. not opened: paywalled (no institutional access in this session)
- `DiscreteSeriesClassification` (92): see source. not opened in this pass (open access available; not reached) Conventions: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- `AdmissibleReal` (15): finite multiplicity of K-types in a cuspidal automorphic representation of GL_a over totally real F. not opened: paywalled (no institutional access in this session)
- `KFiniteVectorsUnitary` (9): see source. not opened in this pass (open access available; not reached)
- `HolomorphicDiscreteSeries` (4): see source. not opened: paywalled (no institutional access in this session) Conventions: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- `AutomorphicFormsFiniteUnitary` (3): see source. not opened: paywalled (no institutional access in this session)
- `WeylIntegrationFormula` (0): see source. not opened: paywalled (no institutional access in this session)

### Green (88 route uses)

- `GreenCuspidal` (88): parametrization of cuspidal characters of GL_d(F_g) by regular characters / irreducible polynomials. not opened in this pass (open access available; not reached) (Trans. AMS open archive) Conventions: Lean value formula tau theta(y) = (-1)^{d-1} sum_i theta(z^{g^i}) on elliptic regular y; sign convention to be checked against Green.

### as StandardCosocleGL (63 route uses)

- `LanglandsExhaustionGL` (32): as StandardCosocleGL. Every irreducible is an L-form quotient. Same missing source. Conventions: as StandardCosocleGL
- `LanglandsMultisegments` (31): as StandardCosocleGL. Uniqueness of the L-multisegment and L(m+n) a subquotient of L(m) x L(n). Same missing source (the <Delta>-form analogue is Z80 6.1(b) and 7.1). Conventions: as StandardCosocleGL

### Langlands classification for GL_n in the L(Delta) form (53 route uses)

- `StandardCosocleGL` (53): Z80 states only the <Delta>-form (6.1) and 9.1/9.7/9.12; the unique-irreducible-QUOTIENT form for <D_1>^t x...x<D_r>^t (D_i not preceding D_j for i<j) is not stated in Z80. Candidate sources: Silberger, The Langlands quotient theorem for p-adic groups, Math. Ann. 236 (1978) combined with Z80 9.3; Rodier, Seminaire Bourbaki 587 (1982); Kudla, PSPM 55 (1994) section 2. None opened. Conventions: ordering convention: Lean IsOrderedForm (no D_i precedes D_j for i<j) with cosocle; must match the chamber/ordering of the cited Langlands quotient theorem.

### Harish-Chandra 1966 Thm 16 (uniqueness by parameter) (50 route uses)

- `DiscreteSeriesUpqUnique` (50): see source. not opened in this pass (open access available; not reached) Conventions: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.

### Jacquet-Shalika (46 route uses)

- `JacquetShalikaRigidity` (32): Theorem 4.4 (isobaric strong multiplicity one). not opened: paywalled (no institutional access in this session) Conventions: Lean compares Satake multisets almost everywhere and concludes equality of the multisets of cuspidal constituents (with ranks); matches JS 4.4 shape.
- `JacquetShalikaBound` (14): Corollary 2.5: q^{-1/2} < |alpha| < q^{1/2}. not opened: paywalled (no institutional access in this session) Conventions: Lean hypothesis pi.IsUnitary on CG E a: confirm it means unitary cuspidal (generic) as in JS.

### Gelfand-Kazhdan (1975) (29 route uses)

- `GelfandKazhdanDual` (29): pi~ = pi o (transpose-inverse) locally, globalized by multiplicity one. not opened: paywalled (no institutional access in this session) Conventions: Lean Paired pi pi invTOp: confirm the pairing is the global integral pairing.

### Dixmier-Malliavin (26 route uses)

- `DixmierMalliavinFactorisation` (26): Theoreme 3.3. not opened: paywalled (no institutional access in this session) Conventions: Lean: G with closed embedding into GL_n(C) (a linear Lie group), f in C_c^infty pulled back from matrices; finite sum of convolutions g_i*h_i with supports in V and in supp f.

### Flath (22 route uses)

- `FlathFactorisation` (22): tensor product theorem. not opened: paywalled (no institutional access in this session) (AMS ebook) Conventions: Lean takes an arbitrary irreducible UNITARY representation of U(V)(A_F) (no admissibility hypothesis). Flath's main theorem is for irreducible admissible representations; the unitary version needs G(A) type I / (G_v,K_v) Gelfand pairs at almost all v. Check that the cited source covers the unitary form, or add admissibility.

### Harish-Chandra 1966 Thm 16 (18 route uses)

- `DiscreteSeriesUpqExists` (18): see source. not opened in this pass (open access available; not reached) Conventions: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.

### Harish-Chandra 1966 (formal degree) (18 route uses)

- `FormalDegreeCompactDual` (18): see source. not opened in this pass (open access available; not reached) Conventions: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.

### Green 1955 (18 route uses)

- `GreenRegularCharacters` (11): as GreenCuspidal. not opened in this pass (open access available; not reached) (Trans. AMS open archive) Conventions: as GreenCuspidal
- `GreenSeriesSt` (7): Green series. not opened in this pass (open access available; not reached)
- `CuspidalExists` (0): existence of cuspidal irreducibles of GL_{n+1}(F_q). not opened in this pass (open access available; not reached)

### Jantzen (15 route uses)

- `InducedSimpleLowestAlcove` (15): II.5.6 (H^0(lambda) simple for lambda in the closure of the lowest alcove). not opened: paywalled (no institutional access in this session) Conventions: Lean condition lambda_i - lambda_j + (j-i) <= p for i<j is <lambda+rho, alpha^vee> <= p for positive roots of GL_N: the closed lowest alcove, as in II.5.6.

### Serre (15 route uses)

- `BrauerDegreeZero` (15): Brauer's induction theorem (Thm 19/20) and its degree-zero corollary. not opened: paywalled (no institutional access in this session) Conventions: Lean needs chi - dim(V)*1 in span_Z{Ind_H(chi_H) - Ind_H(1)}; this is not Brauer's theorem verbatim (Brauer gives chi = sum c_i Ind chi_i). The degree-zero form must be located (e.g. Serre ch.10 corollary or Tate, Corvallis 'Number theoretic background' 1.?) or derived.

### Godement 1948 (15 route uses)

- `SchurOrthogonalitySquareIntegrable` (15): see source. not opened: paywalled (no institutional access in this session)

### Borel (12 route uses)

- `BorelCasselman` (7): Lemma 4.7 (V^I -> (V_N)^{T_0} bijective). not opened in this pass (open access available; not reached) (GDZ) Conventions: Jacquet module normalization (twist) irrelevant for bijectivity.
- `BorelInjC` (5): cuspidal cohomology injects into cohomology. not opened: paywalled (no institutional access in this session)

### Harish-Chandra 1966 (11 route uses)

- `DiscreteSeriesCoverExists` (11): see source. not opened in this pass (open access available; not reached) Conventions: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.
- `DiscreteSeriesCharacter` (0): see source. not opened in this pass (open access available; not reached) Conventions: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.

### Bernstein-Zelevinsky (10 route uses)

- `TotallyDisjointProductIrreducible` (10): BZ77 Thm 4.2 (p.454) covers rho_1 x...x rho_r for CUSPIDAL rho_i only. No located source states irreducibility of pi_1 x pi_2 for arbitrary irreducible pi_i whose cuspidal supports have no pair rho, rho' with rho' in {nu^{-1}rho, rho, nu rho}. Suggested proof: the hypothesis implies that no segment of the Zelevinsky multisegment of pi_1 is linked or juxtaposed with one of pi_2; a geometric-lemma argument (pi_1 (x) pi_2 occurs once in r(pi_1 x pi_2)) plus pi_1 x pi_2 = pi_2 x pi_1 then gives irreducibility. Needs a source or a written proof.

### Langlands LNM 544 Lemma 3.7 (10 route uses)

- `LanglandsLemmaUnitary` (10): cuspidal components along standard parabolics: existence/uniqueness, vanishing criterion, cuspidal exponents. Langlands LNM 544 (IAS retyped copy) was opened: Lemma 3.7 (pp.34-36) is the vanishing criterion in the classical Gamma\G setting; the adelic unitary-group form and the existence/uniqueness of cuspidal components (MW I.3.4) were not verified. not opened: paywalled (no institutional access in this session) for MW.

### Harish-Chandra 1966 + transport between forms (10 route uses)

- `DiscreteSeriesHermitianUnique` (10): see source. not opened in this pass (open access available; not reached) Conventions: convention-sensitive where parameters enter: Lean HC parameter lam with lam_a - (n-1)/2 in Z, strictly decreasing; lowest K-type lam + rho_n - rho_c; Haar normalization sc for the formal degree.

### Zelevinsky (8 route uses)

- `TemperedProductOfSquareIntegrable` (8): Z80 9.7(a) gives irreducibility of products of unlinked <D>^t; unitary square-integrables with unitary central characters give nested, hence unlinked, segments. Missing: the characterization of temperedness (tempered irreducible = subrepresentation of unitary induction from square-integrable; Harish-Chandra / Silberger / Waldspurger 2003 Prop. III.4.1; or Jacquet 1977 for GL_n). Not opened. Conventions: Lean IsTemperedCoeff and IsSqIntCoeff are coefficient conditions; must be matched to the source's definition of tempered.

### Jacquet-Shalika 1981 II (8 route uses)

- `StrongMultOneReal` (8): strong multiplicity one for cuspidal reps of GL_a over F. not opened: paywalled (no institutional access in this session)

### Rodier (7 route uses)

- `GenericityGL` (7): heredity of Whittaker functionals under parabolic induction. Lean: if parInd(rho) is psi-generic then rho has a nonzero (Levi) psi-Whittaker functional. Not opened. Conventions: Whittaker character conventions (superdiagonal sum) to be matched.

### Shalika (5 route uses)

- `CuspidalMultiplicityOne` (5): Theorem 5.5 / multiplicity one. not opened: paywalled (no institutional access in this session)

### Gelfand-Kazhdan (4 route uses)

- `GelfandKazhdanReal` (4): archimedean analogue. not opened: paywalled (no institutional access in this session)

### Schmid (4 route uses)

- `DiscreteSeriesLowestKType` (4): Blattner lowest K-type. not opened: paywalled (no institutional access in this session)

### Weyl (4 route uses)

- `WeylBranching` (4): Gelfand-Tsetlin branching U(n+1) -> U(n), GL_{n+1}(C) -> GL_n(C). not opened: paywalled (no institutional access in this session)

### Casselman (3 route uses)

- `NewformRep` (3): newform -> cuspidal automorphic representation with given Hecke polynomials. not opened in this pass (open access available; not reached) (GDZ) Conventions: convention-sensitive: infinitesimal character {1/2+j, 3/2-k+j} and twist by |.|^j in the Hecke polynomial; arithmetic vs analytic normalization.

### Clozel-Delorme (3 route uses)

- `PseudoCoefficientUpq` (3): existence of K-finite pseudo-coefficients of discrete series. not opened in this pass (open access available; not reached) (GDZ)

### Jiang-Sun-Zhu (3 route uses)

- `BesselUniquenessReal` (3): multiplicity one for real unitary Bessel models. not opened in this pass (open access available; not reached) (arXiv); ownership possibly S2 (unitary groups)

### Labesse-Waldspurger (2 route uses)

- `LabesseWaldspurger` (2): convergence inputs of the twisted trace formula. not opened: paywalled (no institutional access in this session); the Lean statement is a bespoke conjunction for unitary groups in the D7 setting; ownership possibly S2.

### Harish-Chandra 1953 (1 route uses)

- `AdmissibleClosure` (1): see source. not opened in this pass (open access available; not reached)
- `AdmissibleCoefficientsAnalytic` (0): see source. not opened in this pass (open access available; not reached)
- `LeviSubmoduleDense` (0): see source. not opened in this pass (open access available; not reached)
- `KFiniteAnalyticUJ` (0): see source. not opened in this pass (open access available; not reached)
- `InfinitesimalEquivalence` (0): see source. not opened in this pass (open access available; not reached)

### Arthur-Clozel (1 route uses)

- `ArthurClozelStrongTC` (1): cyclic base change for GL_a, prime degree: cuspidal pi not fixed by twisting lifts to a cuspidal. not opened: paywalled (no institutional access in this session)

### Langlands (0 route uses)

- `Langlands.Induced` (0): classification for U(p,q): standard modules, Langlands quotients, character identities. not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- `Langlands.Quotient` (0): classification for U(p,q): standard modules, Langlands quotients, character identities. not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- `Langlands.Limit` (0): classification for U(p,q): standard modules, Langlands quotients, character identities. not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- `Langlands.StandardSpan` (0): classification for U(p,q): standard modules, Langlands quotients, character identities. not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- `Langlands.StandardIndependent` (0): classification for U(p,q): standard modules, Langlands quotients, character identities. not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)
- `Langlands.TemperedLevi` (0): classification for U(p,q): standard modules, Langlands quotients, character identities. not opened in this pass (open access available; not reached) (IAS preprint); route_consumers 0 (used only through the bundle LanglandsClassification)

### Harish-Chandra regularity theorem (Trans. AMS 119 (1965)) (0 route uses)

- `CharacterRegularity` (0): see source. not opened in this pass (open access available; not reached)

### van den Ban / Harish-Chandra (0 route uses)

- `InducedCharacterSupport` (0): see source. not opened: paywalled (no institutional access in this session)

### Gelfand (0 route uses)

- `CuspidalRestrictsToInduced` (0): restriction of a cuspidal to the mirabolic is the Gelfand-Graev induced representation. not opened: paywalled (no institutional access in this session)

## C. Ownership to adjudicate

- `BesselUniquenessReal` / PCVB-C-16: archimedean Bessel uniqueness for unitary groups; S1 (representation theory) or S2 (unitary groups).
- `LabesseWaldspurger`: bespoke conjunction of twisted-trace-formula convergence statements for unitary groups in the D7 setting; S1 or S2.
- PCVB-Fth-6: split; the Kudla filtration of the Jacquet module of the Weil representation goes to S2.
- PCVB-E-14: split; depth-zero and LLC members to S3 (`DepthZeroJacquetInjective`, `DepthZeroSupport`, `DepthZeroInduction`, `MoyPrasadJacquetIso`, `DepthZeroCuspidalLL`).
- `FlathFactorisation` (class A under GC-1.2, a verified S3 row): the archive states the unitary, non-admissible form; S3 should confirm GC-1.2 does not depend on that form, or S1 should source the unitary tensor-product theorem.
