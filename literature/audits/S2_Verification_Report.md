# Source Audit S2: unitary groups, theta correspondence, Siegel–Weil, doubling, hermitian forms

Agent S2, 23 November 2026. Assignment base: `External_Theorem_Ledger.tsv` (181 lines) and `Published_Reconciliation.tsv` (311 declarations) in `Final_External_Source_Fidelity/`. The Lean archive was read from `lean.tar.gz` (sha256 `9631b4f0…c7fc`, identical to the Kernel Replay hash). No global ledger, manuscript or other agent's file was edited.

## 0. How sources were read

Sources were opened in three ways: arXiv and open journal PDFs through page fetches (Gan–Takeda, Jiang–Sun–Zhu, Shimura in Documenta, Mínguez on numdam, Gan–Qiu–Takeda, Harris–Kudla–Sweet), and pre-1997 journal articles through the OCR layer of the Göttingen digitization centre (GDZ), fetched page by page from the built-in browser (Kneser in Crelle 218, Li in Crelle 428, Kudla in Invent. Math. 83). The GDZ text is OCR and is noisy in formulas; every place where a verdict leans on OCR-read notation is marked. Weil (Acta 111 and 113), Kudla (Israel J. Math. 87), Ichino (Math. Z.), Howe (J. AMS 2, 1989; the AMS site refused the fetch and the browser stopped at a Cloudflare check), Jacobowitz, Landherr, Kottwitz, Moeglin–Vignéras–Waldspurger and the Piatetski-Shapiro–Rallis LNM could not be opened. I did not bypass any access control.

A row is VERIFIED only where a primary text was read at the theorem. A row whose source was identified but not opened is SOURCE_NOT_LOCATED with the candidate named; this is the conservative reading of the status list.

## 1. Ownership decisions and transfers

S2 owns the rows whose imported theorem is about unitary groups, the Weil representation, theta correspondence, Siegel–Weil and doubling, hermitian forms and lattices over CM fields, strong approximation for $SU$, and Shimura-variety inputs specific to the unitary construction.

Transfers (no S2 status assigned):

| item | declarations | to | reason |
|---|---|---|---|
| PCVB-Fth-6 | `GeometricLemma` (132 route), `GeometricLemmaFiltration` (26) | S1 | both are the Bernstein–Zelevinsky geometric lemma for $GL_n$ (`JacquetOfInducedFiltration`, `CellSemisimplification`); no Weil-representation content despite the row's wording |
| `SiegelSetUnitary` (66 live) | reduction theory package | S1 | Iwasawa, Siegel sets, height comparison, rapid decay of cusp forms on Siegel sets: Borel–Harish-Chandra / Moeglin–Waldspurger I.2 |
| `EisBL` (half of PCVB-V5), `SiegelEisensteinContinuation` (51 route) | meromorphic continuation of Siegel Eisenstein series | S1 | Langlands LNM 544 / Moeglin–Waldspurger IV |
| PCVB-V14 / Fth-11 | `CoefWeightedLoc` | S1 | weighted integrability of discrete-series matrix coefficients |
| N:ClozelDelorme | `PseudoCoefficientUpq` | S1 | pseudo-coefficients of real groups |
| PCVB-Fth-20 (part) | `RayField`, `PrincipalIdealSt`, `CMCurveGoodOutsidePrimeSt` | S5 / S6 | CM curves, ray class fields |
| PCVB-Fth-9, 13, 15, 16, 18, 19 | classical analysis, Hasse norm, Tate's thesis | S6 | classical monographs |

Note for S6: the S2 verdict on `HermitianHassePrinciple` uses the Hasse norm theorem for quadratic extensions, which is S6's row PCVB-Fth-15.

New obligation found: `GlobalTheory.Hk3.HoweUnram` is one of the thirteen hypotheses of `miStar2_of_allTrue_alt_alt` (live) and is named by no ledger row. It is listed below as row `HoweUnram`.

## 2. Verified rows

### 2.1 PCVB-Fth-7: `MinguezThetaGL` (route 26). VERIFIED_EXACT

