# Blockers (S3)

Unresolved items only. Each entry says what is missing and the fastest way to close it.

## A. SOURCE_NOT_LOCATED

| # | obligation | route uses | what is missing | fastest closure |
|---|---|---|---|---|
| A1 | `StandardCosocleGL` | 53 | a primary statement of the Langlands classification of irreducible representations of $\mathrm{GL}_n$ in segment form (unique irreducible quotient of $Q(\Delta_1)\times\cdots\times Q(\Delta_h)$ in a no-precedence order) | Harris–Taylor 1999 preprint pp. 192–197 (Jimmie had supplied it to the Row0b pass); else Silberger, Math. Ann. 236 (1978) + Zelevinsky 9.3 + tempered classification |
| A2 | `LanglandsExhaustionGL` | 32 | same | same |
| A3 | `LanglandsMultisegments` | 31 | same, plus: $L(\mathfrak m+\mathfrak n)$ is a subquotient of $L(\mathfrak m)\times L(\mathfrak n)$ | as A1, plus Moeglin–Waldspurger, J. reine angew. Math. 372 (1986) or Aubert, Trans. AMS 347 (1995) |
| A4 | `PCVB-E-14` (parent) | row | inherits A1–A3 | closes with A1–A3 |
| A5 | `ClozelCohomological` | 20 | Clozel 1990, Lemme 3.14 (inaccessible; Clozel 1991 says the complex case was left to the reader) | library copy of Clozel 1990, or Vogan–Zuckerman 1984 Thm 5.5 and 6.16 with Enright 1979 |
| A6 | `V.ClozelCohC` | 5 | same, with the sign convention of the coefficient system | same |
| A7 | `RegularAlgebraicPurity` | 11 | Clozel 1990, Lemme 4.9 and Lemme 3.14 | library copy |
| A8 | `ClozelPurity` | 9 | Clozel 1990, Lemme 4.9; the archive assumes only algebraic (not regular) and any totally complex field, which must be checked against the lemma's hypotheses | library copy |
| A9 | `V.ClozelConjC` | 5 | Clozel 1990, Théorème 3.13 (field hypothesis) | library copy |
| A10 | `PCVB-D-19` (parent) | row | inherits A7–A9 | |
| A11 | `LocalLanglandsExists` | 13 | existence of the Langlands–Deligne constants with the three `IsDeligneEps` properties (Deligne 1973, Thm 4.1), and that `IsTateEps`'s Gauss sum is Tate's $\varepsilon(\tfrac12,\chi,\psi)$ for ramified $\chi$ | Deligne LNM 349 or Tate, Corvallis 1979 §3 (AMS site blocked by a challenge in this session) |
| A12 | GC-1.9W (`LocalLanglandsGL` beyond (a)–(d)) | 168 | `eps` (A11), `prod` (A3), `sph`/`sat` (Satake, S1), uniqueness (A13), `FieldCompatible` (from A13). Also: clause-level tracing of which clauses the 168 route consumers use | close A3, A11, A13; trace consumers in Lean |
| A13 | S3-U (every `IsRec` map is rec) | n/a | Lemma U is written (Verification_Report §12); blocked by A2 and A11; cross-family input `BrauerDegreeZero` | close A2, A11 |
| A14 | `LocalArtinExists` | 1 | a primary statement of local class field theory with the reciprocity map and its local-global compatibility | Serre, *Corps locaux* XIII §4; Cassels–Fröhlich ch. VI–VII |

## B. MISMATCH_REPAIRABLE (repair specified, for the integration agent)

| # | obligation | repair |
|---|---|---|
| B1 | GC-1.0 | replace the manuscript's Harris–Taylor + Caraiani 2012 citation by the Row0b chain (Verification_Report §2) |
| B2 | `CaraianiTempered` | cite Caraiani 2012 Thm 1.2 plus the criterion "tempered iff coefficients in $L^{2+\varepsilon}(G/Z)$ for all $\varepsilon$" (Cowling–Haagerup–Howe 1988), which S1 should verify |

## C. Ownership ambiguity

| # | item | issue |
|---|---|---|
| C1 | PCVB-D-6 / PCVB-V9 (`LocCFT`, `LocAb`) | local class field theory in the form "pro-$l$ abelianization of $G_{L_v}$ is $\mathbb Z_l^{[L_v:\mathbb Q_l]}\times\mathbb Z_l$, inertia onto the first factor", used in `TaylorWilesObstructionBound`. Not a Langlands normalization. Recommended owner: S4. `LocalArtinExists` stays with S3 (A14). |

## D. Cross-family dependencies (watch-list for the reconciliation agent)

S3 rows proposed as verified rely on these results owned by other agents. If any fails, the listed S3 rows must be reopened.

| input | owner | S3 rows depending on it |
|---|---|---|
| Berger 2002 Thm 0.7 (de Rham implies pst) | S4 (mandatory recheck) | GC-1.7; CaraianiLocalGlobal and CaraianiLocalGlobalDual (pst at $w\mid l$) |
| `HeckeLAdicCharacterDeRham` | S4 | AlgebraicCharacterWD, HeckeLAdicParameterAboveAlt |
| Gelfand–Kazhdan ($\pi\circ{}^tg^{-1}\cong\pi^\vee$) | S1 | GaloisRepOfPolarizedCuspidal, CaraianiLocalGlobal, CaraianiTempered |
| Flath tensor product theorem | S1 | GaloisRepOfPolarizedCuspidal/Pair, CaraianiLocalGlobal(Dual), CaraianiTempered |
| irreducible smooth implies admissible; finite length of induced (`BernsteinZelevinskyFiniteness`) | S1 | LocalConverseGL, DepthZeroJacquetInjective, ZelevinskyPolynomialRing |
| Wigner's lemma (cohomological implies regular algebraic) | S1 | CaraianiLocalGlobal(Dual) |
| global Artin reciprocity (`GlobalArtinReciprocity`, `IsGlobalArtin`) | S5 | GaloisRepOfPolarizedCuspidal/Pair (`pol`), AlgebraicCharacterWD |
| Brauer induction (`BrauerDegreeZero`) | other (SerreLinRep group) | S3-U |
