# S4 Blockers

Only unresolved items. Ordered by risk to the proof, not by count.

## Highest risk

- **PCVB-D-11 (= V15), Thorne R = T, `P1core`; PCVB-D-12 (= V4), Kato.** Importance A, not opened. These are the S4-family rows that could invalidate a branch.
- **GC-1.12/A-HT.** HT-jump sign for Hecke characters ($\{-n\}$ versus the cyclotomic Hodge–Tate convention). 31 + 7 route consumers. A sign error here would propagate to every use of `HeckeLAdicCharacterAbove`.
- **PCVB-D-1/NORM.** The archive fixes local invariants by $\mathrm{inv}(\kappa_\varpi\cup\chi_{\mathrm{Frob}})=1$. Poitou–Tate exactness needs this to be a $v$-independent unit times the canonical invariant. Needs the cup-product/reciprocity formula (Serre, Corps locaux XIV §1).

## SOURCE_NOT_LOCATED

- PCVB-E-9c: LitFont; DDExact. Candidate: candidates: Wach, Bull. SMF 124 (1996); Berger, Compositio 140 (2004).
- PCVB-D-1/NORM: existence clause of IsLocalInvariants / IsNormalised in PoitouTateDuality, PoitouTateNormalised; TameSymbol. Candidate: candidates: Serre, Corps locaux, ch. XIV §1 (cup product of a character with a Kummer class); Milne ADT I Example 1.6; NSW ch. VII §2.
- PCVB-D-1/TQ: GlobalTheory.Published.TameQuotient. Candidate: candidates: NSW Theorem 7.5.3 (structure of the tame Galois group); Serre, Corps locaux IV.
- PCVB-D-1/rest: x1: h^2 + h^0 + 2d <= h^1; global Euler characteristic, Greenberg-Wiles, cardinality forms. Candidate: candidates: Milne ADT I.5.1 (global Euler characteristic), Wiles, Ann. of Math. 141 (1995) Prop. 1.6, DDT Thm 2.19.
- GC-1.12/A-HT: HT-jump clause of HeckeLAdicCharacterAbove and HeckeLAdicCharacterDeRham (jumps {-n(iota o tau)}). Candidate: Kisin-Ren 2009 Lemma 3.1.3 (V_L(D(G)) = t_L.L) gives the filtration of the Lubin-Tate character.
- PrismaticDieudonne: GlobalTheory.Published.PrismaticDieudonneHodge. Candidate: candidates: Anschütz-Le Bras, Forum Math. Pi 11 (2023); Scholze-Weinstein, Camb. J. Math. 1 (2013) §5; BMS, Publ. IHES 128 (2018) §14.
- PCVB-E-4: BlochKato.RationalDuality; BlochKato.IntegralDuality; BlochKato.DimFormula; H^1_f, exp*, exponent_le. Candidate: Bloch-Kato, in The Grothendieck Festschrift I (1990) 333-400, Prop. 3.8, Cor. 3.8.4 (candidates).
- BerthelotOgus: CrystallineSmoothLift; CrystallineDeRham. Candidate: Berthelot-Ogus, Notes on Crystalline Cohomology (1978), Thm 7.? (candidate).
- PCVB-E-1: Tate 1967 inputs: m kills H^1(H_K, O_C); Ax-Sen-Tate; normalized trace decomposition. Candidate: Tate, p-divisible groups, Driebergen 1966 (Springer 1967) §3 (candidate).
- PCVB-E-2: Hodge-Tate decomposition of de Rham reps; gr^i B_dR^+ = C_p(i) integrally. Candidate: Fontaine II §1.5 (B_dR^+ a complete DVR with residue field C); Sen 1980.
- PCVB-E-3: TateFilteredInvariants; fontCore (Step A of Theorem TB(a)). Candidate: Tate 1967 Thm 2; Fontaine III.
- PCVB-E-7: Wach lattices; specialization at zeta_{p^n}-1; sandwich q^{-(M0+h0)}; LevelMapHodgeFiltration. Candidate: Wach, Bull. SMF 124 (1996) 375-400; Berger, Compositio 140 (2004) 1473-1498.
- PCVB-E-8: Herr complex, class formula, HerrClassNaturalExtension, adm16, adm17, F2. Candidate: Herr, Bull. SMF 126 (1998) 563-600; Benois, Duke 104 (2000); Berger, Doc. Math. Extra Vol. Kato (2003).
- PCVB-E-10: Wach module as value of the prismatic F-crystal. Candidate: Abhinandan (2023); Du-Liu-Moon-Shimizu (2022).
- PCVB-V8: Wach and Berger clauses p3, p4, p5, p9, p10, SATcore, F1, F2, Delta-invariant forms. Candidate: Wach 1996; Berger 2004 (Limites de représentations cristallines).
- PCVB-D-2: Mazur's presentation lemma (obs_pres). Candidate: Mazur, Deforming Galois representations, MSRI Publ. 16 (1989) §1.6 (candidate).
- PCVB-D-8: residually multiplicity-free Cayley-Hamilton algebra. Candidate: Bellaïche-Chenevier, Astérisque 324 (2009) ch. 1 (candidate).
- PCVB-D-9: pmodEx (Taylor-Wiles-Kisin patching). Candidate: Taylor-Wiles 1995; Kisin, Ann. of Math. 170 (2009).
- PCVB-D-11 (= V15): P1core: Thorne's localized R = T at nice points, n = 3, 4. Candidate: Thorne, J. Inst. Math. Jussieu 11 (2012) and later (candidates).
- PCVB-D-12 (= V4): Kato's theorem in the range used, with exists_admissible_hecke_projection_nonvanishing. Candidate: Kato, Astérisque 295 (2004); Rubin, Euler Systems (2000).
- PCVB-D-13: AdjointLiftingTheorem. Candidate: Allen, Duke 165 (2016); Newton-Thorne, Publ. IHES 134 (2021).
- PCVB-D-15: exponent l^{c(2e)}, c(m) = m(m+5)/2. Candidate: Soulé, Invent. Math. 55 (1979); Dwyer-Friedlander, Trans. AMS 292 (1985).
- PCVB-D-16: Kolyvagin system of Gauss sums. Candidate: Rubin, Invent. Math. 103 (1991); Mazur-Rubin, Kolyvagin systems, Mem. AMS 799 (2004).
- PCVB-Fcov-4: inputs of familyExistsPos_holds, trivFlagOnHodge_of_fargues, exists_sandwich_of_hodge_tate_free. Candidate: Fargues part: see FHT-odd; Zarhin's trick: transfer to S5.

