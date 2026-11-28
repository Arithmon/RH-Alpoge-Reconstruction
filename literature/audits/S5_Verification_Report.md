# Source Audit S5: CM, periods, Chowla-Selberg, arithmetic geometry, slopes

Agent S5, 23 November 2026. Assignment base: `Final_External_Source_Fidelity/External_Theorem_Ledger.tsv` (180 rows) and `Final_External_Source_Fidelity/Published_Reconciliation.tsv` (311 declarations). The global ledger was not edited. Lean statements were read from `src/lean/src` on the device copy; the extracted text of every S5 `Published` statement is in `_work_published_statements.txt` in this folder, and the raw reading notes are in `_work_notes.md`.

## 0. Access conditions and how statuses were assigned

Primary sources were read in three ways, and each entry says which.

1. Page images. Numdam (EGA, Bull. SMF), GDZ Göttingen (Crelle 83 and 227, through the IIIF image server) and an author-hosted scan of the published J. AMS paper of Zhang were opened in a browser and read on screen.
2. Text extraction of a LaTeX-produced preprint (Moriwaki, arXiv math/0612269v2). This is an official preprint of the published paper; the published pagination was not compared.
3. OCR text of numdam PDFs, used only to complement a page image that was read.

There was no institutional access. Springer (GTM, LNM, SGA 7), JSTOR (Annals), de Gruyter and the publisher sites of Inventiones were closed. Every row whose candidate source sits behind those walls is marked `SOURCE_NOT_LOCATED`, with the candidate theorem named and the reason written as "candidate identified, text not opened". No status in this report rests on memory of a book, an abstract, a citing paper or a search snippet.

`NOT_EXTERNAL_OBLIGATION` is used only where the archive or a prior report proves the statement and a human proof is written here or exists in a named prior report, or where dependency evidence shows the statement is not an input.

Two rows that the ledger listed as `VERIFIED_DERIVED` were reopened because their recorded evidence did not meet the standard (GC-2, which rested on a citing paper; F4-B3 and F4-B4, which rested on arXiv translations). F4-B3 and F4-B4 are re-verified against the 1877 paper. GC-2 is downgraded.

## 1. Ownership and transfers

S5 owns 48 obligations, listed in `Assigned_Rows.tsv`. The following were found inside S5-adjacent rows and belong elsewhere by the theorem actually imported.

| Item | Imported theorem | Recommended owner |
|---|---|---|
| `GlobalArtinReciprocity` (363), `RayCharacterArtin` (19), `RayClassFieldMaximalSt` (1), inside PCVB-G-1 | global class field theory | S6 (normalization coordination with S3) |
| `HeckeLAdicCharacter` (26), F-widening of PCVB-G-1 | l-adic characters of algebraic Hecke characters | S3 |
| `RayClassFieldSt` (104), `PrincipalIdealSt`, inside PCVB-Fth-20 | ray class fields, principal ideal theorem | S6 |
| `SiegelMassRatioCM`, inside PCVB-Fth-20; PCVB-C-7, C-8, C-9, C-12, C-13; TAM; SA | Siegel mass formula and genus means for hermitian lattices, Landherr, Tamagawa measure of SU, strong approximation | S2 (unitary groups, automorphic lattice and covolume results). "Hermitian lattices" in the S5 brief means hermitian vector bundles over Spec O_K in the Arakelov sense, not genus theory. |
| PCVB-C-14 (Louboutin residue bound), PCVB-Fcov-6 (Mertens), PCVB-Fcov-10 (ray class fields) | analytic and classical number theory | S6 |
| Fargues part of PCVB-Fcov-4 and the `FarguesExact` leaf of PCVB-V12 | integral Hodge-Tate | S4 |
| New groups PrismaticDieudonne, BerthelotOgus, NSW | p-adic Hodge theory, crystalline cohomology, Galois cohomology | S4 |
| New groups HilbertModular, DeligneRibet; PCVB-Fth-14 (PEL level structures) | Shimura varieties, Hilbert modular Eisenstein series | S2 |
| New groups Chevalley1951, Radford, SerreCorpsLocaux, BrauerGroup | classical monographs | S6 |
| New groups Jantzen, SerreLinRep | representation theory | S1 |
| R-4: Weil 1964, Mumford Tata III (eighth root), Rao 1993 | Weil index and metaplectic normalization | S2 |

## 2. Verified rows

### 2.1 CS and PCVB-Fcov-5 (Chowla-Selberg). Status `VERIFIED_DERIVED`.