**Imported statement.** $k$ a nonarchimedean local field, $n,m\ge1$, $\pi$ an irreducible smooth representation of $GL_n(k)$. If there is a nonzero $GL_n(k)$-map from $\mathcal S(M_{n\times m}(k))$ with the action $\omega(1,1,h)$ to $\pi$, then there is a unique irreducible smooth $\pi'$ of $GL_m(k)$ with $\operatorname{Hom}_{GL_m\times GL_n}(\omega,\pi'\otimes\pi)\ne0$, and that space is one-dimensional. The archive model (`GlobalTheory.SplitWeil.om`, SecondCountableAndT2LocalField.lean:40) is
$$\omega_\mu(g,h)\Phi(x)=\mu(\det g)\mu(\det h)^{-1}\lvert\det g\rvert^{b/2}\lvert\det h\rvert^{-a/2}\Phi(h^{-1}xg),\qquad x\in M_{b\times a}.$$

**Source.** A. Mínguez, Correspondance de Howe explicite: paires duales de type II, Ann. Sci. ÉNS (4) 41 (2008) 717–741, Théorème 1 part 1, p. 718 (= Corollaire 6.3, p. 734); model (1.4), p. 721: $\omega_{n,m}(g,g')=\nu(g)^{-m/2}\sigma_{n,m}(g,g')\nu(g')^{n/2}$, $\sigma_{n,m}(g,g')\Phi(x)=\Phi(g^{-1}xg')$.

**Hypotheses.** $F$ locally compact nonarchimedean of any residual characteristic; $n,m$ positive; $\pi$ irreducible smooth. Identical.

**Conclusion.** Existence and uniqueness of $\pi'$ with nonzero Hom, and dimension one. Identical.

**Conventions.** With $\mu=1$, $a=m$, $b=n$ the archive model is Mínguez's (1.4) term for term.

**Manuscript.** Cite Mínguez, Thm 1.

### 2.2 PCVB-Fth-7: `HoweDualityGL` (route 7). VERIFIED_DERIVED

**Imported statement.** For a smooth character $\mu$: if $\sigma$ (of $GL_r$) and $\tau,\tau'$ (of $GL_n$) are irreducible smooth and both pairs are quotients of $\omega_\mu$, then $\tau\cong\tau'$; and symmetrically.

**Source.** Mínguez 2008, Théorème 1 part 1.

**Deduction.** (i) $\omega_\mu=\omega_1\otimes(\mu\circ\det\boxtimes\mu^{-1}\circ\det)$, so $\operatorname{OmQuot}\,\mu\,\sigma\,\tau$ holds iff $\operatorname{OmQuot}\,1\,(\sigma\otimes\mu^{-1}\circ\det)\,(\tau\otimes\mu\circ\det)$ holds, and twisting is a bijection on irreducibles. (ii) Uniqueness of the $GL_r$-partner given $\tau$ is Théorème 1 with $G_n=GL_n$. (iii) For uniqueness of the $GL_n$-partner given $\sigma$, transpose $x\mapsto x^{T}$. It carries the archive model on $M_{n\times r}$ to Mínguez's $\omega_{r,n}$ composed with $\theta(g)=g^{-T}$ on both groups; the modulus exponents agree because $\lvert\det\theta(g)\rvert=\lvert\det g\rvert^{-1}$. Since $\sigma\mapsto\sigma\circ\theta$ is a bijection on irreducibles, Théorème 1 for $(G_r,G_n)$ gives (iii).

### 2.3 PCVB-Fth-7: `HoweDualityUnitary` (route 22). Split into two obligations

**Imported statement.** $k$ nonarchimedean of characteristic 0 (any residue characteristic), $E/k$ a quadratic field, $\psi$ nontrivial unitary, $J_A$ hermitian, $\xi J_B$ skew-hermitian, splitting characters with $\chi_A|_{k^\times}=\eta^{n}$, $\chi_B|_{k^\times}=\eta^{d}$, and a Schrödinger-model operator family `om` with `IsUWeilPair` (Heisenberg intertwining, a Siegel rule on the doubled space fixing the scalar by $\chi$, continuity). Conclusion `HoweDualityFor om` and for the swapped pair: for every irreducible admissible $\pi$, (a) there is a smooth $\Theta$ with $\omega\twoheadrightarrow\pi\otimes\Theta$ whose kernel is the intersection of kernels of $G$-maps to $\pi$, $\Theta$ of finite length with at most one maximal proper subrepresentation; (b) for irreducible smooth $\tau$, $\dim\operatorname{Hom}(\omega,\pi\otimes\tau)\le1$ and $\tau$ determines $\pi$.

**Source.** W.T. Gan, S. Takeda, A proof of the Howe duality conjecture, J. AMS 29 (2016) 473–493, read as arXiv:1407.1995v4 (I could not confirm that v4 is the journal text). Introduction: $F$ nonarchimedean of characteristic $\ne2$, any residual characteristic; unitary pairs included; splitting characters per Kudla [K2] as in Gan–Ichino §3; $\Theta(\pi)$ = maximal $\pi$-isotypic quotient; (HD)(i) $\theta(\pi)$ is $0$ or irreducible, (ii) $\theta(\pi)=\theta(\pi')\ne0\Rightarrow\pi\cong\pi'$; Theorem 1.2: (HD) holds.

**Deduction for the HD clauses.** (1) Any `om` with `IsUWeilPair` equals a Kudla-split Weil representation twisted by a continuous character of $U(J_A)\times U(J_B)$: Heisenberg intertwining fixes each operator up to a scalar (Stone–von Neumann and Schur), and the homomorphism property makes the scalar a character. HD is invariant under such twists. (2) If $\Theta$ had two distinct maximal proper subrepresentations $N,N'$, then $\Theta/(N\cap N')\cong\Theta/N\oplus\Theta/N'$ would be a semisimple quotient of length 2, contradicting (HD)(i). (3) A nonzero $f\colon\omega\to\pi\otimes\tau$ factors through $\pi\otimes\Theta(\pi)$, and $\operatorname{Hom}(\pi\otimes\Theta,\pi\otimes\tau)=\operatorname{Hom}_H(\Theta,\tau)=\operatorname{Hom}_H(\theta,\tau)$ (Schur's lemma for countable-dimensional irreducible $\pi$), of dimension at most 1; (HD)(ii) gives determination of $\pi$.