## Definitional translations to confirm (internal, not external)

- PCVB-E-6: archive prisms use classical completeness and a Frobenius on each $A[1/d]$, $d\in I$, glued by `Φ_nat`, instead of on $\mathcal{E}[1/\mathcal{I}]$.
- GC-1.10: archive period rings equal Fontaine's (internal half unchanged).

## Ownership needing reassignment

- PCVB-E-11 → S6 (lifting-the-exponent, Legendre, Kummer, Weierstrass preparation: elementary number theory).
- PCVB-E-12 → S3 (characters with prescribed local components: class field theory).
- PCVB-E-13 → S5 (CM theory of the Weber function).
- PCVB-E-14 → S3 (local Langlands, Bernstein-Zelevinsky, Moy-Prasad).
- PCVB-D-4 → S6 (Krull height theorem, Nakayama, prime avoidance).
- PCVB-D-5 → S6 (Grothendieck connectedness (SGA 2 XIII)).
- PCVB-D-14 → S6 (Serre multiplicities (Algèbre locale)).
- PCVB-D-10 → S2 (Hida theory for definite unitary groups).
- PCVB-D-17 → S6 (Ferrero-Washington).
- PCVB-D-18 → S2 (Arthur-Clozel base change, automorphic induction).
- PCVB-D-19 → S3 (Galois representations of RACSDC representations, purity).
- PCVB-D-20 → S6 (Herbrand-type triviality from Bernoulli numbers).
- PCVB-Fcov-4 (Zarhin's trick) → S5 (abelian varieties).
