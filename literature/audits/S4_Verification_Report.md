# Agent S4 Verification Report: p-adic Hodge theory, Lubin–Tate, Selmer and congruence inputs

Date: 23 November 2026. Assignment base: `Final_External_Source_Fidelity/External_Theorem_Ledger.tsv` (180 rows) and `Published_Reconciliation.tsv` (311 declarations). The global ledger was not edited. Lean statements were read from a copy of `lean.tar.gz` unpacked in the agent workspace.

**How sources were read.** Fontaine (Astérisque 223, numdam) was read as page images of the printed scan for the decisive statements (II 4.1.1, 4.1.3, 5.3.6, 5.3.7; III 1.3, 1.4.1–1.4.3, 5.1.2–5.1.7 and the Théorème on p. 158), so those quotations are from the print. Berger, Bhatt–Scholze, Scholze–Weinstein, Milne and the Fargues chapter were read through text extraction of the author versions or of the published monograph; those quotations are from extracted text, and a row resting only on them carries at most medium-high confidence. No row is upgraded on the strength of an abstract, a citing paper or a prior agent's verdict.

**Ownership.** S4 owns the rows below. Rows already VERIFIED that the S4 family touches (GC-1.7 Berger component, GC-1.10, FHT-odd, FHT-2/R-2/GC-6) were rechecked because the prompt requires the Berger recheck and because those rows carried “not opened” or “print check pending” evidence. Transfers are listed in §T.

## 1. GC-1.7, Berger component (`DeRhamPotSemistable`, 68 route consumers). Mandatory recheck

**Imported statement.** For every prime $l$, every finite extension $K/\mathbb{Q}_l$ inside $\bar{\mathbb{Q}}_l$, and every finite-dimensional continuous $\mathbb{Q}_l$-linear representation $V$ of $G_K$: if $\dim_{\mathbb{Q}_l} D_{\mathrm{dR}}(V) = [K:\mathbb{Q}_l]\dim V$ (archive `IsDR`), then $\operatorname{rank}_{\mathbb{Q}_l^{\mathrm{ur}}} D_{\mathrm{pst}}(V) = \dim V$ (archive `IsPst`), where $D_{\mathrm{pst}}(V)=\bigcup_{L} (V\otimes B_{\mathrm{st}})^{G_L}$ over finite $L/K$ (`EqOfPowEqOneOfNormSubLt.lean:252-374`). Hypothesis `Nonempty (LocTied l P AI)` only ties the archive's period rings together (GC-1.10).

**Source opened.** L. Berger, *Représentations $p$-adiques et équations différentielles*, Invent. Math. 148 (2002) 219–284. The print is paywalled (Springer page shows abstract only; received 28 May 2001, revised 31 Oct 2001, online 18 Feb 2002). Read: the author's final version on his homepage (`perso.ens-lyon.fr/laurent.berger/articles/article02.pdf`) and arXiv:math/0102179v3 (5 Oct 2001).

- Author's final version, Théorème 0.7 (printed p. 6): « Si $V$ est une représentation de de Rham, alors $V$ est potentiellement semi-stable. » §0.5: « Le théorème 0.7 correspond au corollaire 5.22 ». Corollaire 5.22: same statement for « représentation $p$-adique de de Rham »; proof: $V$ is pst iff $N_{\mathrm{dR}}(V)$ is quasi-unipotent (Théorème 5.20), and André's theorem says it always is.
- arXiv v3 numbers the same statement **Théorème 0.6** (0.7 there is the $\mathbf{C}_p$-admissibility theorem). The author's final version, with Mebkhout added to the bibliography, numbers it 0.7, which agrees with the standard citation "[Ber02, Thm 0.7]". Recorded as a numbering discrepancy, not a mathematical one.
- Setting (both versions): « Dans tout cet article $k$ est un corps parfait de caractéristique $p$ », $F=W(k)[1/p]$, « Soit $K$ une extension finie totalement ramifiée de $F$ ». A $p$-adic representation is a finite-dimensional $\mathbb{Q}_p$-space with continuous linear $G_K$-action. De Rham = $B_{\mathrm{dR}}$-admissible (§1.2). Semi-stable = $B_{\mathrm{st}}$-admissible with $B_{\mathrm{st}}=B_{\max}[\log[\bar\pi]]$, « légèrement différente de celle de Fontaine », but Berger states that the functor $D_{\mathrm{st}}$ is the same.
- Dependency: the proof uses André (Invent. Math. 148 (2002)), with independent proofs by Kedlaya and Mebkhout (both cited). These are published; they were not opened here.

**Hypotheses.** $K/\mathbb{Q}_l$ finite has finite (so perfect) residue field $k$, and $K$ is finite totally ramified over $K_0=W(k)[1/l]$. So Berger applies with $F=K_0$. Continuity and finite dimensionality match. Nothing is strengthened or weakened.

**Conclusion and convention translation (Lemma P).** Berger's conclusion is Fontaine's "potentiellement semi-stable": there is a finite $L/K$ with $V|_{G_L}$ semistable (Fontaine, Exp. III §5.6.1, p. 166). The archive asks for a rank over $\mathbb{Q}_l^{\mathrm{ur}}$. Fontaine Exp. III §5.6.7(i) states $\dim D_{\mathrm{pst}}(V)\le\dim V$ with equality iff pst, but over the base field of that exposé. To avoid relying on how that base field is read, here is the direct deduction.