Status: **HD clauses VERIFIED_DERIVED. Finite-length clause SOURCE_NOT_LOCATED.** Gan–Takeda take finite length from Kudla, Invent. Math. 83 (1986). I opened that paper through GDZ OCR: it treats the pairs $(O,Sp)$ and I did not find a finite-length statement for $\Theta(\pi)$ in it. Candidate: Moeglin–Vignéras–Waldspurger, LNM 1291, ch. 3.

### 2.4 PCVB-Fth-10: `UnramifiedDoublingGL` (route 98). VERIFIED_DERIVED (medium)

**Imported statement.** $k$ nonarchimedean of characteristic 0; Haar measure on $GL_n(k)$ with $GL_n(\mathcal O)$ of mass 1; $\pi$ irreducible unramified with Satake parameter $\alpha$, $\omega$ its zonal spherical function. For $\operatorname{Re}s$ large,
$$\int_{GL_n(k)}f^\circ_s(\iota(g,1))\,\omega(g)\,dg=L(s+\tfrac12,\alpha)\,L(s+\tfrac12,\alpha^{-1})\prod_{i=1}^{n}\big(1-q^{-(2s+i)}\big),$$
where $f^\circ_s(pk)=\lvert\det a/\det d\rvert^{s+n/2}$ (`absRatio` is $\lvert\det a\rvert^2/\lvert\det p\rvert$).

**Source.** J.-S. Li, Non-vanishing theorems for the cohomology of certain arithmetic quotients, J. reine angew. Math. 428 (1992) 177–217, Theorem 3.1 (pp. 186–187), GDZ OCR. Li: Haar measure with $G(\mathcal O)$ of mass one; $\phi_{K,s}$ the unique $H(\mathcal O)$-invariant function in the normalized induction $\operatorname{Ind}_P(\lvert\nu\rvert^s)$ with $\phi_{K,s}(1)=1$; $\omega_\pi$ the zonal spherical function; $\int\phi_{K,s}(\iota(g,1))\omega_\pi(g)\,dg=L(s+\frac12,\pi,r)/d_H(s)$, with $d_H(s)=\prod_{i=1}^m\zeta_v(2s+i)$ in the row $GL(m)$; for $G=GL(n)$ Li says the identity is Proposition 6.1 of Piatetski-Shapiro–Rallis.