**Exact imported statement.** The archive defines (`CMLattices/ExistsIsThetaDegOfIsLocalModel.lean:23`)
$$\log\Omega(E,\chi)=\gamma+\log\frac{2\pi}{\mathrm{rd}_E}-\frac{L'(1,\chi)}{L(1,\chi)},$$
so `logOm_bound` (`WeilBound/.../LogOmBound.lean`) is a definitional estimate and imports nothing. The geometric content sits in the archive theorem `GlobalTheory.T.chowla_selberg_period`: for a prime $d\equiv 3 \pmod 4$, the Kronecker character $\chi_d$ and $\rho^2=-d$, there is a CM elliptic curve over the ring of integers of a number field $M\subset\mathbb{C}$ (structure `Curve0`, with a model of unit discriminant) whose period $x$ satisfies
$$x=\gamma+\log\frac{2\pi}{\sqrt d}-\frac{L'(1,\chi_d)}{L(1,\chi_d)},\qquad x=-\frac{1}{[M:\mathbb{Q}]}\sum_{s:M\to\mathbb{C}}\log r_s,$$
where $r_s=\pi\,H_s(w,w)$, $H_s$ is the Appell-Humbert form of the principal polarization at $s$ and $w$ is the coordinate of the Lie vector of the integral model (`IsLieNormSq`, `Ell.HasPeriod`). For $g=1$ and lattice $\Lambda$ of the Néron differential, $H(z,w)=z\bar w/\mathrm{covol}(\Lambda)$ and $r_s=\pi/\mathrm{covol}(\Lambda_s)$. The human manuscript needs this identity; the archive proves it internally, so only the citation is at issue.

**Primary source.** S. Chowla and A. Selberg, On Epstein's zeta-function, J. reine angew. Math. 227 (1967) 86-110, §12, pp. 109-110 (GDZ, PPN243919689_0227, page images read). With $d<0$ a fundamental discriminant, $Q_j=(a_j,b_j,c_j)$ a full set of reduced forms, $h$ the class number, $w$ the number of roots of unity and
$\Delta(\tau)=e^{2\pi i\tau}\prod_{n\ge1}(1-e^{2\pi i n\tau})^{24}$ (Lemma 1, p. 109), the paper states on p. 110
$$\sum_{j=1}^{h}\log\Delta\Big(\frac{b_j+i\sqrt{|d|}}{2a_j}\Big)=6\Big\{h\gamma+\log\frac{\prod_j a_j}{|d|^{h}}\Big\}-\frac{3w}{\pi}\sqrt{|d|}\,L_d'(1).$$
This is derived from $\sum_j Z_{Q_j}(s)=w\,\zeta(s)L_d(s)$ (§12 (1)) by comparing constant terms at $s=1$.

**Hypotheses.** Chowla-Selberg: any negative fundamental discriminant. Archive: prime $d\equiv 3\pmod 4$, a special case. No extra hypothesis.

**Derivation.** Write $\tau_j=(b_j+i\sqrt{|d|})/(2a_j)$ and $\Lambda_j=\mathbb{Z}+\mathbb{Z}\tau_j$. Then $\mathrm{covol}(\Lambda_j)=\sqrt{|d|}/(2a_j)$, and the Weierstrass discriminant is $\Delta_W(\Lambda_j)=(2\pi)^{12}\Delta(\tau_j)$. The quantity $\mathrm{covol}(\Lambda)\,|\Delta_W(\Lambda)|^{1/6}$ is invariant under homothety, and the archive's model has $\Delta_W(\Lambda_\omega)$ a unit, so $\sum_s\log|\Delta_W(\Lambda_s)|=0$ by the product formula. Hence
$$x=-\log\pi+\frac{1}{h}\sum_j\log\Big(\mathrm{covol}(\Lambda_j)\,|\Delta_W(\Lambda_j)|^{1/6}\Big)=\log(4\pi)+\frac1h\sum_j\Big(\log\frac{\sqrt{|d|}}{2a_j}+\frac16\log|\Delta(\tau_j)|\Big),$$
provided the embeddings $s$ of $M$ meet each ideal class equally often (one Galois orbit of $j(\mathfrak a)$, which is `IdealInvariantsOneOrbitSt` under PCVB-G-1, and trivial when $h=1$). Inserting the Chowla-Selberg formula and Dirichlet's class number formula $L_d(1)=2\pi h/(w\sqrt{|d|})$, the term $\frac{3w}{\pi}\sqrt{|d|}L_d'(1)$ equals $6h\,L_d'(1)/L_d(1)$, and
$$x=\log(4\pi)+\tfrac12\log|d|-\log 2+\gamma-\log|d|-\frac{L_d'(1)}{L_d(1)}=\gamma+\log\frac{2\pi}{\sqrt{|d|}}-\frac{L_d'(1)}{L_d(1)}.$$

**Conventions.** Checked explicitly: the factor $\pi$ in `IsLieNormSq`, the factor $(2\pi)^{12}$ between $\Delta_W$ and Chowla-Selberg's $\Delta$, and the sign of the Lie norm (dual to the norm of $\omega$). Numerical check (container script `cs.py`, 80 digits): for $d=3,7,11,19,43,67,163$ the archive's $x$ computed from the lattice $\mathcal{O}_K$ agrees with $\gamma+\log(2\pi/\sqrt d)-L'/L(1,\chi_d)$ to better than $10^{-31}$.

**Manuscript consequence.** Citation correction only: cite Chowla-Selberg 1967 §12 (p. 110) together with the class number formula, and state the normalization $r=\pi/\mathrm{covol}(\Lambda_\omega)$. The ledger's "$\mathrm{rd}_E$" form of CS is a definition; only the $\sqrt d$ form is a theorem. PCVB-Fcov-5 is the same obligation and should be merged into CS.

### 2.2 Z (Zhang lower bound). Status `VERIFIED_DERIVED`.

**Exact imported statement** (`HodgeLowerBound/StatementsZhangLowerX.lean:11`, namespace `LowerBoundFree`). For an arithmetic variety $X=V(P)$ of absolute dimension $n+1$ in a multiprojective space over $\mathbb{Z}$, a hermitian line $A$ with smooth metric whose $\log$ is plurisubharmonic on the tangent cone (`IsSemipositiveRel`), nef on vertical fibres (`NefOnFibres`), conjugation invariant, and an intersection system `II` satisfying the IS axioms: if every point $W$ (`IsArithVar W 1`) has normalized height $h_A(W)=I(W;A)/\deg_{\mathbb{C}}W\ge e$, then
$$(n+1)\,e\,\deg_A(X_{\mathbb{C}})\le \hat c_1(A)^{n+1}.$$
The heights are normalized (`HeightsSet.height` divides by `degC W`). Generic ampleness is not assumed.

**Primary source.** S. Zhang, Positive line bundles on arithmetic varieties, J. AMS 8 (1995) 187-221, Theorem (5.2), p. 208 (scan of the published pages, read on screen); definitions in (1.2), p. 189. Statement: $X$ arithmetic variety of dimension $d$, $\bar L$ hermitian with $L_{\mathbb{Q}}$ ample and $\bar L$ relatively semipositive with smooth metric; then
$$d\,e_1(\bar L)\ \ge\ \frac{c_1(\bar L)^d}{c_1(L_{\mathbb{Q}})^{d-1}}\ \ge\ e_1(\bar L)+\cdots+e_d(\bar L),$$
with $h_{\bar L}(x)=\deg(\bar L|_{D_x})/\deg(D_x)$ and $e_i=\liminf\{e_{\bar L}(X-Y):Y\subset X_{\mathbb{Q}}\text{ closed of codimension } i\}$.

**Hypotheses.** Dimension: Zhang's $d$ is the archive's $n+1$. "Relatively semipositive" (Zhang (1.2): degree $\ge0$ on curves in fibres, semipositive smooth metric) equals `NefOnFibres` plus `IsSemipositiveRel` with `IsSmoothHerm`. The archive drops "$L_{\mathbb{Q}}$ ample".

**Derivation.** If all normalized point heights are $\ge e$ then every $e_i\ge e$, and Zhang gives the claim when $L_{\mathbb{Q}}$ is ample. For the general case, $L_{\mathbb{C}}$ is nef because its smooth metric is semipositive. Let $\bar M$ be $\mathcal{O}(1)$ of the ambient multiprojective space with the Fubini-Study metric restricted to $X$; it is relatively semipositive, $M_{\mathbb{Q}}$ is ample, and its point heights are $\ge 0$. For $k\ge1$ the bundle $k\bar A+\bar M$ is relatively semipositive with ample generic fibre and has point heights $\ge ke$, so Zhang gives $(n+1)ke\,\deg_{kA+M}X\le \hat c_1(k\bar A+\bar M)^{n+1}$. Both sides are polynomials in $k$ by multilinearity of `II` (IS axioms); dividing by $k^{n+1}$ and letting $k\to\infty$ gives the archive statement.

**Conventions.** Normalized versus unnormalized heights checked (normalized, as in Zhang). The derivation needs `II` to be the Gillet-Soulé intersection number, which is the IS row.

**Manuscript consequence.** Theorem statement correction: either state the lower bound with $L_{\mathbb{Q}}$ nef and include the three-line perturbation argument, or add generic ampleness where it is available. Dependency on IS recorded.

### 2.3 HS (ArithHilbertSamuel, VolGe, VolNef). Status `VERIFIED_DERIVED`.

**Exact imported statements** (`PublishedTheorems/Divisors₂/SmallSecTensTriv.lean:14`, `VolGe.lean:12`, `VolHomog.lean:12`). $X\to\mathrm{Spec}\,\mathcal{O}_k$ integral, projective, flat, of absolute dimension $D+1$ (`IsArithVar`), $C^\infty$ hermitian line bundles (`HermLB`), $a=\hat c_1(\bar L)^{D+1}$ (`IsSelfInter`).
- ArithHilbertSamuel: $\bar L$ nef, $\bar N$ arbitrary $\Rightarrow$ $\log\#\{s\in H^0(mL+N):\|s\|_{\sup}\le1\}=\frac{a}{(D+1)!}m^{D+1}+o(m^{D+1})$.
- VolNef: $\bar L$ nef $\Rightarrow \widehat{\mathrm{vol}}(\bar L)=a$, with $\widehat{\mathrm{vol}}=\limsup_m \log\#\mathrm{smallSec}(mL)\,(D+1)!/m^{D+1}$.
- VolGe: $\bar L$ nef on vertical fibres and with semipositive Chern form $\Rightarrow a\le \widehat{\mathrm{vol}}(\bar L)$.

`IsNef` = semipositive form, degree $\ge0$ on vertical curves, arithmetic degree $\ge0$ on horizontal curves. `smallSec` = sections with $\|s\|^2\le1$ pointwise.

**Primary source.** A. Moriwaki, Continuity of volumes on arithmetic varieties, J. AMS 22 (2009) 407-457; read in the official preprint arXiv:math/0612269v2 (text-based PDF). Convention 7 (nef = semipositive $c_1$ and nonnegative arithmetic degree on every one-dimensional closed subscheme); Theorem 5.4 (continuity); Corollary 5.5 = Theorem A: for $C^\infty$ $\bar L,\bar N$ with $\bar L$ nef, $\hat h^0(H^0(mL+N))=\frac{\widehat{\deg}(\hat c_1(\bar L)^d)}{d!}m^d+o(m^d)$, and $\widehat{\mathrm{vol}}(\bar L)=\widehat{\deg}(\hat c_1(\bar L)^d)$; Theorem 6.2, Example 6.1(2) and Corollary 6.4: if $L$ is nef on every geometric fibre of $X\to\mathrm{Spec}\,\mathbb{Z}$ and $c_1(\bar L)$ is semipositive then $\widehat{\mathrm{vol}}(\bar L)\ge\widehat{\deg}(\hat c_1(\bar L)^d)$.

**Hypotheses and conclusions.** Moriwaki's $d$ is the archive's $D+1$. Base: viewing $X$ over $\mathrm{Spec}\,\mathbb{Z}$ keeps it projective and flat. Nef definitions agree. For VolGe, nefness on the generic geometric fibre follows from semipositivity of the smooth metric. ArithHilbertSamuel is exactly Theorem A, VolNef is its "in particular", VolGe is Corollary 6.4.

**Residual caveat.** The published J. AMS theorem numbering was not compared with the preprint. Recorded in `Source_Notes.md`, not a blocker.

**Manuscript consequence.** Citation correction: cite Moriwaki 2009 Theorem A (Cor. 5.5) and Cor. 6.4, not Gillet-Soulé 1991 alone (Gillet-Soulé's arithmetic Hilbert-Samuel needs ampleness and does not give the nef case).

### 2.4 F4-B3 and F4-B4 (Frobenius-Stickelberger). Status `VERIFIED_DERIVED` (re-verified; prior evidence superseded).

**Exact imported statements.** F4-B3: $\sigma(u+v)\sigma(u-v)/(\sigma(u)^2\sigma(v)^2)=\wp(v)-\wp(u)$, transported to the formal parameter of the $p$-adic model (`sigma_add_param`). F4-B4: $\det[1,\wp(z_i),\wp'(z_i)]_{i=0,1,2}=c\,\sigma(z_0+z_1+z_2)\prod_{i>j}\sigma(z_i-z_j)/\prod_i\sigma(z_i)^3$ in the formal parameter. Both are proved in the archive (`FoundationProofs/SigmaStarAdditionFormulaPadicModelParameter.lean:172`, `FrobeniusStickelbergerPadicDeterminantFormula.lean:30`); the source is the human citation.

**Primary source.** G. Frobenius and L. Stickelberger, Zur Theorie der elliptischen Functionen, J. reine angew. Math. 83 (1877) 175-179 (GDZ, page images read), formula (3.), p. 179:
$$\det\big[1,\wp(u_\alpha),\wp'(u_\alpha),\dots,\wp^{(n-1)}(u_\alpha)\big]_{\alpha=0}^{n}=\frac{(-1)^n\prod_{\alpha>\beta}(\alpha-\beta)\,\sigma(u_0+\dots+u_n)\prod_{\alpha>\beta}\sigma(u_\alpha-u_\beta)}{\big(\prod_\alpha\sigma(u_\alpha)\big)^{n+1}}.$$

**Derivation.** $n=1$: $\wp(u_1)-\wp(u_0)=-\sigma(u_0+u_1)\sigma(u_1-u_0)/(\sigma(u_0)\sigma(u_1))^2$, and oddness of $\sigma$ gives F4-B3. $n=2$: $c=(-1)^2\cdot(1\cdot2\cdot1)=2$, which is F4-B4. Transport to the formal parameter: both sides are Laurent expansions with coefficients in $\mathbb{Q}[g_2,g_3]$ valid for every $(g_2,g_3)$ with $g_2^3-27g_3^2\ne0$, hence identities of formal series over $\mathbb{Q}[g_2,g_3]$, which specialize to the integral model; this is the bridge the archive proves.

**Manuscript consequence.** Citation correction only: cite formula (3.), p. 179.

### 2.5 PUBN:EGA-III (FormalAlgebraisation.Morphisms, .Schemes). Status `VERIFIED_DERIVED`.

**Exact imported statements** (`Divisors₂/FormalAlgebraisation.lean:17, 28`). (a) $R$ noetherian, $I$-adically complete and separated; $X$ proper over $R$, $Z$ separated of finite type over $R$; a compatible family of $R$-morphisms $X\times_R R/I^{e+1}\to Z$ comes from a unique $X\to Z$. (b) A compatible family of proper $Y_e$ over $R/I^{e+1}$ with cartesian transition squares and compatible line bundles $N_e$, with $N_0$ relatively ample, comes from a proper $X$ over $R$ with relatively ample $M$ inducing the $N_e$.

**Primary source.** A. Grothendieck (with J. Dieudonné), EGA III, première partie, Publ. Math. IHÉS 11 (1961). Théorème (5.4.1), p. 156 (read on screen): $A$ adic noetherian, $\mathfrak J$ ideal of definition, $u:X\to S=\mathrm{Spec}A$ proper, $v:Y\to S$ separated of finite type; $f\mapsto\hat f$ is a bijection $\mathrm{Hom}_S(X,Y)\to\mathrm{Hom}_{\hat S}(\hat X,\hat Y)$. Théorème (5.4.5), pp. 157-158 (end read on screen, opening through numdam OCR): $\mathfrak X$ a formal scheme proper over $\mathrm{Spf}A$ and $\mathcal L$ invertible with $\mathcal L_0$ ample; then $\mathfrak X$ is algebraizable, and for $X$ proper with $\hat X\cong\mathfrak X$ there is an ample $\mathcal M$ with $\hat{\mathcal M}\cong\mathcal L$ (so $X$ is projective over $S$).

**Derivation.** A morphism $\hat X\to\hat Y$ over $\hat S$ is the same as a compatible family of $S_e$-morphisms $X_e\to Y_e$ (the formal completion is the inductive limit of the $X_e$, EGA I 10.6, 10.12, not reopened here), and an $S_e$-morphism $X_e\to Y\times_S S_e$ is an $S$-morphism $X_e\to Y$; this turns 5.4.1 into (a). The data in (b) form an adic inductive system whose limit is a formal scheme proper over $\mathrm{Spf}R$ (EGA III 3.4.1 for properness), so 5.4.5 gives (b); ample over affine $S$ is relatively ample.

**Manuscript consequence.** Citation: EGA III 5.4.1 and 5.4.5.

## 3. Not external obligations

| Row | Reason and evidence | Manuscript consequence |
|---|---|---|
| PUBN:Deligne163-a, `CanonicalExtensionRankOne` (28 route consumers) | Elementary. Statement: $U\subset\mathbb{C}^n$ open, $S$ a set of coordinates, $a_i$ holomorphic on $U$ with $a_i=0$ on $\{z_i=0\}$ for $i\in S$, $f$ holomorphic and nonvanishing on $U\setminus D$ with $z_i\partial_if+a_if=0$ ($i\in S$) and $\partial_jf+a_jf=0$ ($j\notin S$); then $f$ extends to a nonvanishing horizontal $F$ on $U$, unique among continuous extensions. Proof: on a polydisc $\Delta$ around a point of $D$, $a_i=z_ib_i$ with $b_i(z)=\int_0^1\partial_ia_i(\dots,tz_i,\dots)\,dt$ holomorphic, so $\omega=-\sum_{i\in S}b_i\,dz_i-\sum_{j\notin S}a_j\,dz_j$ is holomorphic on $\Delta$ and $d\log f=\omega$ on $\Delta\setminus D$. Then $d\omega=0$ on $\Delta\setminus D$, hence on $\Delta$; on the polydisc $\omega=dh$, and $f e^{-h}$ has zero differential on $\Delta\setminus D$, which is connected (product of discs and punctured discs), so $f=ce^{h}$ there and $F=ce^h$ extends. Local extensions agree on overlaps because they agree with $f$ on a dense set; uniqueness among continuous $G$ follows from density of $U\setminus D$. No residue, monodromy or Deligne extension enters. | Local proof insertion; drop the Deligne LNM 163 citation for this statement. |
| F4-A2 | "none needed" in the ledger: $\rho\in\mathrm{Aut}(\mathbb{C}/K)$ acts on coordinates, the group law and the normalized endomorphisms $[\alpha]$ are given by rational functions with coefficients fixed by $\rho$ after replacing $E$ by $E^\rho$. Written proof in Six Wave 6 Prop. 7(ii). | None; internal. |
| F4-A3 | Proved in prior report B-F4.1 (three-line proof, checked numerically by Wave 6). Masser LNM 437 is attribution only. The internal proof belongs to the internal audit, not to this pass. | Attribution only. |
| F4-B5 | "formal from B1-B4 and A3" (Six Wave 6 §11.1). | None; inherits B1, B2. |
| RAY | Dependency evidence: `Final_Closure_Wave_1_Dependency_Map.md` line 215 ("Raynaud's classification is the mechanism of item 1 but is not an input of the archive"); the ledger records that the archive proves the rank-one classification internally (Layer 3). Source located for attribution: Raynaud, Bull. SMF 102 (1974) 241-280, Théorème 1.4.1 (p. 255) and Corollaire 1.5.1 (p. 257: equations $X_i^p=\delta_iX_{i+1}$, $\gamma_i\delta_i=w$, with $w$ fixed in (17), p. 252). In rank one this is the Oort-Tate classification. | Attribution: cite Raynaud Cor. 1.5.1 (or Oort-Tate 1970) and keep the internal proof. |
| PCVB-B-1 | Hand proof in Report B (ledger). The slope inequality $\mu_{\min}(\phi A)\ge\mu_{\min}(A)-h(\phi)$ is proved there; not re-read in this pass. | None if the Report B proof is adopted. |

## 4. Rows left unresolved (`SOURCE_NOT_LOCATED`)

Each entry gives the exact imported statement in brief, the candidate source, why it was not opened, and any convention or hypothesis issue found while reading the Lean statement. Full statements are in `_work_published_statements.txt`.

### 4.1 PCVB-G-1, CM part (46 route consumers)
- `EllipticMainTheoremCM`: $K$ imaginary quadratic, `Art` a global Artin map normalized so that a uniformizer at an unramified $v$ maps to the arithmetic Frobenius (`IsGlobalArtinMap`, `IsFrobAt` = `IsArithFrobAt`); for $\sigma\in\mathrm{Aut}(\mathbb{C}/K)$ and an idèle $s$ with $\mathrm{Art}(s)=\sigma|_{K^{ab}}$, and an analytic $\xi:\mathbb{C}/\mathfrak a\to E(\mathbb{C})$, there is a unique analytic $\xi':\mathbb{C}/s^{-1}\mathfrak a\to E^\sigma(\mathbb{C})$ with $\xi(t)^\sigma=\xi'(s^{-1}t)$ for $t\in K/\mathfrak a$ (`Transports`).
- `ComplexMultiplicationJSt`: $j(\mathfrak a)^{\mathrm{art}(\mathfrak b)}=j(\mathfrak b^{-1}\mathfrak a)$.
- `HilbertClassFieldJ`, `IdealInvariantsOneOrbitSt`: $K(j(\mathcal{O}_K))$ is the Hilbert class field, of degree $h_K$; $j$ separates classes; the conjugates of $j(\mathfrak a)$ are the $h_K$ values $j(\mathfrak b)$.
- Candidate: Shimura, Introduction to the Arithmetic Theory of Automorphic Functions (1971), Thm 5.4; Silverman, Advanced Topics (GTM 151), Thm II.4.3 and II.8.2. Not opened (Springer and Princeton UP, no access; the Springer page shows only a preview).
- Convention check done on the Lean side: the archive uses arithmetic Frobenius and $s^{-1}$ in the transport, which is the form in which Shimura and Silverman state the main theorem under the arithmetic normalization. This must be confirmed on the page, because the opposite normalization turns $s^{-1}$ into $s$.
- Alternative accessible source to try next: H. Hasse, Neue Begründung der komplexen Multiplikation I, II, J. reine angew. Math. 157 (1927), 165 (1931), on GDZ, for the Hilbert class field statements; the idelic main theorem still needs Shimura.

### 4.2 PCVB-Fth-20, `CMCurveGoodOutsidePrimeSt`
For primes $p\equiv3\pmod4$, $p>3$: a number field $F\subset\mathbb{C}$ and a Weierstrass curve over $F$ with CM by $\mathbb{Q}(\sqrt{-p})$, good reduction outside $p$ (`IsGoodCMCurve`) and minimal discriminant $-p^3$. Candidate: B. Gross, Arithmetic on Elliptic Curves with Complex Multiplication, LNM 776 (1980), the curves $A(p)$. Not opened (Springer).

### 4.3 PCVB-E-13, `WeberRayFieldSt` (21)
For $\mathrm{disc}\,K<-4$ and $L=\mathcal{O}_K$: $K(\mathrm{weberSet}(L,n))$, generated by $g_2^3/(g_2^3-27g_3^2)$ and $\frac{g_2g_3}{g_2^3-27g_3^2}\wp(z/n)$ for primitive $n$-division values, is abelian over $K$ and is the ray class field of conductor $n$. Candidate: Hasse 1927 (GDZ, accessible) or Silverman AT II Thm 5.6. Not opened in this pass. Also `mul_twist_mem_intForms` (not unfolded).

### 4.4 PUBN:SGA7-IX, `SemistableReductionSt` (37)
A polarized abelian variety over a finite extension $K$ of $\mathbb{Q}_p$ in $\bar{\mathbb{Q}}_p$ acquires, over a finite extension $K'$, a semi-abelian group scheme over $\mathcal{O}_{K'}$ with generic fibre $A_{K'}$. Candidate: SGA 7 I, Exp. IX, Théorème 3.6 (LNM 288). Not opened (Springer). Hypotheses look harmless (the polarization is unused by Grothendieck's theorem; the conclusion is the identity component of the Néron model).

### 4.5 PUBN:Deligne163-b, `GaussManinPeriods`, `PeriodComparison` (10)
Period map $u.\Lambda\to H^1_{dR}$ spanning, rank $2g$, compatible with endomorphisms, with polarization pairing $\psi(P x,P x')=\varepsilon\cdot2\pi i\cdot\mathrm{Im}(x^tH\bar x')$ for a fixed sign $\varepsilon=\pm1$; holomorphic dependence on parameters and compatibility with crystalline-to-de Rham transport over nilpotent divided-power thickenings. Candidates: Deligne LNM 163; Katz-Oda, J. Math. Kyoto Univ. 8 (1968); Mumford, Abelian Varieties §1. Not opened. The existential sign $\varepsilon$ absorbs the $\pm$ ambiguity; the factor $2\pi i$ must be checked against the source normalization of the de Rham pairing.

### 4.6 PCVB-Fcov-9 and its widening (91 route consumers, plus 70 through the bundle `AbelianDeRham`)
Principalisation (Hironaka, Annals 1964; Kollár, Lectures on Resolution, Thm 3.26), Grothendieck-Messing (Messing LNM 264, Thm V.1.6), Hirzebruch-Mumford proportionality in the specific form `MumfordProportionality` (Mumford, Invent. Math. 42 (1977)), Nadel vanishing (Nadel 1990; Lazarsfeld II 9.4.8), de Rham cohomology of abelian schemes (Berthelot-Breen-Messing LNM 930, ch. 5), toroidal compactifications of PEL Shimura varieties (Lan 2013), dual abelian scheme (Faltings-Chai I.1), universal vector extension (Mazur-Messing LNM 370). None opened (Springer, JSTOR, Cambridge). Observation: `MumfordProportionality` equates an intersection number with `covol(U.X k) * flagDeg(...)`; the normalization of `covol` against Mumford's volume form is convention-sensitive and should be checked when the source is opened. The widening must be split by source.

### 4.7 PCVB-V7 and widening (`ToroidalChartsForFan` 30, `AbelianSchemeLifts`)
Bundle row; fields as in 4.6, plus Grothendieck's deformation theory of abelian schemes (SGA 3; Oort). Candidates Lan 2013 ch. 6-7 and Faltings-Chai IV. Not opened.

### 4.8 PCVB-Fcov-2 (`SemiAbelianHomExtension` 46, `SerreHolomorphicSections` 4, Layer-3 list)
Extension of homomorphisms of semi-abelian schemes over a normal noetherian base from a dense open (Faltings-Chai I.2.7; Raynaud); GAGA for sections (Serre, Ann. Inst. Fourier 6 (1956), on numdam, accessible but not opened in this pass). The Layer-3 list is proved in the archive; the human proof needs citations or proofs item by item.

### 4.9 IS and its widening (13 route consumers, plus 44 through `ArCalc`)
The archive's heights are axiomatic (`IsArithHeight`: vertical, point and recursion clauses), with $\|s\|^2=|s|^2e^{-\varphi}$, `logNorm` $=\log\|s\|$, recursion $m\,h(Z)=\sum\mathrm{mult}\,h(\mathrm{div})-\sum_\sigma\int\log\|s\|\,c_1(\bar L)^e$. Internal consistency checked: `shift t` adds $2t$ to the weight, so ArShift's $(D+1)t\,\deg$ is consistent with the recursion; ArChange's $\tfrac12$ matches $\|1\|^2=e^{-u}$. Candidate sources: Bost-Gillet-Soulé, J. AMS 7 (1994) Prop. 3.2.1 (recursion (3.2.2) with $\log\|s\|$, as the OCR gives it) and Prop. 3.2.2 (change of metric), §4.3 (Chow height versus Fubini-Study height, Thm 4.3.2, Prop. 4.3.5); Gillet-Soulé, Publ. IHÉS 72 (1990). The AMS PDF did not render in the browser within the session and the OCR garbles the formulas, so no theorem-level comparison was completed. `FubiniStudyChowHeight` carries a normalization (`formHeight`, the matrices $A_\sigma$) that must be compared with BGS (4.3.6) before any upgrade.

### 4.10 PUBN:Lazarsfeld (6, plus 79 through `NefNumerics`), PUBN:MumfordAV (22), PUBN:Fulton (6), PUBN:GriffithsHarris (2), PCVB-Fcov-7 (Kawamata-Viehweg, 4)
Textbook statements: Kleiman nonnegativity of nef products (Lazarsfeld I 1.4.9; Kleiman, Annals 84 (1966)), asymptotic Riemann-Roch for nef bundles (Lazarsfeld 1.4.40), nef and big iff top self-intersection positive (2.2.16); finite flatness of $K(L)$ (Mumford GIT §6.2), $\#A[n]=n^{2g}$ (Mumford AV §4), $h^0$ of a principal polarization (AV §16), vanishing for ample bundles (AV §16); intersection multiplicity as length for proper Cohen-Macaulay intersections (Fulton Prop. 7.1); Chern form integral equals degree (Griffiths-Harris ch. 1); Kawamata-Viehweg vanishing (Kawamata, Math. Ann. 261 (1982), Viehweg, Crelle 335 (1982); GDZ holds Math. Ann. and Crelle of that period and should be tried next). Not opened.

### 4.11 PUBN:AngehrnSiu (10, plus 29 through `NadelVanishingAndNonKltDivisor`)
The archive statements carry explicit constants: an $L^2$ extension estimate with constant $34/\delta$ and weight $2^n/(1+(\delta\psi)^2)$, and point separation under $\sum_{e=1}^n 2^{1/e}e/c_e\le1$ with $c_e^e< N_0^e\cdot Z/r^e$. Candidate: Angehrn-Siu, Invent. Math. 122 (1995) 291-308, Thm 0.1 and §2-3; Demailly's notes for the $L^2$ extension. These constants are a known risk point: Angehrn-Siu's published threshold is $\tfrac12n(n+1)+1$, and the archive's numerical conditions must be derived from the paper's proof, not from its headline theorem. Not opened.

### 4.12 PUBN:ChowForms (8)
Existence and uniqueness up to scalar of Chow forms in characteristic zero, integral version, hyperplane-section factorization. Candidates: Chow-van der Waerden, Math. Ann. 113 (1937) (GDZ); Philippon, Bull. SMF 114 (1986) (numdam). Not opened.

### 4.13 BIEXT and widening `CubeTheorem` (7)
Cube theorem in the eight-term form $\Theta(L)=m_{123}^*L\otimes m_{12}^{*}L^{-1}\otimes\cdots\otimes e^*L^{-1}$ trivial, for any abelian scheme over any scheme $S$; and $\Lambda_y^{\otimes p}\cong\Lambda_{[p]y}$ for the biextension. Candidates: Moret-Bailly, Astérisque 129 (1985) ch. I; SGA 7 I Exp. VII; Mumford, Bombay 1968. Not opened. The ledger notes an internal interface part, which is not a citation issue.

### 4.14 GC-2 (downgraded from `VERIFIED_DERIVED`)
The recorded evidence for Silverman AEC Thm VII.7.1 was "number confirmed through a citing paper", which does not meet the standard; Serre-Tate, Ann. of Math. 88 (1968) Thm 1 was not opened either (JSTOR). The route needs only direction (a) $\Rightarrow$ (b) for elliptic curves, and it has a short proof: over the maximal unramified extension $L$ of $F_w$ take an integral Weierstrass model with good reduction; for $P\in E[m]$, $m$ prime to the residue characteristic, and $\sigma$ in inertia, reduction commutes with $\sigma$ and $\sigma$ acts trivially on the residue field, so $\sigma P-P$ lies in the kernel of reduction, which is the formal group $\hat E(\mathfrak m)$; multiplication by $m$ is an automorphism of $\hat E(\mathfrak m)$ because $[m](T)=mT+\cdots$ with $m$ a unit, so $\sigma P=P$. The facts used (kernel of reduction equals formal group points for an integral model; invertibility of $[m]$) are Silverman AEC IV.2.3 and VII.2.2, not opened. The three `Published` statements (`NeronOggShafarevichSt`, `PotentialGoodReductionSt`, `CMPotentialGoodReductionSt`) have zero route consumers. `NeronOggShafarevichSt` adds the hypothesis that the residue field is perfect, a safe strengthening.
Repair: insert the short proof above in the manuscript and cite AEC VII.2.2 once it is opened, or open Serre-Tate.

### 4.15 F4-A1, F4-A4, F4-B1, F4-B2
- F4-A1: $E^\rho$ has CM by $\mathcal{O}_K$ for $\rho\in\mathrm{Aut}(\mathbb{C}/K)$, lattice homothetic to an ideal movable in its class prime to $n$. Candidate Silverman AT II.2. Elementary proof possible (End$(E^\rho)=$ End$(E)^\rho$; a rank-one projective $\mathcal{O}_K$-lattice is an ideal up to homothety; each class contains ideals prime to $n$).
- F4-A4: $\rho(e_m(S,T))=e_m(\rho S,\rho T)$. Candidate AEC III.8.1; the ledger already flags the part letter as doubtful.
- F4-B1: integral model with unit discriminant over $\mathcal{O}_{\mathbb{C}_p}$ when $\Delta(\Lambda)=1$ and $j$ integral. Candidate AEC VII.5 and VII.1.
- F4-B2: integrality of the formal group law of an integral Weierstrass model. Candidate AEC IV.1.1.
All Springer GTM; not opened. Importance C.

### 4.16 SGA3, R-4 (S5 part)
- SGA3: $[p]=V\circ F$ and $V$ an isomorphism on tori. Candidate SGA 3 Exp. VII_A §4.3 (SMF re-edition, Documents Mathématiques 7). Not opened in this pass.
- R-4: of the S5 items, Chowla-Selberg (§12, p. 110), Frobenius-Stickelberger (formula (3.), p. 179) and Raynaud (Thm 1.4.1 p. 255, Cor. 1.5.1 p. 257) are now located. Masser LNM 437, Silverman AT II, AEC IV.1, SGA 3 VII_A and SGA 7 VII remain unopened.

### 4.17 PCVB-V11 and PCVB-Fcov-3, `SlopeBoundSt`
$\mu_{\max}$ of a hermitian bundle carrying the Lie algebra of a semi-abelian model is at most $C\log(2+\mathrm{rk}+\max(-\widehat{\deg}_n,0))$. The ledger records that the archive proves it from `LineOfLargeDegree.Statement` by `slopeBound_and_lemmaS_of_siegel`; the external obligation is therefore `LineOfLargeDegree.Statement`, not traced in this pass. Candidates for the slope estimate: Bost, Périodes et isogénies (Sém. Bourbaki 795, Astérisque 237, 1996, on numdam); Graftieaux; Gaudron-Rémond. Not opened.

### 4.18 PCVB-V12 and PCVB-Fcov-1 (non-Fargues leaves of `deep_slim_use`)
Leaves: resolution and principalisation in characteristic zero, an inverse Poincaré-Lelong formula, `HSUse`, `MoriwakiBigStatement`. `MoriwakiBigStatement` may follow from Moriwaki Cor. 6.4 (2.3 above) but the statement was not unfolded. Not resolved.

### 4.19 PCVB-Fcov-4 (Zarhin part), PCVB-Fcov-8, PCVB-Fcov-11
Zarhin's trick (Zarhin, Invent. Math. 79 (1985); also Milne's account), Bertini for simple zeros of generic sections over number fields, and the classical inputs of the effective Hilbert-Samuel estimate (product formula, Mahler measure, Hadamard, Schwartz-Zippel, Dedekind's complementary module). Not opened.

## 5. Summary table

| row_id | proposed status |
|---|---|
| CS | VERIFIED_DERIVED |
| PCVB-Fcov-5 | VERIFIED_DERIVED (merge into CS) |
| Z | VERIFIED_DERIVED |
| HS | VERIFIED_DERIVED |
| F4-B3 | VERIFIED_DERIVED |
| F4-B4 | VERIFIED_DERIVED |
| PUBN:EGA-III | VERIFIED_DERIVED |
| PUBN:Deligne163-a | NOT_EXTERNAL_OBLIGATION |
| F4-A2 | NOT_EXTERNAL_OBLIGATION |
| F4-A3 | NOT_EXTERNAL_OBLIGATION |
| F4-B5 | NOT_EXTERNAL_OBLIGATION |
| RAY | NOT_EXTERNAL_OBLIGATION |
| PCVB-B-1 | NOT_EXTERNAL_OBLIGATION |
| PCVB-G-1, PCVB-Fth-20, PCVB-E-13, PUBN:SGA7-IX, PUBN:Deligne163-b, PCVB-Fcov-9, WIDEN:PCVB-Fcov-9, PCVB-V7, WIDEN:PCVB-V7, PCVB-Fcov-2, IS, WIDEN:IS, PUBN:Lazarsfeld, PUBN:MumfordAV, PUBN:AngehrnSiu, PUBN:ChowForms, PUBN:Fulton, PUBN:GriffithsHarris, PCVB-Fcov-7, BIEXT, WIDEN:BIEXT, GC-2, F4-A1, F4-A4, F4-B1, F4-B2, SGA3, R-4, PCVB-V11, PCVB-Fcov-3, PCVB-V12, PCVB-Fcov-1, PCVB-Fcov-4, PCVB-Fcov-8, PCVB-Fcov-11 | SOURCE_NOT_LOCATED |

## 6. Self-audit (master prompt §14)

1. Every assigned row appears in `Proposed_Ledger_Updates.tsv`: yes, 48 rows.
2. Every VERIFIED row has a primary-source location: CS (Crelle 227, §12 p. 110), Z (J. AMS 8, Thm 5.2 p. 208), HS (arXiv v2 of J. AMS 22, Cor. 5.5, Thm 5.4, Cor. 6.4), F4-B3 and F4-B4 (Crelle 83, (3.) p. 179), EGA III (5.4.1 p. 156, 5.4.5 pp. 157-158).
3. Every VERIFIED_DERIVED row has its deduction written: sections 2.1-2.5.
4. Convention-sensitive rows have an explicit normalization check: CS ($\pi$, $(2\pi)^{12}$, dual norm, numerical check), Z (normalized heights, dimension index), HS ($d$ versus $D+1$, sup norm, $C^\infty$), F4-B4 (constant $c=2$), PCVB-G-1 (Lean-side Frobenius normalization recorded, source side open), IS (weight and $\tfrac12$ conventions recorded, source side open).
5. No proposed status depends only on an abstract or a secondary citation. HS rests on the author's arXiv preprint text, as allowed by master prompt §5(3), with the published pagination not compared.
6. Every blocker is in `Blockers.md`: yes.
7. The global ledger was not edited: yes; writes were confined to `Source_Audit_S5/`.
8. Transferred rows are listed in section 1 and in `Blockers.md` under ownership.

## 7. Counts

- Total assigned obligations: 48
- VERIFIED_EXACT: 0
- VERIFIED_DERIVED: 7
- MISMATCH_REPAIRABLE: 0
- MISMATCH_SERIOUS: 0
- SOURCE_NOT_LOCATED: 35
- NOT_EXTERNAL_OBLIGATION: 6
- Unresolved blocker count: 35 source blockers, plus 12 ownership transfer groups awaiting adjudication