*Lemma P.* Let $K/\mathbb{Q}_l$ be finite and $V$ of dimension $d$. Then $\operatorname{rank}_{\mathbb{Q}_l^{\mathrm{ur}}} D_{\mathrm{pst}}(V)\le d$, with equality iff $V|_{G_L}$ is semistable for some finite $L/K$.

*Proof.* For finite $L/K$, $B_{\mathrm{st}}$ is $(\mathbb{Q}_l,G_L)$-regular and $B_{\mathrm{st}}^{G_L}=L_0$ (Fontaine III, Proposition 5.1.2, p. 155, applied to $L$). By Fontaine III 1.4.2(i), $\dim_{L_0} D_{\mathrm{st},L}(V)\le d$, and by (G-R2) the map $B_{\mathrm{st}}\otimes_{L_0}D_{\mathrm{st},L}(V)\to B_{\mathrm{st}}\otimes V$ is injective.

Upper bound. Let $x_1,\dots,x_m\in D_{\mathrm{pst}}(V)$ be $\mathbb{Q}_l^{\mathrm{ur}}$-linearly independent. Each $x_i$ is fixed by some $G_{L_i}$; take $L$ the compositum, so all $x_i\in D_{\mathrm{st},L}(V)$. Since $L_0\subset\mathbb{Q}_l^{\mathrm{ur}}$, the $x_i$ are $L_0$-independent, so $m\le d$.

If $V|_{G_L}$ is semistable, an $L_0$-basis $y_1,\dots,y_d$ of $D_{\mathrm{st},L}(V)$ is $B_{\mathrm{st}}$-independent in $B_{\mathrm{st}}\otimes V$ by (G-R2). As $\mathbb{Q}_l^{\mathrm{ur}}\subset B_{\mathrm{st}}$ (Fontaine III Lemme 5.1.3(i)), the $y_i$ are $\mathbb{Q}_l^{\mathrm{ur}}$-independent, so the rank is $d$.

Conversely, if the rank is $d$, take a basis $x_1,\dots,x_d$ and $L$ as above. The $x_i$ are $L_0$-independent in $D_{\mathrm{st},L}(V)$, so $\dim_{L_0}D_{\mathrm{st},L}(V)=d$ and $V|_{G_L}$ is semistable (Fontaine III 1.5.1). $\square$

Berger gives $L$; Lemma P gives `IsPst`. The archive's $\mathbb{Q}_l^{\mathrm{ur}}$-module structure on $D_{\mathrm{pst}}$ is multiplication in $B_{\mathrm{st}}$ (`mulV`), as used.

**Normalization.** Admissibility notions only; no Frobenius, twist or HT sign enters. The identification of the archive's `Bst P`, `BdR` with Fontaine's rings is GC-1.10 (internal definitional; see §16 below).