**Comparison.** $\lvert\det a/\det d\rvert^{s+n/2}=\lvert\nu\rvert^s\delta_P^{1/2}$ for the Siegel parabolic of $GL_{2n}$, so the archive's section is Li's normalized spherical section. For the split unitary group $L(s,\pi,r)=L(s,\pi)L(s,\pi^\vee)$, which is `lFactor α · lFactor α⁻¹`, and $1/d(s)$ is `invNormFactor`. The choices $\iota(g,1)$ versus $\iota(1,g)$ and $\omega(g)$ versus $\omega(g^{-1})$ only exchange $\pi$ and $\pi^\vee$, and the right side is symmetric.

**Residual risk.** Li's definition of $\nu$ (his (16)) and of $r$ in the split case were read through OCR; Piatetski-Shapiro–Rallis was not opened. If a second reader confirms (16), confidence becomes high.

### 2.5 SW-D (= R-1 = GC-5; doubled half of PCVB-V6): `SiegelWeilUnitaryConvergent` (42 live). VERIFIED_DERIVED for the identity; normalization split off

The prior specialist report (`Pre_Synthesis_Audit/SiegelWeil_R1/`) read S. Yamana, Pacific J. Math. 264 (2013) 235–256, Theorem 2 ($\delta=1$, $m-r>n$ or $r=0$, $\kappa=1$ for $m>n$). I re-read its bridge lemmas. Bridges B-SW.1 (Cartan involution), B-SW.2 (holomorphic value), B-SW.4 (side clauses) and B-SW.5 (doubled to Schrödinger) stand on the statement of Yamana's Theorem 2 and are accepted.

The measure step does not meet the present standard. Lemma B-SW.3(a) assumes the identity it is meant to normalize, so it does not pin the measure; part (b) identifies Yamana's implicit $dh$ as the probability measure through C. Li's IHES lecture notes and Xiong's Math. Z. normalization. Gan–Qiu–Takeda (arXiv:1207.4709, §3.1) normalize theta integrals by $\tau(H)^{-1}dh$ (volume 1, $\tau(U)=2$), which is consistent, but I did not find a convergent-range identity with an explicit $\kappa$ there.

So: **SW-D identity VERIFIED_DERIVED, and a new split obligation SW-D($\kappa$), "$\kappa\cdot\operatorname{vol}([U(V)],dh)=1$", SOURCE_NOT_LOCATED.** SW-D($\kappa$) is shared by `WeilSiegelFormulaUnitary` (iii) and `SiegelWeilStd`. Repair routes: open Ichino, Math. Z. 255 (2007), Thm 1.1 (which by Li's notes states the Tamagawa measure and $\kappa=\frac12$), or prove $\kappa\operatorname{vol}=1$ by matching the $\lvert a\rvert^{m/2}$ components of the Siegel constant terms of both sides with Rallis's constant-term formula.

### 2.6 PCVB-V5 / Fth-1: `SiegelWeilStd`. VERIFIED_DERIVED (modulo SW-D($\kappa$))

**Imported statement** (HypothesesS.lean:11): for $A$ with $\min(r,s)=0$ (anisotropic case, $r(A)=0$), all $m,n\ge1$, $K$-finite $\Phi$, the Eisenstein value at $(m-n)/2$ equals $c\cdot⨍_D\theta$, $c=1$ if $n<m$ and $c=2$ otherwise.

**Source.** Yamana 2013, Theorem 2, $\delta=1$, hypothesis "$r=0$ or $m-r>n$", with $\kappa=1$ for $m>n$ and $\kappa=2$ for $m\le n$ (read by the prior specialist; not re-opened here). The archive's constant matches; $K$-finite $\Phi$ is a special case of Yamana's "all $\varphi$". The measure normalization is SW-D($\kappa$). `EisBL`, the other half of V5, is transferred to S1.

### 2.7 PCVB-C-12: `LandherrSt` (16), `Landherr` (11 live), `HermitianHassePrinciple` (6), `HermitianLocalGlobal` (5). VERIFIED_DERIVED

**Imported statements.** Landherr: over a CM field $E$, nondegenerate hermitian $G,G'$ of equal rank with the same signature at every complex embedding and $\det G/\det G'\in N(E^\times)$ are congruent, $G'=P^TGP^c$. Hasse: $E/F$ quadratic number fields, congruence over every completion implies global congruence. LocalGlobal: (a) over a nonarchimedean local $K$ of characteristic $\ne2$ (any residue characteristic), $L/K$ quadratic: congruent iff $\det G/\det G'\in N(L^\times)$; (b) the Landherr statement with local congruence at all finite places of $E^+$ in place of the determinant condition.

**Source.** G. Shimura, Arithmetic of hermitian forms, Documenta Math. 13 (2008) 739–774. Lemma 1.6 (p. 745): in the local case ($F$ a nonarchimedean completion of a global field; $K$ quadratic or $F\times F$), two hermitian spaces are isomorphic iff $\dim V=\dim V'$ and $d_0(\phi)=d_0(\phi')$, where $d_0$ is the class of $(-1)^{\lfloor n/2\rfloor}\det\phi$ in $F^\times/N(K^\times)$ (§1.2); the proof is referred to Shimura's Euler Products and Eisenstein Series, Prop. 5.3. Theorem 2.2(i) (p. 748): over a global field the isomorphism class is determined by $n$, the indices $\sigma_v$ at real places not split in $K$, and $d_0(\phi)$, proved from Lemma 1.6 and the Hasse principle; p. 747 credits Landherr, Abh. Math. Sem. Hamburg 11 (1936) 245–248.

