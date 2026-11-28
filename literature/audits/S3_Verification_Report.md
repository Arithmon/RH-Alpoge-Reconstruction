# Source Audit S3: Galois representations, local-global compatibility, local Langlands, Weil–Deligne

23 November 2026. Agent S3 of the parallel external-source fidelity audit. Written by Claude for Jimmie Adriazola.

Scope. The S3 family of `External_Theorem_Ledger.tsv` and `Published_Reconciliation.tsv` (both in `Final_External_Source_Fidelity/`, read as the current assignment base). No file outside `Source_Audit_S3/` was edited. The global ledger, the manuscript, the Lean tree and the Row0b package were read only.

## 0. Reading standard used in this pass

A source counts as **opened** only if its printed text was read in this session from the primary document:
- arXiv papers were read from the arXiv HTML rendering (ar5iv) of the author's text, with the mathematics read from the LaTeX source attached to each formula;
- numdam / centre-mersenne papers were read from the journal PDF, through its text layer;
- Göttingen (GDZ) scans with no text layer (Henniart, Invent. Math. 1993; Moy–Prasad, Comment. Math. Helv. 1996) were rendered page by page and read as page images.

No status in this report rests on an abstract, a search snippet, a fetch summary or a citing paper. Where a needed source could not be opened, the row says so and is left unresolved.

Sources opened in this pass:

| key | source | what was read |
|---|---|---|
| [BLGGT] | Barnet-Lamb, Gee, Geraghty, Taylor, *Potential automorphy and change of weight*, Ann. of Math. 179 (2014) 501–609; arXiv:1010.2561 | §1 notation (Art normalization, rec, WD, HT sign, $r_{l,\imath}(\chi)$ for algebraic characters), §2.1 definitions (regular algebraic, polarized), Theorem 2.1.1 in full with its proof references |
| [LGC2] | BLGGT, *Local-global compatibility for $l=p$, II*, Ann. Sci. ÉNS 47 (2014); arXiv:1105.2242 | Theorem A; §1 statement that the main result of Caraiani 2012 gives $\imath\mathrm{WD}(r_{l,\imath}(\Pi)\vert_{G_{F_v}})^{F\text{-ss}}\cong\mathrm{rec}(\Pi_v\otimes\lvert\det\rvert^{(1-m)/2})$ for $v\nmid l$, in BLGGT's normalization |
| [Car12] | Caraiani, *Local-global compatibility and the action of monodromy on nearby cycles*, Duke Math. J. 161 (2012); arXiv:1010.2188 | Theorems 1.1, 1.2; Corollary 5.9 and its proof (tempered iff pure, via Taylor–Yoshida Lemma 1.4.3) |
| [Car14] | Caraiani, *Monodromy and local-global compatibility for $l=p$*, Algebra Number Theory 8 (2014); arXiv:1202.4683 | Theorem 1.1 and the proof outline in §1 |
| [He93] | Henniart, *Caractérisation de la correspondance de Langlands locale par les facteurs ε de paires*, Invent. Math. 113 (1993) 339–350 | pp. 339–343 (Théorème 1.1, Corollaire, Remarque, §2.1–2.4), pp. 347–348 (proof of Lemme 3.3, Lemme 3.5, Théorème 4.1), page images from GDZ |
| [He02] | Henniart, *Une caractérisation de la correspondance de Langlands locale pour GL(n)*, Bull. SMF 130 (2002) 587–602 | §1 (Théorèmes 1.3–1.9), §2.1–2.9 (description of the extended correspondence), numdam text |
| [Ze80] | Zelevinsky, *Induced representations of reductive p-adic groups II*, Ann. Sci. ÉNS 13 (1980) 165–210 | introduction; §1.9; §3.1–3.3; §4.2; §6.1; §7.1–7.5; §8.4–8.5; §9.1–9.10; §10 (numdam text layer, OCR) |
| [MP96] | Moy, Prasad, *Jacquet functors and unrefined minimal K-types*, Comment. Math. Helv. 71 (1996) 98–121 | pp. 98–99 (introduction), pp. 110–111 (Lemma 5.1, Theorem 5.2), pp. 113–116 (§6.2–6.7, Proposition 6.7), page images from GDZ |
| [ABPS] | Aubert, Baum, Plymen, Solleveld, *Depth and the local Langlands correspondence*, in *Arbeitstagung Bonn 2013*, Progr. Math. 319 (2016); arXiv:1311.1606 | Theorem 2.9 and its proof opening |
| [He01] | Henniart, *Sur la conjecture de Langlands locale pour GL_n*, J. Théor. Nombres Bordeaux 13 (2001) | pp. 167–169 (text layer; already opened by the Row0b pass) |
| [Clo91] | Clozel, *Représentations galoisiennes associées aux représentations automorphes autoduales de GL(n)*, Publ. IHÉS 73 (1991) | searched for its uses of [Clozel 1990] Lemme 3.14 and Lemme 4.9 (text layer). Used only to locate. |

Sources needed but **not opened** (access): Clozel, *Motifs et formes automorphes*, Ann Arbor proceedings (1990); Deligne, *Les constantes des équations fonctionnelles des fonctions L* (LNM 349, 1973); Tate, *Number theoretic background* (Corvallis, 1979; the AMS page answered with a Cloudflare challenge, which I did not attempt); Casselman, *GL_n* (Durham 1977); Silberger, *The Langlands quotient theorem for p-adic groups* (1978); Harris–Taylor 2001, §I.3 (the user-supplied preprint used by the Row0b pass is not in the project folder); Serre, *Corps locaux*.

## 1. Assignment and transfers

Ownership follows the theorem the proof imports. Full list in `Assigned_Rows.tsv`. Owned: GC-1.0 and its class-L statement `CaraianiTempered`; the class-A statements under GC-1.1, GC-1.2 (Clozel part), GC-1.3, GC-1.9, GC-1.12 (Weil–Deligne part); PCVB-E-14 (Zelevinsky classification, segments, depth zero, local Langlands); PCVB-D-19; the new source group Henniart1993; `LocalArtinExists` under PCVB-D-6. Two new obligations were opened by this pass: **GC-1.9W** (scope of `LocalLanglandsGL`) and **S3-U** (uniqueness of `IsRec` maps).

Transfers recommended (not audited here):
- to **S1**: `FlathFactorisation`, `BernsteinZelevinskyFiniteness`, `GenericityGL`, `TemperedProductOfSquareIntegrable`, `V.NewformRep` (GL2Newforms);
- to **S4**: `HeckeLAdicCharacterAbove`, `HeckeLAdicCharacterDeRham`, `DeRhamPotSemistable` (mandatory Berger recheck), PCVB-D-6 / PCVB-V9 (`LocCFT`, `LocAb`: the pro-$l$ abelianization of local Galois groups used in the Taylor–Wiles obstruction bound), PCVB-D-9, D-10, D-11, D-12, D-13, V4, V15;
- to **S5**: PCVB-G-1 (global reciprocity, CM), `SemistableReductionSt` (SGA 7 IX), PCVB-E-12;
- to **S2**: PCVB-D-18 (base change for unitary groups);
- to **S6**: PCVB-D-7 (Chebotarev).

Cross-family inputs that S3 rows consume and that other agents own: Gelfand–Kazhdan (contragredient of generic representations, S1 group GelfandKazhdan), irreducible smooth implies admissible (S1, inside `BernsteinZelevinskyFiniteness`), Berger 2002 (S4), global Artin reciprocity (S5, `GlobalArtinReciprocity`), Brauer induction (`BrauerDegreeZero`, SerreLinRep group), the equivalence "tempered iff coefficients in $L^{2+\varepsilon}$" (S1). Each S3 row below names the cross-family inputs it uses. A row is proposed as verified only for the S3 content; the reconciliation agent must check the named inputs against the other agents' results.

---

## 2. GC-1.0: the manuscript's citation for Row0b

**Required.** The manuscript must cite sources that actually give Row0b.

**Finding.** Unchanged from the Row0b audit: Harris–Taylor 2001 with Caraiani 2012 do not give the $l=p$ clauses, exclude a nontrivial polarizing character and exclude $a=1$. Re-read in this pass: [Car12] Theorem 1.1 assumes $n\ge2$, $\Pi^\vee\cong\Pi\circ c$ and $p\ne l$; [Car14] Theorem 1.1 is the $l=p$ companion under the same hypotheses.