**Status.** `VERIFIED_DERIVED` (fresh). The old evidence (abstract plus a citing paper) is replaced. Confidence: high for the statement, medium-high for the print (author's final version, print not opened).

**Manuscript consequence.** Citation correction: cite Berger 2002, Théorème 0.7 (= Corollaire 5.22), noting that the proof rests on André's theorem (independently Kedlaya, Mebkhout). Add Lemma P or a one-line pointer to Fontaine III 5.6.7 when stating pst in $D_{\mathrm{pst}}$ form.

## 2. `FontaineBcris` (widening of PCVB-E-9, 91 route consumers)

**Imported statement** (`OneSubPhiOntoOfFilZero.lean:18`). For every prime $l$ and every `Core l` datum: `TensorInj ∧ PhiInj ∧ IotaInj ∧ Fund ∧ PhiSubOneOntoFilZero ∧ FundOnto ∧ Regular`. The archive's `of_rest` proves `PhiInj`, `IotaInj` and derives `PhiSubOneOntoFilZero` from `OneSubPhiOnto` (archive) and `FundOnto`. The external content is:

- `TensorInj`: if $x_1,\dots,x_m\in\bar{\mathbb{Q}}_l$ are $\mathbb{Q}_l^{\mathrm{ur}}$-independent and $\sum_i x_i\,\iota(b_i)=0$ in $B_{\mathrm{dR}}$ with $b_i\in B_{\mathrm{cris}}$, then all $b_i=0$.
- `Fund`: $\{b\in B_{\mathrm{cris}}:\varphi b=b,\ \iota b\in\mathrm{Fil}^0B_{\mathrm{dR}}\}=\mathbb{Q}_l$.
- `FundOnto`: every $w\in B_{\mathrm{dR}}$ is $\iota b$ modulo $\mathrm{Fil}^0$ for some $b\in B_{\mathrm{cris}}^{\varphi=1}$.
- `Regular`: if $K/\mathbb{Q}_l$ is finite, $b\in B_{\mathrm{cris}}$ is nonzero and $g(b)\in\mathbb{Q}_l\,b$ for all $g\in G_K$, then $b$ is a unit.

**Sources opened** (numdam scans, read as page images, not OCR):

- Fontaine, Exposé II, Astérisque 223 (1994), **Théorème 5.3.7(iii)**, p. 100: for every $r\in\mathbb{Z}$ the sequence $0\to\mathbb{Q}_p(r)\to\mathrm{Fil}^rB_{\mathrm{cris}}\xrightarrow{p^{-r}\varphi-1}B_{\mathrm{cris}}\to0$ is exact.
- Exposé II **4.1.1** (p. 83): every element of $\mathrm{Fil}^mB_{\mathrm{dR}}$ is $\sum_{n\ge m}a_n\xi^n/n!$ with $a_n\in W_K(R)$; **4.1.3** (pp. 83–84): $B_{\mathrm{cris}}\to K\otimes_{K_0}B_{\mathrm{cris}}\to B_{\mathrm{dR}}$ injective.
- Exposé III **1.4.1** (p. 122): $B$ is $G$-regular if reduced, (G-R2) $\alpha_B(V)$ injective, and (G-R3) every nonzero $b$ with $E b$ stable under $G$ is invertible. **Proposition 5.1.2** (p. 155): (i) $B_{\mathrm{cris}}^G=B_{\mathrm{st}}^G=K_0$; (ii) $B_{\mathrm{cris}}$, $B_{\mathrm{st}}$ are $(\mathbb{Q}_p,G)$-regular. The paragraph before it: for every finite $L\subset\bar K$, $\iota_L:L\otimes_{L_0}B_{\mathrm{st}}\to B_{\mathrm{dR}}$ is injective.

**Deductions.**

1. `Fund` is the kernel statement of 5.3.7(iii) at $r=0$; `PhiSubOneOntoFilZero` is its surjectivity ($\varphi x-x=y$ with $x\in\mathrm{Fil}^0$). The archive's map $\varphi x-x$ is exactly Fontaine's $p^{-0}\varphi-1$.
2. `FundOnto`. Given $w\in B_{\mathrm{dR}}$, pick $n$ with $t^nw\in B_{\mathrm{dR}}^+$. By II 4.1.1 with $K=\mathbb{Q}_p$, $t^nw\equiv\sum_{k<n}a_k\xi^k/k!$ modulo $\mathrm{Fil}^n$ with $a_k\in W(R)[1/p]$, and this finite sum $c$ lies in $B_{\mathrm{cris}}^+$. So $y:=t^{-n}c\in B_{\mathrm{cris}}$ and $w-y\in\mathrm{Fil}^0$. By 5.3.7(iii), $r=0$, choose $x\in\mathrm{Fil}^0B_{\mathrm{cris}}$ with $\varphi x-x=\varphi y-y$. Then $b=y-x$ satisfies $\varphi b=b$ and $w-b\in\mathrm{Fil}^0$.
3. `TensorInj`. All $x_i$ lie in a finite $L/\mathbb{Q}_l$. Since $L_0\subset\mathbb{Q}_l^{\mathrm{ur}}$, they are $L_0$-independent; extend to an $L_0$-basis of $L$. Injectivity of $\iota_L$ restricted to $L\otimes_{L_0}B_{\mathrm{cris}}$ forces $b_i=0$.
4. `Regular` is (G-R3) for $(B_{\mathrm{cris}},G_K)$, Proposition 5.1.2(ii), for each finite $K$. The scalar $x$ in the archive's hypothesis is automatically nonzero.

**Normalization.** $\mathrm{Fil}^rB_{\mathrm{cris}}=B_{\mathrm{cris}}\cap\mathrm{Fil}^rB_{\mathrm{dR}}$; the archive's embedding $\bar{\mathbb{Q}}_l\to B_{\mathrm{dR}}$ is the unique $\theta$-compatible section (`IsSec`), which is Fontaine's; $\mathbb{Q}_l^{\mathrm{ur}}\subset B_{\mathrm{cris}}$ (III Lemme 5.1.3(i)).

**Status.** `VERIFIED_DERIVED`. High confidence.

## 3. PCVB-E-9 core clauses (`DcrisExactStrict`, `CrysSubQuot`, `DdREqDcris`)

Fontaine III, 5.1.7 (p. 157): $\dim_{K_0}D_{\mathrm{st}}(V)\le d$ with equality iff semistable; if $V$ is crystalline, $D_{\mathrm{st}}=D_{\mathrm{cris}}$ and $D_{\mathrm{cris}}(V)_K=D_{\mathrm{dR}}(V)$. Théorème (p. 158): $\underline{\mathrm{Rep}}_{\mathrm{cris}}\subset\underline{\mathrm{Rep}}_{\mathrm{st}}\subset\underline{\mathrm{Rep}}_{\mathrm{dR}}\subset\underline{\mathrm{Rep}}$, each a tannakian subcategory of the next; (iii) for $0\to V'\to V\to V''\to0$ with $V$ crystalline, $0\to D_{\mathrm{cris}}(V')\to D_{\mathrm{cris}}(V)\to D_{\mathrm{cris}}(V'')\to0$ is a short exact sequence in $\underline{MF}_K(\varphi)$.