**Deductions.** Landherr: every real place of $E^+$ is nonsplit in a CM field; equal signatures give equal $\sigma_v$; equal dimension makes the sign in $d_0$ equal, so the determinant condition gives equal $d_0$; apply Thm 2.2(i). Hasse: local congruence everywhere gives equal $n$ and $\sigma_v$, and $\det G/\det G'$ is a local norm everywhere, hence a global norm by the Hasse norm theorem for the cyclic extension $E/F$; apply Thm 2.2(i). LocalGlobal (a): every nonarchimedean local field of characteristic $\ne2$ is a completion of a global field; apply Lemma 1.6. (b): as Hasse.

**Conventions.** Shimura writes $\Phi'=P\Phi\,{}^tP^\rho$; the archive's $G'=P^TGP^c$ is the same relation with $P$ replaced by $P^T$.

**Manuscript.** sec8_kernel.tex line 419 cites Scharlau, Ch. 10, Thm 6.9, with a TODO on the numbering. Citation correction: Shimura 2008, Thm 2.2(i), with Landherr 1936. The statement used there (dimension, discriminant in $\mathbb Q^\times/N(K^\times)$, signature) matches.

### 2.8 PCVB-C-16: `BesselUniquenessReal` (3). VERIFIED_DERIVED (medium)

**Source.** D. Jiang, B. Sun, C.-B. Zhu, Uniqueness of Bessel models: the archimedean case, GAFA 20 (2010) 690–709 (arXiv:0908.1728v2), Theorem A: for $G=U(p,q)$, $n\ge2r+1$, $p\ge r$, $q\ge r+1$, $S_r=N_{S_r}\rtimes G_0$ with $G_0=U(p-r,q-r-1)$, a generic unitary character, and irreducible $\pi$, $\pi_0$ in the class $\mathcal{FH}$ (Fréchet, smooth, moderate growth, admissible, $Z(\mathfrak g)$-finite), $\dim\operatorname{Hom}_{S_r}(\pi\hat\otimes\pi_0,\chi_{S_r})\le1$ for continuous maps.

**Comparison.** `IsFrame` gives $m+2r+1=n$, a rank-$r$ isotropic frame and an anisotropic vector orthogonal to both, which is the $r$-th Bessel subgroup; `IsGeneric` asks all coefficients nonzero; functionals are Sobolev-continuous on smooth vectors. Bridges: smooth vectors of an irreducible unitary representation lie in $\mathcal{FH}$; a finite-dimensional irreducible $\pi_0$ lies in $\mathcal{FH}$; the sign of $h(z,z)$ is moved to JSZ's orientation by replacing $J$ with $-J$, which has the same unitary group. The genericity definitions were matched at the level of the summary, hence medium confidence.

### 2.9 SA: `StrongApproxSU`, three forms (37 live). VERIFIED_DERIVED

**Imported statements.** (1) TwistedTraceFormula/NotIsCompactUnivFv.lean:33: $E/F$ CM, $J$ nondegenerate hermitian, $M\ge2$, $S$ a finite set of places with $SU_S$ noncompact, then $SU(\mathbb A)\subset\overline{SU(F)\,SU_S}$. (2) SettingBlocks.lean:385: indefinite at some archimedean place implies $SU(F)$ dense in $SU(\mathbb A_f)$. (3) PublishedAut.lean:34: $S$ one split finite place.