**Repair (citation correction).** Cite the chain closed in Row0b: [BLGGT] Theorem 2.1.1; [LGC2] Theorem 1.1; Berger 2002 Théorème 0.7 (subject to S4's recheck); Harris–Taylor 2001 (properties of rec); Henniart 2001; Bushnell–Henniart 2011 Theorem 2; Lubin–Tate 1965 and Kisin–Ren 2009 for $a=1$. Caraiani 2012 and 2014 may be cited in addition for full Frobenius-semisimplified compatibility in the conjugate self-dual case (§5 below).

**Status: MISMATCH_REPAIRABLE.** Manuscript consequence: citation correction only.

## 3. `CaraianiTempered` (class L under GC-1.0; 4 route consumers)

**Required (Lean, `CaraianiTempered.lean:13`).** $L$ CM, $n\ge2$, $\pi$ in `CuspSub L n` with `IsCsd` and `IsCohomological`. For every finite $y$ and every irreducible $\sigma$ with $\pi$.`IsLocComp y σ`, `IsTemperedCoeff σ.ρ`, where `IsTemperedCoeff` $\pi$ means: for every $\varepsilon>0$, every matrix coefficient $g\mapsto\lVert l(\pi(g)v)\rVert$ with $l$ smooth descends to $G/Z$ and lies in $L^{2+\varepsilon}(G/Z)$ (`IsTemperedCoeff.lean:15-22`).

**Source.** [Car12] Theorem 1.2 (arXiv:1010.2188, Introduction): $n\ge2$, $L$ any CM field, $\Pi$ cuspidal with $\Pi^\vee\simeq\Pi\circ c$ and $\Pi_\infty$ cohomological for an irreducible algebraic $\Xi$; then $\Pi$ is tempered at every finite place. Repeated as Corollary 5.9.

**Hypotheses.**
- CM field, $n\ge2$, cuspidal: match.
- `IsCohomological` is $(\mathfrak g,K)$-cohomology of $\pi\otimes\Xi$ for some algebraic $\Xi$ (`IsTemperedGLOfIsUnitaryLSeg.lean:293-295`): match.
- `IsCsd` is $\pi\circ\theta\cong\pi$ with $\theta=$ (complex conjugation)$\circ$(transpose inverse, twisted by $\Phi$) (`ExpoConjOfIsCsd.lean:440-447`). Passing to $\Pi^\vee\cong\Pi\circ c$ uses $\pi\circ{}^tg^{-1}\cong\pi^\vee$, which is Gelfand–Kazhdan (S1 input).
- `IsLocComp y σ` means $\sigma\cong\pi_y$ (Row0b D3(c), Flath; S1 input).

**Convention.** Caraiani's "tempered" is the usual notion for an irreducible smooth representation with unitary central character. The archive's notion is coefficients in $L^{2+\varepsilon}(G/Z)$ for every $\varepsilon>0$. The central character of a conjugate self-dual cuspidal $\pi$ on a CM field is unitary: $\omega^{-1}\circ c=\omega$ gives $\lvert\omega\rvert\cdot\lvert\omega\circ c\rvert=1$, and $\lvert\omega\rvert=\lVert\cdot\rVert^t$ globally forces $t=0$. The two notions of temperedness agree for such representations by Cowling–Haagerup–Howe's criterion. That equivalence was **not opened** here; it is an S1 analytic input.

**Status: MISMATCH_REPAIRABLE.** The theorem is exactly in the source; the archive's definition of tempered differs from the source's and the repair is one cited equivalence (tempered iff $L^{2+\varepsilon}$ coefficients, Cowling–Haagerup–Howe 1988), owned by S1. Manuscript: no change beyond citing Caraiani 2012 Thm 1.2.

## 4. Class-A statements under GC-1.1: `GaloisRepOfPolarizedPair` (11) and `GaloisRepOfPolarizedCuspidal` (27)

**Required (Lean, `GaloisRepOfPolarizedCuspidal.lean:57-90`, `GaloisRepOfPolarizedPair.lean:12`).** $E$ CM, $l$, $\iota$, $a\ge1$, $\pi$ cuspidal, $\chi$ a Hecke character of $E^+$ with $\pi$ regular algebraic and polarized (`PolarizedPair`: sign $\chi_v(-1)=(-1)^a$ and a nondegenerate pairing; `IsPolarized`: the same sign and $\pi\circ\theta\cong\pi\otimes(\chi\circ N)^{-1}$). Then there are $r$, $wt$, $\mathrm{HT}$ with `IsGalRepOf`:

| field | content |
|---|---|
| `cont`, `ss` | $r$ continuous, semisimple |
| `pol` | $r^c\cong r^\vee\otimes\epsilon_l^{1-a}\mu\vert_{G_E}$, $\mu$ the $l$-adic character of $\chi$ (`IsLAdicCharOf`) |
| `away` | for $w\nmid l$, every `IsRec` map rc and $\sigma\cong\pi_w$: $\iota\mathrm{WD}(r\vert_{G_w})^{F\text{-ss}}\cong\mathrm{rc}(\sigma\otimes\lvert\det\rvert^{(1-a)/2})$ |
| `pure` | for $w\nmid l$, that WD representation twisted by $\lvert\mathrm{Art}^{-1}\rvert^{wt/2}$ is `tempered` |
| `weights`, `weights_conj` | HT numbers from `infChar`; $\mathrm{HT}(\tau c)=wt-\mathrm{HT}(\tau)$ |
| `above` | at $w\mid l$: de Rham with HT jumps; if $\sigma$ has an Iwahori-fixed vector, semistable and $\mathrm{wdAt}=\mathrm{rc}(\sigma\otimes\lvert\det\rvert^{(1-a)/2})$ for every `IsRec` rc; crystalline if $\sigma$ spherical |

**Source.** [BLGGT] Theorem 2.1.1, read in full: $(\pi,\chi)$ regular algebraic, cuspidal, polarized $\Rightarrow$ continuous semisimple $r_{l,\imath}(\pi)$ and $w$ with (1) $(r,\epsilon_l^{1-n}r_{l,\imath}(\chi))$ totally odd polarized; (2) for $v\nmid l$, $\imath\mathrm{WD}(r\vert_{G_{F_v}})^{F\text{-ss}}\cong\mathrm{rec}(\pi_v\otimes\lvert\det\rvert_v^{(1-n)/2})$, pure of weight $w$; (3) de Rham, $\mathrm{HT}_\tau=\{a_{\imath\tau,1}+n-1,\dots,a_{\imath\tau,n}\}$, $\mathrm{HT}_{\tau\circ c}=w-\mathrm{HT}_\tau$; (4) if $v\mid l$ and $\pi_v$ has an Iwahori-fixed vector, the isomorphism of (2) holds at $v$, $r$ is semistable at $v$, crystalline if $\pi_v$ is unramified. Definitions read in §1–2.1: polarized pair ($\chi_v(-1)$ independent of $v$, $\pi^c\cong\pi^\vee\otimes(\chi\circ\mathbf N_{F/F^+}\circ\det)$, and for imaginary $F$ also $\chi_v(-1)=(-1)^n$); regular algebraic ($\pi_\infty$ has the infinitesimal character of an irreducible algebraic representation of $\mathrm{Res}_{F/\mathbb Q}\mathrm{GL}_n$); $r_{l,\imath}(\chi)$ for algebraic $\chi$ is the unique continuous character with $\imath\circ r_{l,\imath}(\chi)\vert_{W_{K_v}}\circ\mathrm{Art}_{K_v}=\chi_v$ for $v\nmid l$; $\mathrm{Art}_K$ sends uniformizers to geometric Frobenius; rec is Harris–Taylor's; $\mathrm{HT}_\tau(\epsilon_l)=\{-1\}$.

**Deduction (field by field).** Take $r:=r_{l,\imath}(\pi)$, $wt:=w$, $\mathrm{HT}$ as in (3).
1. Hypotheses. `PolarizedPair` gives BLGGT's polarization by Row0b D3(a) (a nondegenerate invariant pairing identifies $\pi^c$ with $\pi^\vee\otimes(\chi\circ N\circ\det)$). `IsPolarized` gives $\pi\circ\theta\cong\pi\otimes(\chi\circ N)^{-1}$; with Gelfand–Kazhdan ($\pi\circ{}^tg^{-1}\cong\pi^\vee$, S1 input) this is the same isomorphism. The sign is exactly BLGGT's imaginary-case condition. Regular algebraic: GC-1.2/GC-1.4 (Row0b).
2. `cont`, `ss`: preamble of Thm 2.1.1.
3. `pol`. `IsConjDual c r ν` (`TrivialOnInertiaOfUnr.lean:15`) says $r(cgc^{-1})=\nu(g)\,P\,{}^tr(g)^{-1}P^{-1}$, i.e. $r^c\cong r^\vee\otimes\nu$; part (1) gives this with $\nu=\epsilon_l^{1-n}r_{l,\imath}(\chi)$ (a polarization in BLGGT's sense is a perfect pairing $\langle r(g)x,r^c(g)y\rangle=\nu(g)\langle x,y\rangle$, which gives the isomorphism). `cycBar` is $\epsilon_l$. The archive's $\mu$ with `IsLAdicOf art ι χ n μ` satisfies, for an idele $x$ supported at a single finite $v\nmid l$, $\mu(\mathrm{art}(x))=\iota^{-1}\chi_v(x_v)$, because `infPow` only sees archimedean components and `lPow` only components above $l$ (`ExistsUniqueHcharOfFiniteOrder.lean:57`). With `IsGlobalArtin` (geometric normalization, local components the local Artin maps; S5 input `GlobalArtinReciprocity`), $\mu$ satisfies BLGGT's characterization of $r_{l,\imath}(\chi)$, so $\mu=r_{l,\imath}(\chi)$ by the uniqueness BLGGT state. BLGGT's "totally odd" is not required by the archive.
4. `away`, `above.iwahori` for $\mathrm{rc}=\mathrm{rec}$: parts (2), (4). `wdOf` and `wdAt` are Frobenius-semisimplified (Row0b §3, GC-1.11). For a general `IsRec` rc see §12 (S3-U).
5. `pure`. TY purity of weight $w$ for a WD representation means: Frobenius eigenvalues on the weight-graded pieces have absolute value $q^{(w+i)/2}$ for geometric Frobenius and $N^i$ identifies weights $w+i$ and $w-i$. The archive's `Tempered` (`MonodromyZeroOfWeilDeligneRepClassIff.lean:325`, `IsPurePair`) asks, for $\varphi$ of degree $1$ (arithmetic Frobenius), that $\rho(\varphi)$ have eigenvalues of absolute value $q^{i/2}$ and $N^i$ map the $q^{-i/2}$ part bijectively onto the $q^{i/2}$ part. Twisting by $\lvert\mathrm{Art}^{-1}\rvert^{w/2}$ multiplies $\rho(\varphi)$ by $q^{w/2}$ (since $\mathrm{ord}\,a(\varphi)=-1$), which carries TY's weight-$w$ condition (geometric Frobenius $q^{(w+i)/2}$, arithmetic $q^{-(w+i)/2}$) to the archive's weight-$0$ condition. So (2) gives `pure`. (TY 2007 §1 was read through a page fetch in Row0b, not opened here; the definition used is the one Caraiani 2012 quotes in the proof of Corollary 5.9.)
6. `weights`, `weights_conj`: part (3) with GC-1.4, GC-1.5.
7. `above.deRham`, `jumps`, `crys`, semistability: parts (3), (4) with GC-1.10 (definitions of the archive's crystalline, semistable, de Rham and HT jumps; p-adic Hodge content owned by S4).

**Quantifier remark.** `away` and `above.iwahori` quantify over every map rc with `IsRec`. On the human route only Harris–Taylor's rec is used (Row0b §5.4). The statement for rc = rec is what is verified here. The passage to every `IsRec` map is obligation S3-U (§12), which is not closed.

**Status: VERIFIED_DERIVED** for both declarations, for rc = rec, with cross-family inputs Gelfand–Kazhdan (S1, `IsPolarized` form only), Flath (S1), global Artin reciprocity (S5). Manuscript: none.

## 5. Class-A statements under GC-1.3: `CaraianiLocalGlobalDual` (6) and `CaraianiLocalGlobal` (4)

**Required (Lean, `CaraianiLocalGlobalDual.lean:16`, `CaraianiLocalGlobal.lean:15`).** $E$ CM, $a\ge2$, $\pi$ cuspidal, cohomological, with $\pi^\vee\cong\pi\circ c$ (Dual: a nondegenerate pairing between $\pi$ and $\pi\circ$`conjOp`; non-Dual: `IsCsd`). There is a continuous semisimple $R$ with (i) for every finite $w\nmid l$, every `IsRec` rc and $\sigma\cong\pi_w$: $\iota\mathrm{WD}(R\vert_{G_w})^{F\text{-ss}}\cong\mathrm{rc}(\sigma\otimes\lvert\det\rvert^{(1-a)/2})$; (ii) for every $w\mid l$: $R\vert_{G_w}$ potentially semistable and $\mathrm{wdAt}(R\vert_{G_w})=\mathrm{rc}(\sigma\otimes\lvert\det\rvert^{(1-a)/2})$ for every `IsRec` rc.

**Sources.** [Car12] Theorem 1.1 ($p\ne l$) and [Car14] Theorem 1.1 ($l=p$): for $n\ge2$, $L$ CM, $\Pi^\vee\simeq\Pi\circ c$, $\Pi$ cohomological, $\mathrm{WD}(R_l(\Pi)\vert_{\mathrm{Gal}(\bar L_y/L_y)})^{F\text{-ss}}\simeq\iota_l^{-1}\mathcal L_{n,L_y}(\Pi_y)$, geometric normalization ("as in [Sh3]"). [LGC2] §1 states, for $r_{l,\imath}(\Pi)$ in BLGGT's normalization, "if $v\nmid l$, then the main result of [Car10] states that $\imath\mathrm{WD}(r_{l,\imath}(\Pi)\vert_{G_{F_v}})^{F\text{-ss}}\cong\mathrm{rec}(\Pi_v\otimes\lvert\det\rvert^{(1-m)/2})$", and Theorem A gives equality up to semisimplification at $v\mid l$ in BLGGT's normalization. [Car14] §1: by [Car12] Thm 1.2, $\Pi_y$ is tempered, so its rec is pure (TY Lemma 1.4.3); by TY Lemma 1.4(4) a semisimple Weil representation has at most one pure monodromy; the paper proves that $W=\mathrm{WD}(R_l(\Pi)\vert)^{F\text{-ss}}$ is pure.

**Deduction.**
1. Polarize: put $\chi=1$ if $a$ is even and $\chi=\delta_{E/E^+}$ if $a$ is odd. Then $(\pi,\chi)$ is a polarized pair in BLGGT's sense (since $\delta\circ\mathbf N$ is trivial, $\pi^c\cong\pi^\vee\otimes(\chi\circ\mathbf N\circ\det)$; and $\chi_v(-1)=(-1)^a$, using $\delta_v(-1)=-1$ at real places). Cohomological implies regular algebraic by Wigner's lemma (S1 input, BorelWallach group). For the non-Dual form, `IsCsd` gives $\pi^\vee\cong\pi\circ c$ through Gelfand–Kazhdan (S1).
2. Take $R:=r_{l,\imath}(\pi)$ of [BLGGT] Thm 2.1.1. Clause (i) for rc = rec is [BLGGT] 2.1.1(2), equivalently [Car12] Thm 1.1 as restated in [LGC2] §1 in this normalization.
3. Clause (ii) for rc = rec. [LGC2] Theorem A gives $\imath\mathrm{WD}(R\vert_{G_w})^{ss}\cong\mathrm{rec}(\pi_w\otimes\lvert\det\rvert^{(1-a)/2})^{ss}$. $R$ and Caraiani's $R_l(\pi)$ are semisimple and their Frobenius characteristic polynomials at unramified places are fixed expressions in the Satake parameters; by Chebotarev and Brauer–Nesbitt, $R_l(\pi)$ is $R$ or $R^\vee$ up to a power of $\epsilon_l$. Purity is preserved by duals and Tate twists, so [Car14]'s purity of $\mathrm{WD}(R_l(\pi)\vert)^{F\text{-ss}}$ gives purity of $\mathrm{WD}(R\vert)^{F\text{-ss}}$. $\mathrm{rec}(\pi_w\otimes\lvert\det\rvert^{(1-a)/2})$ is pure because $\pi_w$ is tempered ([Car12] Thm 1.2, with TY Lemma 1.4.3 as quoted in [Car12] Cor. 5.9). Two pure Frobenius-semisimple WD representations with the same semisimplification are isomorphic (TY Lemma 1.4(4), as quoted in [Car14] §1). Hence equality.
4. Potential semistability at $w\mid l$: de Rham by [BLGGT] 2.1.1(3), then Berger 2002 Thm 0.7. **This is S4's mandatory recheck.** If S4 does not verify Berger, clause (ii)'s pst part falls back to unresolved.

**Hypotheses check.** $a\ge2$ matches Caraiani's $n\ge2$ (BLGGT itself needs no bound). TY 2007 Lemmas 1.4(4) and 1.4.3 are used in the form quoted by Caraiani, not opened here.

**Status: VERIFIED_DERIVED** for rc = rec, conditional on S4's Berger result for the pst part of (ii), and on S1's Gelfand–Kazhdan for the non-Dual form. The every-`IsRec` generality is S3-U (§12). Manuscript: none.

## 6. Class-A statements under GC-1.2: `ClozelCohomological` (20) and `V.ClozelCohC` (5)

**Required.** $E$ totally complex, $a\ge1$, $\pi$ cuspidal regular algebraic (`infChar` nodup in $\tfrac{a-1}{2}+\mathbb Z$) $\Rightarrow$ $\pi$ cohomological (for some $\Xi$); `ClozelCohC`: for $\Xi$ with $\mathrm{infChar}(\pi,\tau)=-\mathrm{infChar}(\Xi,\tau)$, $H^*(\mathfrak g,K;\pi\otimes\Xi)\ne0$.

**Source.** Clozel 1990, Lemme 3.14. **Not opened** (Ann Arbor proceedings, Academic Press; no open copy found). [Clo91] p. 109 cites "[11, lemme 3.14]" and adds in a footnote that in [11] the complex case was left to the reader; [Clo91] then proves it in its own setting (a regular algebraic $\theta$-stable representation, (3.8)–(3.14), via Vogan–Zuckerman). [Clo91] covers only the self-dual case it treats, so it does not supply the general statement.

**Status: SOURCE_NOT_LOCATED** (primary identified, not accessible; the published primary leaves the complex case to the reader, so a specialist should cite Clozel 1990 Lemme 3.14 together with Clozel 1991 §3, or Vogan–Zuckerman 1984 Thm 5.5 and 6.16 with Enright's classification). Manuscript: theorem statement needs an exact citation.

## 7. Class-A statements under GC-1.9

### 7.1 `SquareIntegrableSegment` (10) and `EssSquareIntegrableSegments` (8)

**Required.** $k$ a nonarchimedean local field of characteristic $0$. (a) If $\delta$ is irreducible, unitarizable, with matrix coefficients square-integrable modulo the center, then $\delta\cong Q(\Delta)$ for a segment $\Delta$ (`IsLSeg`: the cosocle of $\rho\times\nu\rho\times\cdots\times\nu^{\ell-1}\rho$). (b) For irreducible $\delta$ of $\mathrm{GL}_n$, $n\ge1$: some twist $\delta\otimes(\chi\circ\det)$ has square-integrable coefficients iff $\delta\cong Q(\Delta)$.

**Source.** [Ze80] §9.1: $\langle\Delta\rangle^t$ is "the unique irreducible quotient of $\rho\times\nu\rho\times\cdots\times\rho'$". §9.3, Theorem (I. N. Bernstein): "Call the representation $\pi$ quasi-square-integrable if its matrix coefficients become square-integrable modulo the centre $Z_n$ of $G_n$ after multiplying by a suitable character of $G_n$. THEOREM (I. N. Bernstein). The representation $\omega\in\mathrm{Irr}\,G_n$ is quasi-square-integrable iff it is isomorphic to $\langle\Delta\rangle^t$ for some segment $\Delta$." Zelevinsky proves the "if" direction from Casselman's criterion and states that the converse is Bernstein's with proof omitted.

**Comparison.** `IsLSeg Δ` is Zelevinsky's $\langle\Delta\rangle^t$ (same induced representation, normalized induction `parInd`, same order of factors; cosocle = unique irreducible quotient). "Multiplying coefficients by a character of $G_n$" is twisting by $\chi\circ\det$. `IsSqIntCoeff` (`CoeffLp 2`) and `IsSquareIntegrable` (unitarizable with $L^2$ coefficients mod center) are both quasi-square-integrable in Zelevinsky's sense. So (b) is the theorem verbatim and (a) is its "only if" half.

**Status: VERIFIED_DERIVED** (definitional translation only). Note for the reconciliation agent: the converse direction is published in [Ze80] as Bernstein's theorem with proof omitted; it is the standard citation and is the published statement. Manuscript: cite Zelevinsky 1980 Thm 9.3 (Bernstein).

### 7.2 `LocalLanglandsExists` (13)

**Required (Lean, `LocalLanglandsExists.lean`; `Langlands.lean:17-56`).** At every finite place there is rc with `IsRecLit`: a local Artin map with `IsLocalArtin`, an ε-family with `IsDeligneEps`, and the laws `bij`, `dim`, `one`, `eps` (for cuspidal $\pi$ of $\mathrm{GL}_{m+1}$ and every irreducible $\tau$ of $\mathrm{GL}_m$, `HasPairEps ψ π τ (ε(rc π ⊗ rc τ))`), `cusp` (cuspidal iff irreducible), `langlands` (segment formula), `twist`, `central`, `dual`.

**Sources and deductions.** Take rc = Harris–Taylor's rec.
- `one`, `central`, `langlands`, `cusp` ($\Rightarrow$): GC-1.9 (a)–(d), Row0b. `cusp` ($\Leftarrow$): Harris–Taylor Cor. 12.18 (bijection of cuspidals onto irreducibles, Row0b) together with the segment formula (an $x$ with a segment of length $\ge2$ has $N\ne0$; an $x$ with two or more segments has reducible rec).
- `bij`: [He02] §2.9: "la bijection π induit des bijections $\pi_n:\mathcal G(n)\to\mathcal A(n)$"; rec $=\pi_n^{-1}$.
- `dual`: [He02] Théorème 1.3 ($\pi^0_n(\sigma^\vee)=\pi^0_n(\sigma)^\vee$ on irreducibles) and §2.7–2.9 (extended to all of $\mathcal G(n)$: "$\pi_2(\sigma^\vee)=\pi_2(\sigma)^\vee$", $J^\vee\cong J(\pi_r^\vee,\dots,\pi_1^\vee)$).
- `twist`: Scholze 2013 Thm 1.2(d) "compatible with twists" (opened in Row0b) on supercuspidals; extended by the segment formula, since $Q(\Delta)\otimes\chi\cong Q(\Delta\otimes\chi)$ and Langlands quotients commute with twisting.
- `eps`: [He02] Théorème 1.3: $\varepsilon(s,\pi^0_n(\sigma)\times\pi^0_{n'}(\sigma'),\psi)=\varepsilon(s,\sigma\otimes\sigma',\psi)$, and Théorème 1.5(iii) for all $\sigma\in\mathcal G(n)$, $\sigma'\in\mathcal G(n')$, with ε of the right side "le facteur local défini par Langlands et Deligne". The archive's `HasPairEps ψ π τ e` (`HasExponentZeroIff.lean:100`) is the JPSS functional equation (2.3.3) of [He93] at $s=\tfrac12$ (no $\lvert\det\rvert^{s-1/2}$ factor), with $\omega_\tau(-1)^m$ as in [He93] (2.3.3); for cuspidal $\pi$ the L-factors are $1$ ([He93] p. 347, citing JPSS 8.1), so $e=\varepsilon(\tfrac12,\pi\times\tau,\psi)$.
- The ε-family: `IsDeligneEps` asks additivity, Tate's value on characters (`IsTateEps`, a Gauss-sum formula $q^{-a/2}\sum_{r\in R}\chi(r)^{-1}\psi(r)$), and inductivity in degree $0$. The Langlands–Deligne local constants at $s=\tfrac12$ have these properties (Deligne 1973, Thm 4.1).

**What is missing.** (1) Existence of the Langlands–Deligne constants and their three properties: Deligne 1973 / Tate 1979 **not opened**. (2) That `IsTateEps`'s Gauss sum is exactly Tate's $\varepsilon(\tfrac12,\chi,\psi)$ with the $\psi$-self-dual measure: checked here for unramified $\chi$ only (both equal $1$ when $\psi$ has conductor $\mathcal O$), not in general.

**Status: SOURCE_NOT_LOCATED** for the ε normalization (items (1), (2)); every other law is derived above from opened sources. Manuscript: none on the human route (the human route uses rec directly).

## 8. GC-1.9W (new): scope of `LocalLanglandsGL` (168 route consumers)

`Published_Reconciliation.tsv` classes `LocalLanglandsGL` as **V** (target of verified row GC-1.9). GC-1.9's verified content is (a) characters, (b) determinant, (c) segment formula, (d) cuspidal implies irreducible. The bound declaration (`LocalLanglandsGL.lean:96`) asserts much more: **existence and uniqueness** (`∃!`) of rc with `IsRec`, where `Laws` has 15 clauses, plus `FieldCompatible` for any two `IsRec` maps.

This is a widening that the reconciliation pass did not split. Clause-by-clause:

| clause | status after this pass | basis |
|---|---|---|
| `one`, `central`, `langlands`, `cusp`⇒ | verified (GC-1.9) | Row0b |
| `bij`, `dim`, `dual`, `twist`, `cusp`⇐ | derived (§7.2) | [He02] §1.3, §2.7–2.9; Scholze 2013 |
| `eps` | open: Deligne constants and `IsTateEps` normalization (§7.2) | |
| `det` | derived: $\chi\circ\det_t$ is $Q(\Delta)$ for $\Delta=[\nu^{-(t-1)/2}\chi,\dots,\nu^{(t-1)/2}\chi]$ ([Ze80] 3.2 for the one-dimensional $\langle\Delta\rangle$, dual form via 9.1), then the segment formula | |
| `prod` | open: needs that an irreducible $\sigma\times\tau$ has multisegment the sum of the multisegments, i.e. `LanglandsMultisegments` (§9.3, open) | |
| `supp` | derived from `langlands` and the support of $Q(\Delta)$ | [Ze80] 9.1 |
| `sph`, `sat` | open: Satake / Borel–Casselman (S1's Borel1976 group) plus the segment formula | |
| `depth` | derived: [ABPS] Thm 2.9 ($d(\pi)=d(\mathrm{rec}\,\pi)$ for all irreducible $\pi$) with the vertex argument of §9.5 | |
| `∃!` (uniqueness) | open: S3-U (§12) | |
| `FieldCompatible` | open: follows from uniqueness by transport of structure | |

**Proposed:** split the ledger row. GC-1.9 keeps VERIFIED_DERIVED for (a)–(d). New row GC-1.9W for the rest, **status SOURCE_NOT_LOCATED** (blocked by §7.2 ε normalization, §9.3 Langlands classification, S1 Satake, and S3-U). Route impact: 168 route consumers bind the whole declaration; which clauses they use was not traced in this pass (Lean dependency tracing at clause level is needed). Manuscript: none, if the human route uses only (a)–(d) and `depth`; otherwise statement correction.

## 9. PCVB-E-14: Zelevinsky classification, segments, depth zero, local Langlands

Ledger row PCVB-E-14 is a bundle. It is split into the statements below; the parent row's status is the worst of its children.

### 9.1 `SegmentRepresentation` (22)

**Required.** $\sigma$ cuspidal of $\mathrm{GL}_d$, $l\ge1$. $\sigma\times\sigma\nu\times\cdots\times\sigma\nu^{l-1}$ (normalized `parInd`, blocks in order) has a unique irreducible subrepresentation $S$, and the normalized Jacquet module `jac` (`jacU` twisted by $\delta^{-1/2}$) of $S$ is $\sigma\otimes\sigma\nu\otimes\cdots\otimes\sigma\nu^{l-1}$.

**Source.** [Ze80] §3.1: "$r_{P,(n)}(\langle\Delta\rangle)=\rho\otimes\nu\rho\otimes\cdots\otimes\rho'$ and $\langle\Delta\rangle$ may be defined by this property. Another way to define $\langle\Delta\rangle$ is to say that $\langle\Delta\rangle$ is the unique irreducible submodule of $\rho\times\nu\rho\times\cdots\times\rho'$." $r$ is the normalized Jacquet functor of [BZ77].

**Status: VERIFIED_DERIVED** (normalizations matched: archive `jac` and `parInd` are normalized). Manuscript: cite Zelevinsky 1980 §3.1.

### 9.2 `ZelevinskyPolynomialRing` (111) and `GrothendieckRingPolynomial` (1)

**Required.** There is $Z$ with `IsSegmentClass` (for each segment, $Z\Delta$ is the unique irreducible class embedding into $\rho\times\cdots\times\rho'$, equivalently with Jacquet module $\rho\otimes\cdots\otimes\rho'$) and an additive isomorphism $\Psi$ from the Grothendieck group of finite-length smooth representations of all $\mathrm{GL}_n$ onto $\mathbb Z[X_\Delta]$, sending the unit to $1$, products to products, $Z\Delta$ to $X_\Delta$. `GrothendieckRingPolynomial`: the same for any $Z$ with `IsSegmentClass`.

**Source.** [Ze80] Theorem 1.9 ($\mathcal R$ commutative); §3.1 (defining properties of $\langle\Delta\rangle$); Corollary 7.5: "The ring $\mathcal R$ is a polynomial ring in indeterminates $\langle\Delta\rangle$ over $\mathbb Z$", proved from the unitriangularity of Theorem 7.1.

**Deduction.** `IsSegmentClass` pins $Z\Delta=\langle\Delta\rangle$ by §3.1 (both characterizations are Zelevinsky's). The archive's `GrothGL` is the free abelian group on irreducible classes, i.e. Zelevinsky's $\mathcal R$ as an additive group, with multiplication induced by $\times$ (`prod₂`, normalized induction). Cor. 7.5 then gives $\Psi$. Uniqueness of $Z$ gives the second statement from the first.

**Status: VERIFIED_DERIVED** for both. Finite length of products is used implicitly; it is in `BernsteinZelevinskyFiniteness` (S1).

### 9.3 `LanglandsExhaustionGL` (32), `StandardCosocleGL` (53), `LanglandsMultisegments` (31)

**Required.** (a) Every irreducible $x$ is `IsL 𝔪` for some multisegment: $x$ is the cosocle of $Q(\Delta_1)\times\cdots\times Q(\Delta_h)$ for an ordering with no $\Delta_i$ preceding $\Delta_j$ ($i\lt j$). (b) For every multisegment in such an order the product has an irreducible cosocle. (c) The multisegment of $x$ is unique; and if $x_0=L(\mathfrak m)$, $x_1=L(\mathfrak n)$, $y=L(\mathfrak m+\mathfrak n)$ then $y$ is a subquotient of $x_0\times x_1$.

**What was found.** [Ze80] proves the "Zelevinsky" form (Theorem 6.1: unique irreducible *submodule* of $\langle\Delta_1\rangle\times\cdots\times\langle\Delta_r\rangle$, uniqueness and exhaustion) and the generic case for $\langle\Delta\rangle^t$ (Theorem 9.7), but not the Langlands-quotient form for products of $\langle\Delta\rangle^t$. [He02] §2.8 states the Langlands-quotient form (essentially square-integrables $\pi_i=\nu^{\alpha(\pi_i)}\pi_i^u$ with $\alpha$ decreasing; unique irreducible quotient $J$, independent of the admissible order; bijection $\mathbb N[\mathcal A_2]-\{0\}\to\mathcal A$), citing Casselman's *GL_n* (1977) and the introduction of JPSS 1983, without proof. [He02] is therefore a locating source only.

Order check (written here): if $\Delta_i$ precedes $\Delta_j$, write $\Delta_i=[\rho,\nu^{\ell_i-1}\rho]$, $\Delta_j=[\nu^a\rho,\nu^{a+\ell_j-1}\rho]$ with $1\le a\le\ell_i$ and $a+\ell_j-1\gt\ell_i-1$. The central exponents satisfy $c_j-c_i=a+\tfrac{\ell_j-\ell_i}{2}\gt\tfrac a2\gt0$. So an order with $\alpha$ decreasing has no $\Delta_i$ preceding $\Delta_j$ for $i\lt j$. Any two orders without precedence differ by swaps of adjacent unlinked segments (linked segments always have one preceding the other), and an unlinked pair gives an irreducible product ([Ze80] 9.7(a)), hence isomorphic in either order ([Ze80] 1.9). So the archive's `IsL` agrees with Langlands' quotient once the Langlands-quotient theorem is cited.

**Status: SOURCE_NOT_LOCATED** for all three. Primary sources to open: Silberger, Math. Ann. 236 (1978) (Langlands quotient theorem for $p$-adic groups) with Zelevinsky 9.3 and the tempered classification; or Harris–Taylor 2001 §I.3 (pp. 192–197 of the 1999 preprint that Jimmie supplied to the Row0b pass), which restates the classification in exactly the archive's ordering. For (c)'s second clause (subquotient of $L(\mathfrak m)\times L(\mathfrak n)$) a separate source is needed: the analogue of [Ze80] Prop. 8.4 for Langlands quotients, e.g. through the Zelevinsky involution (Moeglin–Waldspurger 1986, Aubert 1995). Manuscript: theorem statement needs an exact citation.

### 9.4 `GenericUnlinkedGL` (11), `UnlinkedProductIrreducible` (22), `TotallyDisjointProductIrreducible` (10)

**Sources.** [Ze80] 9.7: "(a) For each $a=\{\Delta_1,\dots,\Delta_r\}$ the representation $\langle\Delta_1\rangle^t\times\cdots\times\langle\Delta_r\rangle^t$ is non-degenerate. It is irreducible if and only if no two of segments $\Delta_1,\dots,\Delta_r$ are linked. (b) Any non-degenerate $\omega\in\mathrm{Irr}\,G_n$ decomposes as the product $\omega=\langle\Delta_1\rangle^t\times\cdots\times\langle\Delta_r\rangle^t$, where $\Delta_1,\dots,\Delta_r$ are segments no two of which are linked. Moreover the multiset $a$ is uniquely determined by $\omega$." [Ze80] 6.1(c): every irreducible is $\langle\Delta_1,\dots,\Delta_r\rangle$. [Ze80] 8.5: if no segment of $a_i$ is linked with a segment of $a_j$ ($i\ne j$), then $\langle a_1\rangle\times\cdots\times\langle a_p\rangle=\langle a_1+\cdots+a_p\rangle$, irreducible.

**Deductions.**
- `GenericUnlinkedGL`: 9.7(b) with `IsLSeg` $=\langle\Delta\rangle^t$ (§7.1) and pairwise unlinked. "Non-degenerate" in Zelevinsky means the highest derivative is the $n$-th one, which is the existence of a Whittaker functional (Gelfand–Kazhdan, Bernstein–Zelevinsky 1976 §5.15–5.16; Zelevinsky cites them in 8.3). That equivalence is not re-opened here.
- `UnlinkedProductIrreducible`: $\pi_1=\langle a\rangle$, $\pi_2=\langle b\rangle$ by 6.1(c), with supports the given cuspidal supports. If no cuspidal of $\pi_1$ is an unramified twist of one of $\pi_2$, the supports lie on different lines $\{\nu^k\rho\}$, so no segment of $a$ is linked with one of $b$ (linked segments lie on one line), and 8.5 gives irreducibility.
- `TotallyDisjointProductIrreducible`: the hypothesis excludes $\sigma_a\cong\nu^j\sigma'_b$ for $\lvert j\rvert\le1$. Two segments are linked only if their union is a segment, which needs an element of one equal to an element of the other or adjacent to it ($\nu^{0}$ or $\nu^{\pm1}$). So no segment of $a$ is linked with one of $b$, and 8.5 applies.

**Status: VERIFIED_DERIVED** for all three (GenericUnlinkedGL with the noted definitional equivalence for "non-degenerate").

### 9.5 Depth zero: `MoyPrasadJacquetIso` (9), `DepthZeroJacquetInjective` (30), `DepthZeroSupport` (21), `DepthZeroInduction` (13)

**Required.** $K_1=1+\varpi M_n(\mathcal O)$ (`KOne`), $K=\mathrm{GL}_n(\mathcal O)$ (`KO`), $P=MN$ the upper block parabolic of a composition $(d_a)$. `MoyPrasadJacquetIso`: for admissible $V$, $v\mapsto\bar v$ is a bijection $V^{K_1(N\cap K)}\to V_N^{M\cap K_1(N\cap K)}$. `DepthZeroJacquetInjective`: its injectivity for irreducible $V$. `DepthZeroSupport`: if irreducible $\pi$ with cuspidal support $(\sigma_a)$ has $\pi^{K_1}\ne0$ then each $\sigma_a^{K_1}\ne0$. `DepthZeroInduction`: conversely.

**Sources.** [MP96] Proposition 6.7 (p. 116): "Let $(\pi,V_\pi)$ be an admissible representation of $\mathcal G$. Then $J_{\mathcal N}:V_\pi^{\mathcal G_x^+}\to J_{\mathcal N}(V_\pi)^{\mathcal M_x^+}$ is an isomorphism", for $\mathcal G_x$ a non-maximal parahoric, $M$ the Levi attached to it in §6.3 (centralizer of the maximal split torus of the centre of $\mathsf M_x$), and $\mathcal P=\mathcal{MN}$, $\mathcal P'=\mathcal{MN}'$ opposite parabolics with Levi $\mathcal M$. [MP96] Theorem 5.2 (p. 110): if $\sigma$ is admissible irreducible of $\mathcal M$ and $\pi$ an irreducible subquotient of $\mathrm{Ind}^{\mathcal G}_{\mathcal P}\sigma$, then $\rho(\pi)=\rho(\sigma)$. Depth $\rho$ is defined in the introduction (p. 98): the minimal $r$ with $V^{\mathcal G_{x,r^+}}\ne0$ for some $x$. The introduction (p. 98) says the extension to general reductive groups and positive characteristic is done in §3.

**Deductions.**
1. *Identification for* $\mathrm{GL}_n$. Let $y$ be a point of the facet whose parahoric $\mathcal G_y$ is the preimage of $P(\mathbb F_q)$ in $K$. Its pro-unipotent radical $\mathcal G_y^+$ is the preimage of $N(\mathbb F_q)$, which is $K_1\cdot(N\cap K)$. Its reductive quotient is $M(\mathbb F_q)$, whose centre's maximal split torus has centralizer $M$, so §6.3's Levi is $M$. Also $\mathcal M_y^+=M\cap\mathcal G_y^+=M\cap K_1$, which is the archive's `comap leviEmb`. $\mathcal G_y$ is non-maximal iff $P\ne G$; for $P=G$ the statement is the identity. (The lattice-chain description of parahorics of $\mathrm{GL}_n$ and their pro-unipotent radicals is standard Bruhat–Tits theory for $\mathrm{GL}_n$; not re-opened.)
2. `MoyPrasadJacquetIso`: Prop. 6.7 with $x=y$ (unnormalized Jacquet module in both; normalization does not affect fixed vectors).
3. `DepthZeroJacquetInjective`: injectivity in Prop. 6.7; an irreducible smooth representation is admissible (S1 input).
4. *Vertex lemma.* For $\mathrm{GL}_n$, depth $0$ iff $V^{K_1}\ne0$. Proof: $K_1=\mathcal G_{z,0+}$ for the standard vertex $z$, so $V^{K_1}\ne0$ gives depth $0$. Conversely let $V^{\mathcal G_{x,0+}}\ne0$ with $x$ in the facet of a lattice chain $L_0\supsetneq L_1\supsetneq\cdots\supsetneq L_r\supsetneq\varpi L_0$; then $\mathcal G_{x,0+}=\{g:(g-1)L_i\subseteq L_{i+1}\}$. If $(g-1)L_0\subseteq\varpi L_0$ then $(g-1)L_i\subseteq(g-1)L_0\subseteq\varpi L_0\subseteq L_{i+1}$, so $\mathcal G_{[L_0],0+}\subseteq\mathcal G_{x,0+}$ and $V^{\mathcal G_{[L_0],0+}}\ne0$. $\mathcal G_{[L_0],0+}=hK_1h^{-1}$ with $hL^{\mathrm{std}}=L_0$, so $V^{K_1}\ne0$.
5. `DepthZeroSupport` / `DepthZeroInduction`: the cuspidal support condition (`IsCuspSupport`) says $\pi$ is a subquotient of the normalized parabolic induction of $\sigma=\otimes\sigma_a$; Thm 5.2(1) gives $\rho(\pi)=\rho(\sigma)$; $\rho(\sigma)=0$ iff every $\rho(\sigma_a)=0$ (fixed vectors of a product group are the tensor product of fixed vectors); the normalizing twist is unramified, so it does not change depth; conclude by the vertex lemma on each side.

**Status: VERIFIED_DERIVED** for all four. Cross-family input: irreducible implies admissible (S1).

### 9.6 `DepthZeroCuspidalLL` (7)

**Required.** For rc with `IsRecLit` and cuspidal $x$: $x^{K_1}\ne0$ iff $\mathrm{rc}(x)$ is tame (`IsTameWD`: the Weil group's wild inertia acts trivially).

**Sources.** [ABPS] Theorem 2.9 (arXiv:1311.1606): "The local Langlands correspondence for representations of $\mathrm{GL}_m(D)$ preserves L-functions, ε-factors, γ-factors and depths", for every irreducible smooth $\pi$, $d(\pi)=d(\mathrm{rec}_{D,m}(\pi))$; for $D=F$ this is Harris–Taylor's rec. Depth of a parameter: the least $d$ with $\phi$ trivial on $\mathrm{Gal}^r$ for $r\gt d$ (introduction).

**Deduction.** For rc = rec: depth $0$ for the parameter is triviality on wild inertia ($\mathrm{Gal}^{0+}=P_F$); depth $0$ for $x$ is $x^{K_1}\ne0$ by the vertex lemma (§9.5 step 4).

**Status: VERIFIED_DERIVED** for rc = rec. The `IsRecLit` generality is S3-U (§12).

### 9.7 Transferred children

`BernsteinZelevinskyFiniteness` (201), `GenericityGL` (7), `TemperedProductOfSquareIntegrable` (8): transferred to S1, not audited.

## 10. PCVB-D-19: `ClozelPurity` (9), `RegularAlgebraicPurity` (11), `V.ClozelConjC` (5)

**Required.** `ClozelPurity`: $E$ totally complex, $\pi$ cuspidal with every `infChar` entry in $\mathbb Z+\tfrac{a-1}{2}$ (algebraic, regularity not assumed) $\Rightarrow$ there is $w_0$ with $\mathrm{infChar}(\bar\tau)=w_0-\mathrm{infChar}(\tau)$ for all $\tau$. `RegularAlgebraicPurity`: $E$ CM, regular algebraic $\Rightarrow$ the same purity and cohomological. `ClozelConjC`: for $\sigma\in\mathrm{Aut}(\mathbb C)$, the $\sigma$-conjugate of the finite part is the finite part of a cuspidal $\pi'$ with conjugated infinity type.

**Source.** Clozel 1990, Lemme 4.9 (purity), Lemme 3.14 (cohomological), Théorème 3.13 (rationality). **Not opened.** [Clo91] uses Lemme 4.9 in the form "le poids $p_i+q_i$ est indépendant de $i$ et de la place $w$" (p. 109), in the regular algebraic self-dual setting only. A later paper (arXiv:2011.08237, Prop. 6.2.3) cites Lemme 4.9 for algebraic (not necessarily regular) cuspidal representations of $\mathrm{GL}_n$ over $\mathbb Q$. Neither is the primary statement, and neither confirms the archive's hypothesis (algebraic without regularity, any totally complex field).

**Status: SOURCE_NOT_LOCATED** for all three. A specialist with library access must check the exact hypotheses of Clozel 1990 Lemme 4.9 (whether regularity is assumed; whether $F$ is arbitrary) and Théorème 3.13 (field hypothesis: the archive uses any totally complex field). Manuscript: theorem statement needs an exact citation; possibly an added regularity hypothesis.

## 11. Class-A statements under GC-1.12: `AlgebraicCharacterWD` (13), `HeckeLAdicParameterAboveAlt` (4)

**Required.** For an algebraic Hecke character $\chi$ of $E$ with $l$-adic character $\mu$ (`IsLAdicOf art ι χ n μ`, `IsGlobalArtin art`), $w\mid l$, $\xi=\chi_w$ (`IsComp χ w ξ`), $a$ with `IsLocalArtin`: $\mathrm{wdAt}(\mu\vert_{G_w})=\xi\circ a$. The Alt form: $\mathrm{wdAt}(\mu\vert_{G_w})=\mathrm{rc}(\xi)$ for every `IsRecT` rc.

**Deduction.** For $x\in E_w^\times$ viewed as an idele, `IsLAdicOf` gives $\mu(\mathrm{art}(x))=\iota^{-1}\xi(x)\cdot\mathrm{lPow}(\iota,n,x)$, with `lPow` a product of $\tau(x)^{\pm n_\tau}$ over embeddings $\tau$ of $E_w$ (`infPow` is trivial on such ideles). By `IsLocalArtin.glob`, $\mathrm{art}\circ\mathrm{localIdele}=\mathrm{Art}_{E_w}$, i.e. $a=\mathrm{Art}^{-1}$ on the abelianization. So $\mu\circ\mathrm{Art}_{E_w}=\iota^{-1}\xi\cdot\prod_\tau\tau^{\pm n_\tau}$ on all of $E_w^\times$, which is the hypothesis of (LDR) (GC-1.12, with $\chi_0=\iota^{-1}\xi$; (LDR) holds for any integers in the exponent, so the sign convention of `lPow` does not matter). (LDR) gives $\mathrm{WD}(\mu\vert_{G_w})=\iota^{-1}\xi\circ\mathrm{Art}^{-1}$, and `wdAt` extends by $\iota$. (LDR) needs $\mu\vert_{G_w}$ de Rham: `HeckeLAdicCharacterDeRham` (transferred to S4). For the Alt form, `LawsT.one` (`IsRecTOfIsRec.lean:58`) gives $\mathrm{rc}(\xi)=\xi\circ a$.

**Status: VERIFIED_DERIVED** for both, conditional on S4's `HeckeLAdicCharacterDeRham` and S5's global reciprocity (`IsGlobalArtin`). Manuscript: none.

## 12. S3-U (new): every `IsRec` / `IsRecLit` map is Harris–Taylor's rec

Several Published statements quantify over every map with `IsRec` or `IsRecLit` (§§4, 5, 9.6, 8). The literature speaks about rec. The bridge is a uniqueness lemma. Its proof is written here so that the remaining inputs are explicit.

**Lemma U.** Let rc satisfy `LawsLit` with an ε-family $\varepsilon_1$ satisfying `IsDeligneEps`. Then $\mathrm{rc}=\mathrm{rec}$.

*Proof.* Induction on $n$. For $n=1$, `one` and the uniqueness of `IsLocalArtin` maps (Row0b, `artEx.unique`). Suppose $\mathrm{rc}=\mathrm{rec}$ on $\mathrm{GL}_{n'}$, $n'\lt n$. By `langlands` and `LanglandsExhaustionGL` it suffices to treat cuspidal $\pi$ of $\mathrm{GL}_n$. By `cusp` (both maps send cuspidals bijectively to irreducibles) there is a cuspidal $\pi'$ with $\mathrm{rec}(\pi')=\mathrm{rc}(\pi)$. For cuspidal $\rho$ of degree $r\le n-1$ put $f(\rho)=\varepsilon(\tfrac12,\pi\times\rho,\psi)/\varepsilon(\tfrac12,\pi'\times\rho,\psi)$.
1. On Weil representations ($N=0$), $\varepsilon_1$ equals the Langlands–Deligne constant $\varepsilon_0$: both satisfy additivity, Tate on characters and inductivity in degree $0$, and these determine ε on Weil representations by Brauer induction (`BrauerDegreeZero`, SerreLinRep group, not S3) and the fact that an irreducible Weil representation is a finite-image representation twisted by an unramified character.
2. Let $\tau=\rho_1\times\cdots\times\rho_k$ be an irreducible product of pairwise unlinked cuspidals of total degree $n-1$. It is generic ([Ze80] 9.7) and $\mathrm{rc}(\tau)=\mathrm{rec}(\tau)$ has $N=0$. By `eps` for rc and for rec, with step 1, $\varepsilon(\tfrac12,\pi\times\tau)=\varepsilon(\tfrac12,\pi'\times\tau)$. By [He93] p. 347 (JPSS 9.4, 3.1, 8.2, 8.1: for supercuspidal $\pi$ of $\mathrm{GL}_n$ and generic $\tau$ of $\mathrm{GL}_{n-1}$, $\gamma$ and $\varepsilon$ are products over the cuspidal support and all L-factors are $1$), $\prod_if(\rho_i)=1$.
3. If $n-1\ge2$, comparing $\{\chi,\chi_2,\dots\}$ with $\{\chi',\chi_2,\dots\}$ for characters chosen unlinked shows $f$ is a constant $c$ on characters, with $c^{n-1}=1$. For $\rho$ of degree $r\ge2$, $f(\rho)c^{n-1-r}=1$. Then for every generic $\tau$ of $\mathrm{GL}_{n-1}$ with cuspidal support of degrees $r_1,\dots,r_k$ ($\sum r_i=n-1$): $\prod f=c^{-\sum(n-1-r_i)}=(c^{n-1})^{-(k-1)}=1$. (For $n=2$ the support is one character and step 2 already gives $f=1$.)
4. Twisting $\tau$ by $\lvert\det\rvert^t$ gives equality of $\varepsilon(s,\cdot)$ for all $s$; L-factors are $1$; so $\gamma(s,\pi\times\tau,\psi)=\gamma(s,\pi'\times\tau,\psi)$ for every generic $\tau$ of $\mathrm{GL}_{n-1}$. [He93] Théorème 1.1 gives $\pi\cong\pi'$, so $\mathrm{rc}(\pi)=\mathrm{rec}(\pi)$. $\square$

**Inputs.** Opened: [He93] Thm 1.1 and p. 347; [Ze80] 9.7. Cross-family: Brauer induction (`BrauerDegreeZero`). Open in S3: `LanglandsExhaustionGL` (§9.3); the existence and normalization of $\varepsilon_0$ (§7.2), which `eps` for rec needs.

**Status: SOURCE_NOT_LOCATED** (blocked by §9.3 and §7.2, not by a new source). Manuscript: none if the human route uses rec directly (Row0b's finding); otherwise a short proof insertion (Lemma U).

## 13. Henniart1993: `LocalConverseGL` (16)

**Required (Lean, `LocalConverseGL.lean:12`).** $k$ nonarchimedean of characteristic $0$, $\psi\ne1$ continuous, $m\ge1$. If $\pi_1,\pi_2$ are cuspidal irreducible of $\mathrm{GL}_{m+1}(k)$ and for every irreducible $\tau$ of $\mathrm{GL}_m(k)$ there is $e$ with `HasPairEps ψ π_1 τ e` and `HasPairEps ψ π_2 τ e`, then $\pi_1\cong\pi_2$.

**Source.** [He93] Théorème 1.1 (p. 340, page image): "Soit $n$ un entier $\ge2$, et soient $\pi$ et $\pi'$ deux représentations admissibles irréductibles de $\mathrm{GL}_n(F)$. Supposons-les génériques. Supposons en outre que pour toute représentation admissible irréductible générique $\tau$ de $\mathrm{GL}_{n-1}(F)$, on ait l'égalité $\gamma(\pi\times\tau,s,\psi)=\gamma(\pi'\times\tau,s,\psi)$. Alors $\pi$ et $\pi'$ sont équivalentes." $F$ is any nonarchimedean local field with finite residue field (§1.1). Definitions: (2.1.1) genericity; p. 342: "si $\tau$ est supercuspidale, elle est générique [GK, Theorem 6]"; (2.2.1) the integral $\Psi(s,W,W')=\int_{N_r\backslash G_r}W\begin{pmatrix}g&0\\0&1\end{pmatrix}W'(g)\lvert\det g\rvert^{s-1/2}dg$; (2.3.3) the functional equation $\Psi(1-s,\tilde W,\tilde W')/L(\pi^\vee\times\tau^\vee,1-s)=\omega_\tau(-1)^r\varepsilon(\pi\times\tau,s,\psi)\Psi(s,W,W')/L(\pi\times\tau,s)$; (2.3.4) $\gamma=\varepsilon\,L(\pi^\vee\times\tau^\vee,1-s)/L(\pi\times\tau,s)$; p. 347: for $\pi$ supercuspidal of $G_n$ and generic $\tau$ of $G_{n-1}$, $L(\pi\times\rho\lVert\rVert^{j-1},s)=L(\pi^\vee\times\rho^\vee\lVert\rVert^{1-j},s)=1$ [JPSS 4, Prop. 8.1] and the factors are products over the segments [JPSS 4, Prop. 9.4, Thm 3.1, 8.2].

**Deduction.**
1. Cuspidal irreducible smooth representations of $\mathrm{GL}_n(k)$ are admissible (S1 input) and supercuspidal, hence generic ([He93] p. 342, citing Gelfand–Kazhdan).
2. `HasPairEps ψ π τ e` (`HasExponentZeroIff.lean:100`) is (2.3.3) at $s=\tfrac12$ (no $\lvert\det\rvert$ factor), with $l$, $l'$ Whittaker functionals for $\psi$ and $\psi^{-1}$, `tilde` the map $g\mapsto w\,{}^tg^{-1}$ of (2.3.1)–(2.3.2), and the sign $\omega_\tau(-1)^m$. For $\pi$ supercuspidal the L-factors are $1$ (step 1, p. 347), so `HasPairEps ψ π τ e` holds iff $e=\varepsilon(\tfrac12,\pi\times\tau,\psi)$ whenever some $\Psi(\tfrac12,W,W')\ne0$, which holds for generic $\tau$ ([He93] Lemme 2.4.1, Bernstein–Zelevinsky). For non-generic $\tau$ the condition is vacuous (only $l'=0$).
3. So the hypothesis gives $\varepsilon(\tfrac12,\pi_1\times\tau,\psi)=\varepsilon(\tfrac12,\pi_2\times\tau,\psi)$ for every generic $\tau$ of $\mathrm{GL}_m$. Applying it to $\tau\otimes\lvert\det\rvert^{t}$ (still generic) gives equality of $\varepsilon(s,\cdot)$ for all $s$, and L-factors are $1$, so $\gamma(\pi_1\times\tau)=\gamma(\pi_2\times\tau)$. Théorème 1.1 with $n=m+1\ge2$ gives $\pi_1\cong\pi_2$.

**Status: VERIFIED_DERIVED.** The proposal "Henniart, Invent. Math. 113 (1993)" was correct; the theorem number is 1.1. The archive's form twists by $\mathrm{GL}_{n-1}$ only, which is exactly Henniart's Théorème 1.1 (not the Corollaire, which twists by all $r\le n-1$). Manuscript: cite Henniart 1993 Thm 1.1.

## 14. PCVB-D-6 / PCVB-V9 and `LocalArtinExists` (1)

`LocCFT` (`TaylorWilesObstructionBound.lean:115`) asks, at each place $v$ above $l$, a continuous surjection of $G_{L_v}$ onto $\mathbb Z_l^{d_v}\times\mathbb Z_l$ with inertia mapping onto $\mathbb Z_l^{d_v}\times0$ and universal properties, and $\sum_vd_v=[L:\mathbb Q]$. This is local class field theory plus the structure of $\mathcal O_{L_v}^\times$ ($d_v=[L_v:\mathbb Q_l]$), used for the Taylor–Wiles obstruction bound. It is not a Langlands normalization. **Transfer to S4 recommended** (ownership ambiguity recorded in `Blockers.md`).

`LocalArtinExists`: existence of $a:W\to K^\times$ with `IsLocalArtin` (surjective, continuous on inertia, $\mathrm{ord}\,a(\sigma)=-\deg\sigma$, smooth characters factor through $a$, compatible with every global Artin map). Source: local class field theory (Serre, *Corps locaux* XIII; Cassels–Fröhlich) with the local-global compatibility of norm residue symbols; Lubin–Tate 1965 (opened in Row0b) assumes the reciprocity law exists and identifies it on Lubin–Tate extensions. **Not opened** in this pass.

**Status:** `LocalArtinExists` **SOURCE_NOT_LOCATED** (access; route use 1). PCVB-D-6 / V9: transfer, no S3 status.

## 15. Row0b rows

GC-1.1 to GC-1.13 were cited, not reopened (instruction §11). Two observations for the reconciliation agent:
- GC-1.1's evidence improves: [BLGGT] Theorem 2.1.1 and §1–2.1 were read in full in this pass from the author's text (arXiv HTML), replacing the earlier page fetch.
- GC-1.7 relies on Berger 2002 for potential semistability. S4 owns the mandatory recheck. GC-1.7's dominance part ([LGC2] Theorem A) was re-read here and agrees with Row0b.
- GC-1.9 is verified only for (a)–(d); see GC-1.9W (§8).

## 16. Summary table

| obligation | route uses | status |
|---|---|---|
| GC-1.0 (citation) | row | MISMATCH_REPAIRABLE |
| CaraianiTempered | 4 | MISMATCH_REPAIRABLE |
| GaloisRepOfPolarizedCuspidal | 27 | VERIFIED_DERIVED |
| GaloisRepOfPolarizedPair | 11 | VERIFIED_DERIVED |
| ClozelCohomological | 20 | SOURCE_NOT_LOCATED |
| V.ClozelCohC | 5 | SOURCE_NOT_LOCATED |
| CaraianiLocalGlobalDual | 6 | VERIFIED_DERIVED |
| CaraianiLocalGlobal | 4 | VERIFIED_DERIVED |
| LocalLanglandsExists | 13 | SOURCE_NOT_LOCATED |
| SquareIntegrableSegment | 10 | VERIFIED_DERIVED |
| EssSquareIntegrableSegments | 8 | VERIFIED_DERIVED |
| GC-1.9W (LocalLanglandsGL beyond (a)–(d)) | 168 | SOURCE_NOT_LOCATED |
| S3-U (uniqueness of IsRec maps) | n/a | SOURCE_NOT_LOCATED |
| AlgebraicCharacterWD | 13 | VERIFIED_DERIVED |
| HeckeLAdicParameterAboveAlt | 4 | VERIFIED_DERIVED |
| PCVB-E-14 (parent) | row | SOURCE_NOT_LOCATED (worst child) |
| SegmentRepresentation | 22 | VERIFIED_DERIVED |
| ZelevinskyPolynomialRing | 111 | VERIFIED_DERIVED |
| GrothendieckRingPolynomial | 1 | VERIFIED_DERIVED |
| LanglandsExhaustionGL | 32 | SOURCE_NOT_LOCATED |
| StandardCosocleGL | 53 | SOURCE_NOT_LOCATED |
| LanglandsMultisegments | 31 | SOURCE_NOT_LOCATED |
| GenericUnlinkedGL | 11 | VERIFIED_DERIVED |
| UnlinkedProductIrreducible | 22 | VERIFIED_DERIVED |
| TotallyDisjointProductIrreducible | 10 | VERIFIED_DERIVED |
| MoyPrasadJacquetIso | 9 | VERIFIED_DERIVED |
| DepthZeroJacquetInjective | 30 | VERIFIED_DERIVED |
| DepthZeroSupport | 21 | VERIFIED_DERIVED |
| DepthZeroInduction | 13 | VERIFIED_DERIVED |
| DepthZeroCuspidalLL | 7 | VERIFIED_DERIVED |
| PCVB-D-19 (parent) | row | SOURCE_NOT_LOCATED |
| ClozelPurity | 9 | SOURCE_NOT_LOCATED |
| RegularAlgebraicPurity | 11 | SOURCE_NOT_LOCATED |
| V.ClozelConjC | 5 | SOURCE_NOT_LOCATED |
| LocalConverseGL (Henniart1993) | 16 | VERIFIED_DERIVED |
| LocalArtinExists | 1 | SOURCE_NOT_LOCATED |

Rows transferred out (not counted): FlathFactorisation, HeckeLAdicCharacterAbove, HeckeLAdicCharacterDeRham, DeRhamPotSemistable, BernsteinZelevinskyFiniteness, GenericityGL, TemperedProductOfSquareIntegrable, V.NewformRep, SemistableReductionSt, PCVB-D-6/V9 (LocCFT part), PCVB-D-18, PCVB-G-1, PCVB-E-12, PCVB-D-7, PCVB-D-9/10/11/12/13, V4, V15. Row0b rows GC-1.1 to GC-1.13 cited, status unchanged (not counted).

## 17. Self-audit

1. Every assigned obligation appears in `Proposed_Ledger_Updates.tsv` (36 audited obligations plus 13 Row0b rows listed as unchanged). Checked.
2. Every VERIFIED row names a theorem location in a primary source opened in this pass (or in Row0b with the Row0b package cited). Checked.
3. Every VERIFIED_DERIVED row has its deduction written in §§4–13. Checked.
4. Every convention-sensitive row has an explicit normalization check: Art (geometric), rec (Harris–Taylor), $\lvert\det\rvert^{(1-n)/2}$ twist, HT sign, normalized versus unnormalized Jacquet functor and induction, ε at $s=\tfrac12$ and the sign $\omega_\tau(-1)^m$, purity weight shift. Checked.
5. No proposed status rests on an abstract or secondary citation. [He02] and [Clo91] were used to locate only, and the rows that would have rested on them are SOURCE_NOT_LOCATED. Checked.
6. Every blocker is in `Blockers.md`. Checked.
7. The global ledger was not edited. Checked.
8. Transferred rows are identified in `Assigned_Rows.tsv` and §1. Checked.

## Totals

- total assigned obligations: **36** (Row0b rows cited and transfers not counted)
- VERIFIED_EXACT: **0**
- VERIFIED_DERIVED: **20**
- MISMATCH_REPAIRABLE: **2**
- MISMATCH_SERIOUS: **0**
- SOURCE_NOT_LOCATED: **14** (two of them are the parent bundle rows PCVB-E-14 and PCVB-D-19, whose status is that of their worst child)
- NOT_EXTERNAL_OBLIGATION: **0**
- unresolved blockers: **18** (14 SOURCE_NOT_LOCATED rows, 2 MISMATCH_REPAIRABLE rows awaiting their repair, 1 ownership ambiguity, 1 cross-family dependency watch-list; see `Blockers.md`)