`CrysSubQuot` is closure under subquotients. `DcrisExactStrict` (assumes $K_0=K$) is (iii), with exactness in $\underline{MF}_K$ meaning exact on every $\mathrm{Fil}^a$ (Fontaine's definition, Exp. III §4, not re-opened). `DdREqDcris` is 5.1.7 plus, for the coefficient field $LL$, restriction of scalars and the splitting of $K\otimes_{\mathbb{Q}_l}LL$ along the embeddings $\tau$. `VERIFIED_DERIVED`, medium-high.

## 4. PCVB-E-6 (`BhattScholzeCrystallineLattices` 60, `BhattScholzeIntegral` 9)

**Imported statement.** For $K/\mathbb{Q}_l$ finite and the prism $(A_{\inf},\ker\theta)$ over $\mathcal{O}_K$: (1) every $G_K$-stable lattice $T$ in a crystalline representation is realised by a prismatic $F$-crystal $E$, meaning there is $j:E(A_{\inf})\to W(C^\flat)\otimes T$, semilinear over $A_{\inf}\to W(C^\flat)$, with the base-change property, $\varphi$-compatible and $G_K$-equivariant; (2) for any two realised $(T,\rho)$, $(T',\rho')$, every $G_K$-map $f:T\to T'$ comes from a unique morphism of $F$-crystals.

**Source.** Bhatt–Scholze, arXiv:2106.14735v2. Abstract: $K$ complete discretely valued of mixed characteristic $(0,p)$ with perfect residue field. **Theorem 1.2**: the étale realization gives an equivalence from prismatic $F$-crystals in vector bundles on $(\mathcal{O}_K)_\Delta$ to $\mathrm{Rep}^{\mathrm{crys}}_{\mathbb{Z}_p}(G_K)$. Definition 1.1 = 4.1 (vector bundle with $\varphi_{\mathcal{E}}:\varphi^*\mathcal{E}[1/\mathcal{I}]\simeq\mathcal{E}[1/\mathcal{I}]$); Definition 2.3 (bounded prisms with $\mathrm{Spf}(A/I)\to X$); Construction 4.8; §5: $T=(M\otimes_{A_{\inf}}W(C^\flat))^{\varphi=1}$ and $M\otimes W(C^\flat)\simeq T\otimes W(C^\flat)$ by Corollary 3.8.

**Deduction.** (1) Essential surjectivity gives $E$ with $T(E)\simeq T$; $j$ is $M\to M\otimes W(C^\flat)\simeq T\otimes W(C^\flat)$, which has the base-change property and is $\varphi$-compatible by construction, and $G_K$-equivariant since $G_K$ acts on $T(E)$ through automorphisms of the prism $(A_{\inf},\ker\theta)$ over $\mathcal{O}_K$, matching `galHom`. (2) If $(T,\rho)$ is realised by $E$, tensoring $0\to\mathbb{Z}_p\to W(C^\flat)\xrightarrow{1-\varphi}W(C^\flat)\to0$ with $T$ (flat middle term) gives $T=(W(C^\flat)\otimes T)^{\varphi=1}\simeq T(E)$ as $G_K$-modules. Full faithfulness of $T_{\mathcal{O}_K}$ gives the unique $u$.

**Conventions not audited.** The archive's `Obj` uses classical $(l,I)$-adic completeness (equivalent to derived completeness for bounded prisms), and its Frobenius is given on each localization $A[1/d]$, $d\in I$, glued by `Φ_nat`, instead of on $\mathcal{E}[1/\mathcal{I}]$. This is a definitional translation (internal), recorded for the integration agent.

**Status.** `VERIFIED_DERIVED`, medium (arXiv version; the journal version in Camb. J. Math. 11 (2023) was not opened).

## 5. Poitou–Tate family (PCVB-D-1 named rows)

**Imported statement** (`PoitouTateDuality`, `ExistsPrimitiveRootPow.lean:13`). $F$ a number field, $l$ prime with $l\ne2$ or $F$ totally complex, $r>0$, $\zeta$ a primitive $l^r$-th root of unity. There is a family of local invariants `inv` with `IsLocalInvariants ζ inv` such that, for every finite set $S$ of finite places containing those above $l$, every finite continuous $\mathbb{Z}/l^r[G_S]$-module $M$: the nine-term sequence with local terms over $v\in S$ is exact, Ш-duality holds in both directions, and $H^n(G_S,M)=0$ for $n\ge3$.

**Source.** Milne, *Arithmetic Duality Theorems*, 2nd ed. (2006), online author version. §4, p. 55: $H^r(K_v,M)$ is Tate cohomology at archimedean $v$. **Theorem I.4.10** (pp. 56–57), $M$ finite of order a unit in $R_{K,S}$, $S\supseteq S_\infty$: (a) Ш¹ and Ш²$(M^D)$ finite with a perfect pairing; (b) the nine-term exact sequence; (c) for $r\ge3$, $H^r(G_S,M)\to\prod_{v\ \mathrm{real}}H^r(K_v,M)$ is bijective.

**Deduction.** The archive's $G_S$ quotients only by inertia at finite places outside $S$ (`NS`, `ValuationApplyLtOneIff.lean:124`), so it is Milne's $G_S$ for $S\cup S_\infty$. At a real place the Tate groups of $\mathbb{Z}/2$ are killed by $2$ and by $l^r$, so they vanish for $l$ odd; complex places contribute nothing. So the archive's local products over finite $v\in S$ equal Milne's $P^i_S$, its Ш equals Milne's, and (c) gives $H^n=0$ for $n\ge3$. The archive's maps `tr0`, `tr1`, `tr2` are sums over $v$ of $j_v$ applied to local cup products; replacing every $j_v$ by the same unit times the canonical invariant, or reversing the cup order (a global sign), does not change kernels or images.

**Split.** The existence of an invariant family satisfying the archive's normalization `IsNormalised` (the class $\kappa_\varpi\cup\chi_{\mathrm{Frob}}$ has invariant $1$) and `ConjCompatible` is a separate obligation, PCVB-D-1/NORM, shared with `TameSymbol`. Exactness above is verified for any family that is a $v$-independent unit times the canonical one; NORM must show the archive's family is of that form.

**Status.** PCVB-D-1/PT `VERIFIED_DERIVED` (medium-high); PCVB-D-1/NORM `SOURCE_NOT_LOCATED`.

## 6. `LocalTateDualityK`, `LocalEulerCharK` (PCVB-E-5)

Milne I, **Corollary 2.3** (p. 28): for $M$ finitely generated with torsion of order prime to $\mathrm{char}\,K$, cup product gives $H^r(G,M^D)\simeq H^{2-r}(G,M)^*$ for $r\ge1$ and $H^0(G,M^D)^\wedge\simeq H^2(G,M)^*$. **Theorem 2.8** (p. 31): $\chi(G,M)=[H^0][H^2]/[H^1]=(R:mR)^{-1}$, $m=\#M$. For $\#M=l^k$, $(\mathcal{O}_K:l^k\mathcal{O}_K)=l^{k[K:\mathbb{Q}_l]}=(\#M)^{[K:\mathbb{Q}_l]}$, which is the archive's formula. $M^D=\mathrm{Hom}(M,\mu_{l^r})$ is the archive's twisted dual via `cycK`. `VERIFIED_DERIVED`.

## 7. `CohDimTwoGlobal`, `CohDimTwoLocal` (new group NSW)

Global: Milne I.4.10(c) with no real places. Local: $G_{K_v}$ has cohomological dimension 2 (Milne I §2, used in the proof of I.3.2; Remark 1.12), and the archive's decomposition group is the absolute Galois group of the henselization, with the same cohomology as $G_{F_v}$. `VERIFIED_DERIVED`, medium (local clause read through text extraction).

## 8. GC-1.12 class-A statements

`IsLAdicOf` (`ExistsUniqueHcharOfFiniteOrder.lean:57`): $\mu(\mathrm{art}\,x)=\iota^{-1}\big(\chi(x)\,\mathrm{infPow}(n,x)^{-1}\big)\,\mathrm{lPow}(n,x)$. Through `IsGlobalArtin`, the restriction to the decomposition group at $w\mid l$ satisfies $\mu\circ\mathrm{Art}_w=\iota^{-1}\xi\cdot\prod_\tau\tau^{\pm n_\tau}$ with $\xi=\chi_w$ smooth.

- `AlgebraicCharacterWD`, `HeckeLAdicParameterAboveAlt`: (LDR) of GC-1.12 gives $\mathrm{WD}=\iota^{-1}\xi\circ\mathrm{Art}_w^{-1}$; the signs of the algebraic exponents do not enter. `VERIFIED_DERIVED`, conditional on GC-1.12 and on `GlobalArtinReciprocity` (not S4).
- de Rham, potentially crystalline, crystalline-if-unramified clauses of `HeckeLAdicCharacterAbove` and `HeckeLAdicCharacterDeRham`: by GC-1.12's reduction $\mu|_{G_w}=\chi'\prod_\tau\lambda_\tau^{-\varepsilon n_\tau}$ with $\chi'$ of finite image on inertia and $\lambda_\tau$ crystalline; tannakian closure (Fontaine III, Théorème p. 158) gives de Rham and potentially crystalline; the (LDR) criterion gives crystalline when $\chi$ is unramified at $w$. `VERIFIED_DERIVED`.
- HT-jump clause (jumps $\{-n(\iota\circ\tau)\}$): split off as GC-1.12/A-HT. Under GC-1.12's $\varepsilon=+1$ the cyclotomic character has $n=-1$, so the archive asserts jump $+1$, while BLGGT give $\varepsilon_l$ Hodge–Tate number $-1$. The two can agree only through the archive's `multE` convention (jumps $=\{i:\mathrm{Fil}^{i+1}\ne\mathrm{Fil}^i\}$) and GC-1.4's dictionary, which this pass did not trace. `SOURCE_NOT_LOCATED`; this is the one place in the S4 family where a sign error could hide.

## 9. FHT rows (recheck)

Fargues, Progr. Math. 262 (2008), ch. II, **Théorème II.1.1** (p. 78): « Soit $G$ un groupe $p$-divisible sur $\mathcal{O}_K$ », $K$ any complete field for a rank-one valuation extending that of $\mathbb{Q}_p$; the integral Hodge–Tate sequence $0\to\omega_G^*\otimes\mathcal{O}_{\hat{\bar K}}(1)\to T_p(G)\otimes\mathcal{O}_{\hat{\bar K}}\to\omega_{G^D}\otimes\mathcal{O}_{\hat{\bar K}}\to0$ has cohomology killed by $p^{1/(p-1)}$. Standing hypothesis « Dans tout l'article on supposera $p\ne2$ ». $\alpha_G(x)=(x^D)^*\,dT/T$. This covers $\mathcal{O}_C$ and gives FHT-odd clause (i).

Scholze–Weinstein, arXiv:1211.6357v2, **Proposition 5.1.6(iii)**: $0\to\mathrm{Lie}\,G\otimes C(1)\to T\otimes C\to(\mathrm{Lie}\,G^\vee\otimes C)^\vee\to0$ is exact; §5 fixes $C$ complete algebraically closed over $\mathbb{Q}_p$ without $p\ne2$ (the $p\ne2$ conditions are local to §4.2). This is the external input for clause (ii) at every $p$, including $p=2$. The integral bridge and clause (i) at $p=2$ with $\kappa=4$ are internal derivations in the R-2 report, not external citations.

FHT-odd: `VERIFIED_DERIVED` (fresh, medium-high). FHT-2 / R-2 / GC-6: `VERIFIED_DERIVED` retained, external part re-opened (medium). The manuscript must not cite Fargues for $p=2$.

## 10. GC-1.10 (prerequisite of §1)

The external half of GC-1.10 (Fontaine's definitions) is now opened: II 4.1.3; III 1.4.1, 1.5.1, 3.7, 5.1.2, 5.1.4, 5.1.7, 5.6.1, 5.6.4, 5.6.7. With Lemma P it matches the archive's `IsDR`, `IsSst`, `IsPst`. The internal half (archive constructions equal Fontaine's rings) is unchanged. Status retained `VERIFIED_DERIVED`, now with opened source locations.


## 11. Remaining assigned rows

Each of these has a candidate primary source, but none was opened and compared in this pass. They are `SOURCE_NOT_LOCATED` in the strict sense of the prompt (no acceptable source has been compared), except PCVB-D-3.

### PCVB-E-9c

- Imported statement: LitFont; DDExact.
- Candidate primary source: candidates: Wach, Bull. SMF 124 (1996); Berger, Compositio 140 (2004).
- Location: not opened.
- What the comparison must establish: archive's FontCore / LocWach interface not compared.
- Normalization: none.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: structure of the archive's Wach data.

### PCVB-D-1/TQ

- Imported statement: GlobalTheory.Published.TameQuotient.
- Candidate primary source: candidates: NSW Theorem 7.5.3 (structure of the tame Galois group); Serre, Corps locaux IV.
- Location: not opened.
- What the comparison must establish: The universal-property clause is a written deduction from the presentation of D/ker as Z_l(1) semidirect Zhat with phi gamma phi^{-1} = gamma^{Nv} (written in the report); only the presentation theorem itself is unlocated..
- Normalization: arithmetic Frobenius acts on tame inertia by the Nv-th power; checked by hand.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: none.

### PCVB-D-1/rest

- Imported statement: x1: h^2 + h^0 + 2d <= h^1; global Euler characteristic, Greenberg-Wiles, cardinality forms.
- Candidate primary source: candidates: Milne ADT I.5.1 (global Euler characteristic), Wiles, Ann. of Math. 141 (1995) Prop. 1.6, DDT Thm 2.19.
- Location: not opened.
- What the comparison must establish: archive statements not extracted.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: none.

### PrismaticDieudonne

- Imported statement: GlobalTheory.Published.PrismaticDieudonneHodge.
- Candidate primary source: candidates: Anschütz-Le Bras, Forum Math. Pi 11 (2023); Scholze-Weinstein, Camb. J. Math. 1 (2013) §5; BMS, Publ. IHES 128 (2018) §14.
- Location: not opened.
- What the comparison must establish: the statement is a contravariant Dieudonné functor on p-divisible groups over O_C to A_inf-modules with phi, the theta-specialisation r with kernel xi, the Hodge filtration omega_G -> D -> Lie(G^dual), normalizations on Q_p/Z_p and mu_{p^infty}, and full faithfulness on Hom(Q_p/Z_p, mu_{p^infty}).
- Normalization: phi versus phi^{-1}, xi versus phi(xi), contravariant versus covariant must be matched.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-E-4

- Imported statement: BlochKato.RationalDuality; BlochKato.IntegralDuality; BlochKato.DimFormula; H^1_f, exp*, exponent_le.
- Candidate primary source: Bloch-Kato, in The Grothendieck Festschrift I (1990) 333-400, Prop. 3.8, Cor. 3.8.4 (candidates).
- Location: not opened (not accessible in this pass).
- What the comparison must establish: n/a.
- Normalization: H^1_f local conditions and the duality pairing.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### BerthelotOgus

- Imported statement: CrystallineSmoothLift; CrystallineDeRham.
- Candidate primary source: Berthelot-Ogus, Notes on Crystalline Cohomology (1978), Thm 7.? (candidate).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-E-1

- Imported statement: Tate 1967 inputs: m kills H^1(H_K, O_C); Ax-Sen-Tate; normalized trace decomposition.
- Candidate primary source: Tate, p-divisible groups, Driebergen 1966 (Springer 1967) §3 (candidate).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: explicit constants 1 and max(1,.) must match Tate's estimates.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-E-2

- Imported statement: Hodge-Tate decomposition of de Rham reps; gr^i B_dR^+ = C_p(i) integrally.
- Candidate primary source: Fontaine II §1.5 (B_dR^+ a complete DVR with residue field C); Sen 1980.
- Location: rational statement visible in Fontaine II 1.5.5; the 'integral' clause not located.
- What the comparison must establish: n/a.
- Normalization: what 'integrally' means in the archive statement was not extracted.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-E-3

- Imported statement: TateFilteredInvariants; fontCore (Step A of Theorem TB(a)).
- Candidate primary source: Tate 1967 Thm 2; Fontaine III.
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-E-7

- Imported statement: Wach lattices; specialization at zeta_{p^n}-1; sandwich q^{-(M0+h0)}; LevelMapHodgeFiltration.
- Candidate primary source: Wach, Bull. SMF 124 (1996) 375-400; Berger, Compositio 140 (2004) 1473-1498.
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-E-8

- Imported statement: Herr complex, class formula, HerrClassNaturalExtension, adm16, adm17, F2.
- Candidate primary source: Herr, Bull. SMF 126 (1998) 563-600; Benois, Duke 104 (2000); Berger, Doc. Math. Extra Vol. Kato (2003).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-E-10

- Imported statement: Wach module as value of the prismatic F-crystal.
- Candidate primary source: Abhinandan (2023); Du-Liu-Moon-Shimizu (2022).
- Location: not opened; check whether a published version exists.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-V8

- Imported statement: Wach and Berger clauses p3, p4, p5, p9, p10, SATcore, F1, F2, Delta-invariant forms.
- Candidate primary source: Wach 1996; Berger 2004 (Limites de représentations cristallines).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-D-2

- Imported statement: Mazur's presentation lemma (obs_pres).
- Candidate primary source: Mazur, Deforming Galois representations, MSRI Publ. 16 (1989) §1.6 (candidate).
- Location: not opened.
- What the comparison must establish: a written proof from complete local algebra would also close it.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-D-3

- Imported statement: Det.matFg, Det.finSub.
- Candidate primary source: GC-3.2 (written proof; Matsumura Thm 8.4).
- Location: Row0b_Patching_Closure.md §7.1-7.2.
- What the comparison must establish: same obligation as GC-3.2, which carries a written proof whose only input is topological Nakayama.
- Normalization: n/a.
- Status: `NOT_EXTERNAL_OBLIGATION`.
- Manuscript consequence: none.

### PCVB-D-8

- Imported statement: residually multiplicity-free Cayley-Hamilton algebra.
- Candidate primary source: Bellaïche-Chenevier, Astérisque 324 (2009) ch. 1 (candidate).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-D-9

- Imported statement: pmodEx (Taylor-Wiles-Kisin patching).
- Candidate primary source: Taylor-Wiles 1995; Kisin, Ann. of Math. 170 (2009).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-D-11 (= V15)

- Imported statement: P1core: Thorne's localized R = T at nice points, n = 3, 4.
- Candidate primary source: Thorne, J. Inst. Math. Jussieu 11 (2012) and later (candidates).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-D-12 (= V4)

- Imported statement: Kato's theorem in the range used, with exists_admissible_hecke_projection_nonvanishing.
- Candidate primary source: Kato, Astérisque 295 (2004); Rubin, Euler Systems (2000).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-D-13

- Imported statement: AdjointLiftingTheorem.
- Candidate primary source: Allen, Duke 165 (2016); Newton-Thorne, Publ. IHES 134 (2021).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-D-15

- Imported statement: exponent l^{c(2e)}, c(m) = m(m+5)/2.
- Candidate primary source: Soulé, Invent. Math. 55 (1979); Dwyer-Friedlander, Trans. AMS 292 (1985).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-D-16

- Imported statement: Kolyvagin system of Gauss sums.
- Candidate primary source: Rubin, Invent. Math. 103 (1991); Mazur-Rubin, Kolyvagin systems, Mem. AMS 799 (2004).
- Location: not opened.
- What the comparison must establish: n/a.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

### PCVB-Fcov-4

- Imported statement: inputs of familyExistsPos_holds, trivFlagOnHodge_of_fargues, exists_sandwich_of_hodge_tate_free.
- Candidate primary source: Fargues part: see FHT-odd; Zarhin's trick: transfer to S5.
- Location: n/a.
- What the comparison must establish: Fargues part is absorbed by FHT-odd/FHT-2; the residual is Zarhin's trick.
- Normalization: n/a.
- Status: `SOURCE_NOT_LOCATED`.
- Manuscript consequence: n/a.

## T. Transfer recommendations

| Row | To | Reason |
|---|---|---|
| PCVB-E-11 | S6 | lifting-the-exponent, Legendre, Kummer, Weierstrass preparation: elementary number theory |
| PCVB-E-12 | S3 | characters with prescribed local components: class field theory |
| PCVB-E-13 | S5 | CM theory of the Weber function |
| PCVB-E-14 | S3 | local Langlands, Bernstein-Zelevinsky, Moy-Prasad |
| PCVB-D-4 | S6 | Krull height theorem, Nakayama, prime avoidance |
| PCVB-D-5 | S6 | Grothendieck connectedness (SGA 2 XIII) |
| PCVB-D-14 | S6 | Serre multiplicities (Algèbre locale) |
| PCVB-D-10 | S2 | Hida theory for definite unitary groups |
| PCVB-D-17 | S6 | Ferrero-Washington |
| PCVB-D-18 | S2 | Arthur-Clozel base change, automorphic induction |
| PCVB-D-19 | S3 | Galois representations of RACSDC representations, purity |
| PCVB-D-20 | S6 | Herbrand-type triviality from Bernoulli numbers |
| PCVB-Fcov-4 (Zarhin's trick) | S5 | abelian varieties |

## Summary by status

| Row | Proposed status | Confidence |
|---|---|---|
| GC-1.7/Berger | VERIFIED_DERIVED | high (statement); medium-high (print not opened, author final version used) |
| PCVB-E-9/FontaineBcris | VERIFIED_DERIVED | high |
| PCVB-E-9 | VERIFIED_DERIVED | medium-high |
| PCVB-E-9c | SOURCE_NOT_LOCATED | n/a |
| PCVB-E-6 | VERIFIED_DERIVED | medium |
| PCVB-D-1/PT | VERIFIED_DERIVED | medium-high |
| PCVB-D-1/NORM | SOURCE_NOT_LOCATED | n/a |
| PCVB-D-1/TQ | SOURCE_NOT_LOCATED | n/a |
| NSW/CohDim | VERIFIED_DERIVED | medium (local clause read through text extraction) |
| PCVB-D-1/rest | SOURCE_NOT_LOCATED | n/a |
| PCVB-E-5 | VERIFIED_DERIVED | medium-high |
| GC-1.12/A-WD | VERIFIED_DERIVED | medium-high |
| GC-1.12/A-dR | VERIFIED_DERIVED | medium-high |
| GC-1.12/A-HT | SOURCE_NOT_LOCATED | n/a |
| PrismaticDieudonne | SOURCE_NOT_LOCATED | n/a |
| PCVB-E-4 | SOURCE_NOT_LOCATED | n/a |
| BerthelotOgus | SOURCE_NOT_LOCATED | n/a |
| PCVB-E-1 | SOURCE_NOT_LOCATED | n/a |
| PCVB-E-2 | SOURCE_NOT_LOCATED | n/a |
| PCVB-E-3 | SOURCE_NOT_LOCATED | n/a |
| PCVB-E-7 | SOURCE_NOT_LOCATED | n/a |
| PCVB-E-8 | SOURCE_NOT_LOCATED | n/a |
| PCVB-E-10 | SOURCE_NOT_LOCATED | n/a |
| PCVB-V8 | SOURCE_NOT_LOCATED | n/a |
| PCVB-D-2 | SOURCE_NOT_LOCATED | n/a |
| PCVB-D-3 | NOT_EXTERNAL_OBLIGATION | high |
| PCVB-D-8 | SOURCE_NOT_LOCATED | n/a |
| PCVB-D-9 | SOURCE_NOT_LOCATED | n/a |
| PCVB-D-11 (= V15) | SOURCE_NOT_LOCATED | n/a |
| PCVB-D-12 (= V4) | SOURCE_NOT_LOCATED | n/a |
| PCVB-D-13 | SOURCE_NOT_LOCATED | n/a |
| PCVB-D-15 | SOURCE_NOT_LOCATED | n/a |
| PCVB-D-16 | SOURCE_NOT_LOCATED | n/a |
| PCVB-Fcov-4 | SOURCE_NOT_LOCATED | n/a |
| FHT-odd | VERIFIED_DERIVED | medium-high |
| FHT-2 / R-2 / GC-6 | VERIFIED_DERIVED | medium |
| GC-1.10 | VERIFIED_DERIVED | medium-high |

| Status | Count |
|---|---|
| VERIFIED_EXACT | 0 |
| VERIFIED_DERIVED | 12 |
| MISMATCH_REPAIRABLE | 0 |
| MISMATCH_SERIOUS | 0 |
| SOURCE_NOT_LOCATED | 24 |
| NOT_EXTERNAL_OBLIGATION | 1 |

- Total assigned obligations: 37 (plus 13 transfers, not audited)
- VERIFIED_EXACT: 0
- VERIFIED_DERIVED: 12
- MISMATCH_REPAIRABLE: 0
- MISMATCH_SERIOUS: 0
- SOURCE_NOT_LOCATED: 24
- NOT_EXTERNAL_OBLIGATION: 1
- Unresolved blocker count: 24

## Final self-audit

1. Every assigned row appears in `Proposed_Ledger_Updates.tsv` (checked by script: same row_id list).
2. Every VERIFIED row has a theorem location: Berger Thm 0.7 / Cor 5.22; Fontaine II 5.3.7(iii), 4.1.1, 4.1.3; III 1.4.1, 5.1.2, 5.1.7, Théorème p. 158; BS Thm 1.2; Milne I.2.3, I.2.8, I.4.10; Fargues II.1.1; SW 5.1.6(iii).
3. Every VERIFIED_DERIVED row has its deduction in §§1–10.
4. Convention-sensitive rows have explicit checks: admissibility notions (§1), filtration and section conventions (§2), prism completeness and Frobenius localization (§4), archimedean terms, cup order and invariant normalization (§5), Lubin–Tate exponent signs (§8), $p=2$ (§9). Two convention questions are left open and are blockers: PCVB-D-1/NORM and GC-1.12/A-HT.
5. No proposed status rests on an abstract or a citing paper. Berger's old abstract-based evidence is replaced.
6. Every blocker is in `Blockers.md`.
7. The global ledger, the manuscript and other agents' directories were not edited.
8. Transfers are listed in §T and in `Assigned_Rows.tsv` with priority `transfer`.