**Source.** M. Kneser, Starke Approximation in algebraischen Gruppen. I, J. reine angew. Math. 218 (1965) 190–203 (GDZ OCR). (1.1), pp. 190–191, defines strong approximation as density of $G_kG_S$ in $G_A$. Satz 2 (p. 191): strong approximation holds for every simply connected $k$-almost-simple classical group, the exceptions being of type $D_4$ and the unitary groups of anisotropic hermitian forms over noncommutative division algebras with involution of the second kind (introduction, pp. 191–192). §5 (p. 199) treats $SU(X)$ over a commutative quadratic extension, through quaternion norm-one groups in dimension 2 and binary subforms above.

**Deduction.** $SU(J)$, $M\ge2$, is simply connected and absolutely almost simple of type ${}^2A_{M-1}$ over the commutative quadratic $E/F$, so it is not an exception. Noncompactness of $G_S$: assumed in (1); $SU(p,q)$ with $p,q\ge1$ in (2); $SU(J)(F_v)\cong SL_M(F_v)$ at a split $v$ in (3).

**Manuscript.** Cite Kneser 1965, Satz 2.

### 2.10 V21 (Bessel nonvanishing for $U(r+k,r+1)$)

Unchanged VERIFIED_DERIVED. The prior pass opened Xue's author PDF and Beuzart-Plessis's arXiv text. I did not re-audit it.

## 3. NOT_EXTERNAL_OBLIGATION rows

**`DoublingMethodLocalZetaIntegrals` (route 43).** DiscreteSpectrumResidualClassification.lean:6 defines it as `ResidueKilled.DM`, and DoublingMethodOfEisensteinFacts.lean:7 proves it from `CuspRapidDecay` (S1), `SiegelEisensteinContinuation` (transferred to S1) and `UnusedSlot72` (= `True`). The external content therefore lives in those two rows. The human proof must write the archive's reduction `dm_of_two`.

**PCVB-Fth-17.** The "thirteen hypotheses" of `miStar2_of_allTrue_alt_alt` are `HarishChandraFinite`, `CuspRapidDecay`, `DiscreteSeriesCover`, `HarishChandraModules`, `CasselmanWallach`, `HoweUnram`, `WeilRepresentationUnitaryPair`, `WeilSiegelFormulaUnitary`, `SiegelWeilUnitaryConvergent`, `DoublingMethodLocalZetaIntegrals`, `UnramifiedDoublingGL`, `DiscreteSeriesClassification`, `StrongApproxSU`. The row is a bundle; each member is audited in its own row (S1 or S2). `SiegelSetUnitary` is transferred to S1.

## 4. SOURCE_NOT_LOCATED rows

Each entry gives the imported statement in brief, the candidate source and why it is not verified.

| row | statement | candidate | why not verified |
|---|---|---|---|
| GC-4 (`WeilRepresentationUnitaryPair`, 262 route) | global Weil representation of $U(S)(\mathbb A)\times U(T)(\mathbb A)$ on $W(F)$-quasi-periodic theta functions: preserves theta functions, intertwines the Heisenberg action, $\omega(\gamma,\gamma')f(0)=f(0)$ for rational points, continuity, $L^2$ isometry on a fundamental domain, and at split places $\ell(\omega(g,h)f)=r\,\chi_T(x)^{-1}\chi_S(y)\,\ell(f)$ | Weil, Acta 111 (1964); Kudla, Israel J. Math. 87 (1994); Harris–Kudla–Sweet, JAMS 9 (1996) §1 | Weil and Kudla paywalled; HKS (1.15), (1.19), (1.31) restate Kudla's splitting with citation. The statement is a bundle; at minimum the split-place formula and the lattice-model isometry need exact locations. The archive proves it internally (`WeilDatumExistence.weilDatumExists`) |
| F4-C1 (+4 F statements) | Stone–von Neumann, metaplectic representation, unitary intertwiners, eighth-root constant | Weil 1964; Mumford, Tata III ch. I | not opened |
| F4-C2 | Weil index at an unramified quadratic place | Weil 1964; Rao, PJM 157 (1993) (open) | not compared in this pass |
| F4-C3 (+`KudlaSplittingSplitUnitary`) | Kudla splitting, unit values off $p$ | Kudla 1994 | paywalled |
| SW-D($\kappa$) | probability-measure normalization | Ichino, Math. Z. 255 (2007) Thm 1.1 | see 2.5 |
| `WeilSiegelFormulaUnitary` (76 live) | (i) continuous-seminorm bound for $\int\lvert\theta\rvert$; (ii) integrability; (iii) SW for $2n<m$ | Yamana Thm 2 for (iii); Weil, Acta 113 (1965), n° 51 Prop. 8 for (i), (ii) | (iii) is VERIFIED_DERIVED modulo SW-D($\kappa$); (ii) only through Yamana's restatement of Weil's criterion; (i) the seminorm form is stronger than absolute convergence and was not found in an opened source |
| SW-C / PCVB-C-6 (+4 F statements) | Fourier-coefficient (local density) form, $2n<M$, used with $n=1$ | Weil, Acta 113 (1965) | paywalled |
| PCVB-V6 | two declarations | | doubled half = SW-D (verified); Fourier half = SW-C |
| PCVB-V13 / Fth-2 (+`RallisTowerUnitary`) | Rallis's constant-term formula, theta tower | Rallis, Compositio 51 (1984) (numdam, open) | not compared in this pass |
| `DoublingMethod` (14) | continuation, pole order $\le1$ at $(b-n)/2$, basic identity, zeta continuation | Piatetski-Shapiro–Rallis LNM 1254; Tan, Canad. J. Math. 51 (1999); Yamana, Invent. 196 (2014) | not opened |
| `RallisInnerProductConvergent` (4) | Rallis inner product formula for $n<m\le2n$ | Gan–Qiu–Takeda (2014); Yamana (2014) | not compared; Li 1992 Thm 2.1 covers only $n>2n'+4e-2$ |
| `HoweDualityUnitary` finite length | $\Theta(\pi)$ of finite length | MVW LNM 1291 ch. 3 | see 2.3 |
| `HoweDualityReal` (184 route) | $\Theta(\mathbf 1)$ in the polynomial Fock space of $U(X)_\infty$ has finite length and a unique irreducible quotient | Howe, JAMS 2 (1989) | text not retrievable |
| `ComplementaryThetaInert` (3) | at an inert place, $\mathcal S(V'\otimes W)$ modulo augmentation is irreducible and receives a map from $\mathcal S(V\otimes W)$, $V=V'\oplus H^r$ | Kudla–Sweet, Israel J. Math. 98 (1997); HKS 1996 | not compared |
| `HoweUnram` (new) | spherical vectors lie in the span of the other group's orbit of the vacuum | Howe, PSPM 33 (1979); MVW ch. 5 | not opened; check residue characteristic |
| PCVB-Fth-3, Fth-4, Fth-5 (+`FinitenessOfHermitianClasses`) | $(GL_a,GL_b)$ duality on polynomials; $U(n+1)\downarrow U(n)$ branching; Weyl modules, Schur, finiteness of class numbers | Howe, TAMS 313 (1989); Goodman–Wallach; Borel–Harish-Chandra (1962) | not opened; archive proves the first two internally |
| PCVB-V19 / Fth-8 | root exchange, linear-model seesaw | Ginzburg–Rallis–Soudry (2011) ch. 7 | not opened |
| PCVB-Fth-12 (+`ThetaRationalInvariance`) | adelic/classical theta dictionary, rational invariance | Weil 1964 | not opened |
| PCVB-Fth-14 | level structures on PEL moduli, lifting through level covers | Kottwitz, JAMS 5 (1992) §5; Lan (2013) ch. 1 | not opened |
| PCVB-C-7, Fth-20 (`SiegelMassRatioCM`) | Siegel mass formula in ratio form | Siegel; Shimura; Gan–Hanke–Yu | not opened |
| PCVB-C-8 | explicit-constant genus mean of primitive sublattices | Schmidt, Duke 35 (1968); Siegel 1945 | explicit constants unlikely verbatim; probably a local proof insertion |
| PCVB-C-9, C-13 | mass-formula leaves, unfolding; `genLinVolume` | | proved in the archive only |
| PCVB-G-3 | `intInert_of` (weak approximation, Jacobowitz at unramified inert places) | Jacobowitz, AJM 84 (1962); Shimura 2008 Lemma 1.6 for the field part | not compared |
| TAM | $\sum_j\operatorname{covol}(\Gamma_j\backslash SU(\mathbb R))\cdots$ | Kottwitz, Ann. 127 (1988); Weil, Adeles and Algebraic Groups | not opened |
| PCVB-D-18 (+5 L statements, N:LabesseWaldspurger) | base change for definite unitary groups, isobaric transfer | Labesse; Mok; Arthur–Clozel; Labesse–Waldspurger CRM 31 | not opened |
| N:RegSiegelWeil | `RegularisedSiegelWeilFirstTerm` | Ichino, Math. Z. 247 (2004); Gan–Qiu–Takeda (arXiv, open) | not compared |
| N:HilbertModular (5 statements) | Deligne–Pappas model, $q$-expansion, Koecher, Kodaira–Spencer, de Rham rank | Rapoport, Compositio 36 (1978); Deligne–Pappas, Compositio 90 (1994) (numdam, open) | not compared |

## 5. Manuscript consequences

- sec8_kernel.tex l. 419 (Landherr): replace the Scharlau citation with Shimura, Documenta Math. 13 (2008), Thm 2.2(i), crediting Landherr (1936). Citation correction only.
- When the theta sections of Part II are written (R1–R6 of sec11), the following citations are verified and can be used as is: Mínguez Thm 1; Gan–Takeda Thm 1.2; Kneser Satz 2; Li Thm 3.1; Jiang–Sun–Zhu Thm A; Yamana Thm 2 (with the measure stated explicitly as in SW-D($\kappa$)).
- `DoublingMethodLocalZetaIntegrals`: local proof insertion (the archive's reduction to the continuation of Siegel Eisenstein series).
- `WeilRepresentationUnitaryPair`, `WeilSiegelFormulaUnitary`(i) and PCVB-C-8: likely local proof insertions if exact published statements cannot be found.

## 6. Self-audit

1. Every assigned obligation appears in `Proposed_Ledger_Updates.tsv` (ledger aliases R-1, GC-5, PCVB-V5, V6, V13, V19, C-6, SW-C, Fth-1, 2, 7, 8, 10, 20 included as separate lines). Transferred rows are listed in §1 and are not given statuses.
2. Every VERIFIED row names a primary theorem location (Mínguez Thm 1; Gan–Takeda Thm 1.2; Li Thm 3.1; Yamana Thm 2; Shimura Lemma 1.6, Thm 2.2(i); JSZ Thm A; Kneser Satz 2; V21 unchanged).
3. Every VERIFIED_DERIVED row has its deduction written in §2.
4. Convention checks are written for each verified row (Weil models, sections, measures, hermitian matrix conventions, sign of $h(z,z)$, splittings).
5. No proposed status rests on an abstract or a citing paper alone. Where a verdict uses OCR text (Li, Kneser, Kudla) this is stated. The measure step of SW-D, which rested on lecture notes, was split off rather than kept.
6. Every unresolved item is in `Blockers.md`.
7. The global ledger, the manuscript and other agents' directories were not edited.
8. Transfers are identified in §1 and in `Assigned_Rows.tsv`.

## 7. Summary by status

Counted over the 42 distinct obligations S2 audited (ledger aliases that mirror a component are not double counted; 7 transferred items excluded).

| status | count |
|---|---|
| VERIFIED_EXACT | 1 |
| VERIFIED_DERIVED | 9 |
| MISMATCH_REPAIRABLE | 0 |
| MISMATCH_SERIOUS | 0 |
| SOURCE_NOT_LOCATED | 30 |
| NOT_EXTERNAL_OBLIGATION | 2 |
| **total assigned obligations** | **42** |
| unresolved blockers | 30 (all SOURCE_NOT_LOCATED; see Blockers.md) |

Weighted by route consumers, the verified set covers `UnramifiedDoublingGL` (98), `SiegelWeilUnitaryConvergent` (42), `StrongApproxSU` (37), `MinguezThetaGL` (26), `HoweDualityUnitary` (HD part, 22), the four hermitian classification statements (38 together) and `HoweDualityGL` (7). The two largest open items are `WeilRepresentationUnitaryPair` (262) and `HoweDualityReal` (184), followed by `WeilSiegelFormulaUnitary` (76).
