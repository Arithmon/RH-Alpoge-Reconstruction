# Source-fidelity audit, family S6 (analytic number theory, classical monographs, combinatorial inputs)

Date: 23 November 2026. Assignment base: `Final_External_Source_Fidelity/External_Theorem_Ledger.tsv` (180 rows) and `Published_Reconciliation.tsv` (311 declarations). Statements were read in the current manuscript (`Manuscript/sec2_criterion.tex`, `sec4_point.tex`, `sec5_auxiliary.tex`, `sec10_chaindiv.tex`) and, where the ledger names a Lean declaration, in the Lean source. The global ledger was not edited.

## 0. Method and access

A row is VERIFIED only if the page carrying the theorem was looked at directly. Pages were read as page images from the Göttingen digitization centre (GDZ: Gallagher 1970, Montgomery 1969, Tschebotareff 1926, Deuring 1935, Landau 1918), from scans of Rosser and Schoenfeld 1962 (pp. 69, 70, 71), and from the publisher's full text (Radford 1979). Monographs behind paywalls (Davenport, Iwaniec and Kowalski, Montgomery's *Topics*, Andrews, Serre) were not opened, and every row that rests on them is `SOURCE_NOT_LOCATED` with the location that a reader with library access should check. In those rows "identified, not opened" means the expected location is known from the manuscript or from the literature, not that it was confirmed.

The human manuscript, not the Lean archive, defines the obligations. Its analytic imports are the statements (C1) to (C9) of Section 5, the classical facts listed in Section 2, Rosser and Schoenfeld in Section 4, Linnik in Section 5, and the $q$-Vandermonde identity in Section 10. Lean-only bundles are mapped onto these (row S6-03).

## 1. Rows

### S6-01. (C7), primes in progressions of large modulus (PCVB-V1, PCVB-AF-2). MISMATCH_REPAIRABLE

**Imported statement.** (C7) of Section 5. For $8\mid M$ and $X\ge2$ with $C_0\log M\log(\log M+2)\le\log X$ and $(b,M)=1$,
$$\lvert\pi(X;M,b)-\mathfrak m(X;M,b)\rvert\le A_0'\big(e^{-c_6\log X/\log M}+e^{-\sqrt{c_6\log X}}\big)\,\mathfrak m(X;M,b),$$
with $\mathfrak m=(\operatorname{li}X-\chi_1(b)\operatorname{li}X^{\beta_1})/\varphi(M)$ for a chosen real pair with $1-1/(8\log M)<\beta_1<1$, and $\mathfrak m=\operatorname{li}X/\varphi(M)$ when there is none.

**Source opened.** Gallagher, Invent. Math. 11 (1970) 329–339. Page 330, display (5) with range (6): assuming there is no Siegel zero,
$$\sum_{1<q\le Q}\ \sideset{}{^*}\sum_{\chi}\Big\lvert\sum_{x<p\le x+h}\chi(p)\log p\Big\rvert\ll h\exp\Big(-a\frac{\log x}{\log Q}\Big),\qquad x/Q\le h\le x,\quad \exp(\log^{1/2}x)\le Q\le x^{b},$$
and the text says that with a Siegel zero one term on the left is modified and the bound is reduced. Page 338 (end of the proof, display (30) and what follows) gives the exceptional case explicitly. The right side becomes $\ll h(\delta\log Q)^2\exp(-a\log x/\log Q)$ with $\delta=1-\beta_1$, by (28) of the paper. The page carrying the formal statement of Theorem 7 (pp. 336–337) was not transcribed in this pass, so the precise modification of the exceptional term is taken from the proof and not from the statement.

**Comparison.** Gallagher's theorem is a mean over all primitive characters of conductor $1<q\le Q$ of short-interval prime sums. The manuscript paraphrases it as "the sum of $\log p$ over $p\le X$ in a class modulo $q$ with relative error $O(e^{-c\log X/\log R})$". Gallagher does not state that form. The single-class form follows by the deduction below.

**Deduction.** Put $Q=\max(M,\exp(\sqrt{\log X}))$. The hypothesis $C_0\log M\log(\log M+2)\le\log X$ gives $M\le X^{b}$ for $C_0$ large, so $Q$ lies in range (6), and $h=X$ satisfies $X/Q\le h\le X$. By orthogonality
$$\vartheta(X;M,b)=\frac1{\varphi(M)}\sum_{\chi\bmod M}\bar\chi(b)\vartheta(X,\chi).$$
Each $\chi$ is induced by a primitive $\chi^\ast$ of conductor $q\mid M$, $q\le Q$, and $\lvert\vartheta(X,\chi)-\vartheta(X,\chi^\ast)\rvert\le\sum_{p\mid M}\log p\le\log M$. Distinct $\chi$ give distinct $\chi^\ast$. The principal character gives $\vartheta(X)=X+O(Xe^{-c\sqrt{\log X}})$ (the prime number theorem with error, for example Rosser and Schoenfeld, Theorem 11). Gallagher's bound summed over the nonprincipal $\chi^\ast$ gives
$$\Big\lvert\vartheta(X;M,b)-\frac{X-\chi_1(b)X^{\beta_1}/\beta_1}{\varphi(M)}\Big\rvert\ll\frac{X}{\varphi(M)}\Big(e^{-c\sqrt{\log X}}+(\delta\log Q)^{2\epsilon}e^{-a\log X/\log Q}\Big)+\log M ,$$
with $\epsilon=1$ in the exceptional case and $\epsilon=0$ otherwise. Since $\log Q\le\log M+\sqrt{\log X}$, $e^{-a\log X/\log Q}\le e^{-(a/2)\log X/\log M}+e^{-(a/2)\sqrt{\log X}}$. In the exceptional case $\delta\le c/\log Q$, so $(\delta\log Q)^2\le c\,\delta\log Q\le c\,\delta\log X$, while the main term $X(1-X^{\beta_1-1}/\beta_1)\gg X\min(1,\delta\log X)$ when $\chi_1(b)=1$. The error is therefore relative to the main term. Partial summation from $\vartheta$ to $\pi$ and the comparison of exceptional ranges ($c/\log Q$ in Gallagher, $1/(8\log M)$ in (C7)) are as written in the manuscript after (C7).

**Normalizations.** Gallagher's $N_\chi$ and sums over primitive characters agree with the manuscript. Gallagher's exceptional zero is defined relative to $Q$, the manuscript's relative to $M$. A zero in one range and not the other contributes $O(X^{\beta_1-1})$ relative to the main term, with $\beta_1\le1-c/\log Q$, which is $O(e^{-c\log X/\log Q})$. That remark in the manuscript is correct.

**Manuscript consequence.** Citation correction plus insertion of the orthogonality deduction. Remaining blocker: transcribe the statement of Theorem 7 (pp. 336–337) and confirm the form of the modified exceptional term.

### S6-02. (C9), prime ideal theorem for ray classes of $\mathbb Q(\sqrt{-d})$ (PCVB-V2, PCVB-AF-4). SOURCE_NOT_LOCATED

No source with the stated uniformity was located. Lagarias and Odlyzko's effective Chebotarev theorem needs $\log X\gg n_L(\log d_L)^2$ for the ray class field $L$, which is far outside the range used. The manuscript uses (C9) only with $h=1$, $\log(4dM^2)\le10(\log X)^{2/5}$ and needs $X^{9/10}$ primes in $(X,2X]$. A de la Vallée Poussin zero-free region for the Hecke $L$-functions of the ray class characters of $\mathbb Q(\sqrt{-d})$ modulo $M$, together with a Page-type statement for at most one real exceptional character, suffices in that range. Candidate sources to open are Fogels (Acta Arith. 7, 1961/62), Weiss (J. reine angew. Math. 338, 1983) and Thorner and Zaman (Algebra Number Theory 11, 2017). Recommendation: weaken (C9) in the manuscript to what is used and cite a source in that weaker form.

### S6-03. Lean inputs of `hostEx_of_zeroFreeRegion` (PCVB-V17, PCVB-AF-7). NOT_EXTERNAL_OBLIGATION

The human manuscript does not import these Lean propositions. Its analytic obligations are (C1) to (C9). The correspondence is `ExplZeta`, `ExplChi`, `LogDerOne`, `ZeroCount` to (C4), `PageThm` to (C3), `TZRat` to (C7) and (C8), `QuadraticHeckeZeroEstimates` to (C9), and `Jutila` to (C5). One flag: Lean `Jutila` has exponent $(2+\varepsilon)(1-\alpha)$ on $\frac45\le\alpha\le1$. Montgomery's Theorem 1 gives $2(1-\sigma)/\sigma$, which exceeds $2+\varepsilon$ near $\sigma=\frac45$, so the Lean statement is stronger than the source used for (C5) and would need Jutila's 1977 theorem. The human route uses the weaker (C5), so this does not affect the manuscript.

### S6-04. (C2), prime number theorem for primitive characters (PCVB-V18, PCVB-AF-8). SOURCE_NOT_LOCATED

Cited as Iwaniec and Kowalski Theorem 5.27 and Davenport Chapter 20. Neither was opened. Convention flag for whoever opens Iwaniec and Kowalski: the manuscript's error is $u(\log N)^4\exp(-c_1\log u/(\sqrt{\log u}+\log N))$, with the $\beta$-term present only for a real zero $\beta>1-c_1/\log N$. Check whether Theorem 5.27 has a factor $\sqrt q$ or a power of $\log(qx)$ in place of $(\log N)^4$. Either variant would still be enough for the uses in Section 5, since there $\log N\le\lambda$ and $\log u\ge\lambda^2$, but the stated form must then be corrected.

### S6-05. (C1), Chebyshev (part of PCVB-AF-1). VERIFIED_DERIVED

Rosser and Schoenfeld, Illinois J. Math. 6 (1962). Theorem 12, (3.35), p. 71: $\psi(x)<1.03883\,x$ for $x>0$. Corollary 1, (3.6), p. 69: $\pi(x)<1.25506\,x/\log x$ for $x>1$. With $\Theta=\psi$, (C1) holds with $c_0=1.26$ for $u>1$, and trivially at $u=1$. Manuscript: cite Rosser and Schoenfeld next to Chebyshev 1852.

### S6-06. (C3), Page. SOURCE_NOT_LOCATED
Page, Proc. London Math. Soc. (2) 39 (1935), and Davenport Chapter 14, were not opened.

### S6-07. (C4), zeros and the explicit formula. SOURCE_NOT_LOCATED
Davenport Chapters 16 and 19 were not opened. The error term $u\log^2(Nu)/T+u^{1/4}\log u$, the splitting off of $\beta_1$ and of $1-\beta_1$, and the treatment of zeros near $0$ for odd $\chi$ must be compared with Davenport's form.

### S6-08. (C5), density theorem. VERIFIED_DERIVED

Montgomery, *Zeros of L-functions*, Invent. Math. 8 (1969) 346–354, Theorem 1, display (5), p. 346: for $Q\ge1$, $T\ge2$, $\frac45\le\sigma\le1$,
$$\sum_{q\le Q}\ \sideset{}{^*}\sum_\chi N_\chi(\sigma,T)\ll(Q^2T)^{2(1-\sigma)/\sigma}(\log QT)^{13},$$
where $N_\chi(\sigma,T)$ counts zeros with $\operatorname{Re}\rho\ge\sigma$ and $\lvert\operatorname{Im}\rho\rvert\le T$, and $\sum^\ast$ runs over primitive characters modulo $q$. For $\sigma\ge\frac45$, $2/\sigma\le\frac52$, and $Q^2T\ge1$, so the bound is at most $(Q^2T)^{5(1-\sigma)/2}$. For $Q,T\ge2$, $\log QT\ge\log4>1$, so $\log^{13}\le\log^{14}$. This is (C5). Manuscript: cite this paper. The *Topics* Theorem 12.2 location was not opened.

### S6-09. (C6), primes $\equiv3\pmod8$. SOURCE_NOT_LOCATED
Davenport Chapter 20 was not opened. (C6) follows from (C7) with $M=8$. A real zero modulo $8$, if any, is a fixed $\beta<1$, so $\pi(U;8,3)=\frac14\operatorname{li}U\,(1+o(1))$, and the count over $\sqrt U<q\le U$ exceeds $U/(5\log U)$ for large $U$. The row closes when S6-01 closes.

### S6-10. (C8), $\beta\le1-c_7/(M^{1/2}\log^2M)$. SOURCE_NOT_LOCATED
Davenport Chapter 14 was not opened. A local proof is short. The class number formula gives $L(1,\chi)\gg M^{-1/2}$ for real nonprincipal $\chi$ (from $h\ge1$, and $\log\varepsilon\ge\log\frac{1+\sqrt5}2$ in the real case). Next, $\lvert L'(\sigma,\chi)\rvert\ll\log^2M$ for $1-1/\log M\le\sigma\le1$, by partial summation. The mean value theorem then gives $1-\beta\gg M^{-1/2}\log^{-2}M$. The class number formula itself still needs a citation (Dirichlet 1839, or Davenport Chapter 6).

### S6-11. Classical facts of Section 2 and Section 4(ii). SOURCE_NOT_LOCATED (split recommended)

- Chebyshev: S6-05.
- Mertens, $\sum_{n\le x}\Lambda(n)/n=\log x+O(1)$, from Rosser and Schoenfeld Theorem 6 (3.21) and Corollary (3.24), p. 70. In detail, $\log x+E-1/(2\log x)<\sum_{p\le x}\log p/p<\log x$ with $E=-1.33258\ldots$, and prime powers add $\sum_p\log p/(p(p-1))\le0.7554$ (computed, see S6-21). **Verified derived.**
- $\zeta(\sigma)\ne0$ on $(0,1)$: $(1-2^{1-\sigma})\zeta(\sigma)=\sum_{n\ge1}(-1)^{n-1}n^{-\sigma}>0$. Elementary.
- $L(1,\chi)\ne0$: S6-17. **Verified derived.**
- $\zeta(1+it)\ne0$ and $L(1+it,\chi)\ne0$ for $t\ne0$, and boundedness of $\sum_{n\le x}\Lambda(n)\chi(n)/n$: not opened (Landau, *Handbuch* I, or Davenport). The second also follows from the last clause of (C2).

### S6-12. Landau's criterion, Section 2. NOT_EXTERNAL_OBLIGATION
Section 2 proves its own quantitative criterion, and Landau (Math. Ann. 61, 1905) is cited for credit. The proof was not re-read line by line in this pass.

### S6-13. Linnik (PCVB-AF-3). SOURCE_NOT_LOCATED
mathnet.ru did not respond. The manuscript uses only the existence of $A_L$. This is not derivable from (C7), because (C7) requires $\log X\ge C_0\log M\log(\log M+2)$, which is not a power of $M$.

### S6-14. Behrend (PCVB-AF-5). NOT_EXTERNAL_OBLIGATION
Proposition `behrend` is proved in Section 5. I read the proof. The digit map is injective because $\lvert c_\nu\rvert<B$, a line meets a sphere in at most two points, pigeonholing on $\sum v_\nu^2$ gives $\lvert V\rvert\ge g^{D-2}/D$, and the exponent bookkeeping is consistent. Behrend's paper is cited for credit only.

### S6-15. $\psi-\vartheta\ll\sqrt X$ and Dirichlet's theorem (PCVB-AF-6). VERIFIED_DERIVED
Rosser and Schoenfeld Theorem 13, (3.36), p. 71: $\psi(x)-\vartheta(x)<1.42620\,x^{1/2}$ for $x>0$ (exact). Dirichlet's theorem: apply Chebotarev (S6-23) to $\mathbb Q(\zeta_M)/\mathbb Q$. The Frobenius of $p\nmid M$ is $\zeta\mapsto\zeta^p$, so each class $a$ modulo $M$ has density $1/\varphi(M)>0$.

### S6-16. $\int_1^\infty(\psi(u)-u)u^{-2}\,du=-1-\gamma$ (PCVB-AF-9). VERIFIED_DERIVED

For $\operatorname{Re}s>1$, partial summation gives $-\zeta'(s)/\zeta(s)=s\int_1^\infty\psi(u)u^{-s-1}du$, so
$$-\frac{\zeta'}{\zeta}(s)-\frac s{s-1}=s\int_1^\infty(\psi(u)-u)u^{-s-1}\,du .$$
Euler and Maclaurin give $\zeta(s)=\frac1{s-1}+\gamma+O(s-1)$, where $\gamma=\lim_{s\to1}\sum_n\int_n^{n+1}(n^{-s}-u^{-s})\,du$ is Euler's constant. Hence $-\zeta'/\zeta(s)=\frac1{s-1}-\gamma+O(s-1)$, and the left side tends to $-\gamma-1$ as $s\to1^+$. Rosser and Schoenfeld Theorem 11, (3.33)–(3.34), p. 71, gives $\lvert\psi(u)-u\rvert\le u\,\varepsilon(u)$ with $\varepsilon(u)=(\log u)^{1/2}\exp(-\sqrt{\log u/R})$ for $u\ge2$, and $\int_2^\infty\varepsilon(u)u^{-1}du=\int_{\log2}^\infty t^{1/2}e^{-\sqrt{t/R}}dt<\infty$. Dominated convergence on the right side gives the identity.

### S6-17. $L(1,\chi)\ne0$ and continuity (PCVB-AF-10). VERIFIED_DERIVED

Let $\chi$ be nonprincipal modulo $q$. Its partial sums are bounded, so $L(s,\chi)$ is analytic on $\operatorname{Re}s>0$, which gives continuity. Suppose $L(1,\chi)=0$ with order $m\ge1$. Then as $s\to1^+$,
$$\log L(s,\chi)=\sum_p\chi(p)p^{-s}+O(1)=m\log(s-1)+O(1).$$
Chebotarev's theorem for $\mathbb Q(\zeta_q)/\mathbb Q$ (Tschebotareff 1926, in the form stated by Deuring, Math. Ann. 110, p. 414) gives $\sum_{p\equiv a}p^{-s}=\frac1{\varphi(q)}\log\frac1{s-1}+o(\log\frac1{s-1})$ for each $a$ prime to $q$. Hence $\sum_p\chi(p)p^{-s}=o(\log\frac1{s-1})$ because $\sum_a\chi(a)=0$. That contradicts $m\ge1$. A secondary location is Landau, *Handbuch* I, §§105–106, pp. 424–427, read only as OCR text.

### S6-18, S6-20, S6-33. Elementary facts with local proofs supplied. SOURCE_NOT_LOCATED

*Characters (S6-18).* $(\mathbb Z/N)^\times\cong\prod_{p^k\Vert N}(\mathbb Z/p^k)^\times$, so every character factors uniquely as a product of characters of prime-power moduli. A character modulo $N$ is induced from a unique primitive character, whose conductor is the least $f\mid N$ through which it factors. For coprime conductors $f_1,f_2$ the product of primitive characters is primitive of conductor $f_1f_2$, because by CRT its restriction to the $p$-part detects each local conductor. $(\mathbb Z/p)^\times$ is cyclic of even order for odd $p$, so it has exactly one character of order $2$, the Legendre symbol.

*Gauss sums (S6-20).* For an odd prime $p$ put $g=\sum_{a\bmod p}(\frac ap)\zeta_p^a\in\mathbb Q(\zeta_p)$. Then $g^2=(\frac{-1}p)p$, so $g=\pm\sqrt{-p}$ when $p\equiv3\pmod4$. For $\sigma_b(\zeta_p)=\zeta_p^b$, $\sigma_b(g)=\sum_a(\frac ap)\zeta_p^{ab}=(\frac bp)g$.

*$q$-Vandermonde (S6-33).* Let $V=A\oplus B$ over $\mathbb F_Q$ with $\dim A=a$ and $\dim B=b$, and let $\pi_A$ be the projection with kernel $B$. An $i$-dimensional $W\subset V$ with $\dim(W\cap B)=l$ is determined by $W\cap B$ ($\binom bl_Q$ choices), by $\pi_A(W)$ of dimension $i-l$ ($\binom a{i-l}_Q$ choices), and by a linear map $\pi_A(W)\to B/(W\cap B)$ ($Q^{(i-l)(b-l)}$ choices). Summing over $l$ gives $\binom{a+b}i_Q=\sum_lQ^{(i-l)(b-l)}\binom bl_Q\binom a{i-l}_Q$, the identity used in Section 10. It was also checked symbolically for all $a,b\le6$. Andrews (3.3.10) was not opened.

### S6-19. Quadratic reciprocity with supplements. SOURCE_NOT_LOCATED
Not opened. The manuscript should state the Kronecker symbol conventions at $2$ and at $-1$ where it uses them.

### S6-21. $\sum_{p\le B}\log p/(p-1)$ (PCVB-Fcov-6). VERIFIED_DERIVED
$\sum_{p\le B}\frac{\log p}{p-1}=\sum_{p\le B}\frac{\log p}p+\sum_{p\le B}\frac{\log p}{p(p-1)}$. The first sum is $<\log B$ for $B>1$ by Rosser and Schoenfeld (3.24), p. 70. The second is at most $\sum_{p<10^6}\frac{\log p}{p(p-1)}+\sum_{n>10^6}\frac{\log n}{n(n-1)}\le0.755366+3\cdot10^{-5}$ (computed in double precision). Hence the sum is $<\log B+0.7554$, which implies both recorded forms, $\log B+2.2$ and $\log B+3.4$.

### S6-22. Louboutin residue bound (PCVB-C-14). SOURCE_NOT_LOCATED
Not opened. If Louboutin's bound has the expected form $\operatorname{res}_{s=1}\zeta_K\le\big(e\log d_K/(2(n-1))\big)^{n-1}$, then with $\log d_K=n\log\mathrm{rd}$ it implies $(16\log\mathrm{rd})^n$ for $\mathrm{rd}\ge\frac32$. The current manuscript text does not use this bound.

### S6-23. Chebotarev (PCVB-D-7, `ChebotarevDegreeOne` with 109 route consumers, `ChebotarevOpenNormal` with 3). VERIFIED_DERIVED

Source: Deuring, Math. Ann. 110 (1935) 414–415, which states Chebotarev's theorem (Math. Ann. 95, 1926) for a Galois extension $K/k$ of an arbitrary number field. The primes $\mathfrak p$ of $k$ whose Frobenius class is $C$ have density $\lvert C\rvert/\lvert G\rvert$, and only primes of absolute degree one matter for the density (p. 415).

*Degree one.* Given finite Galois $L/F$, $g\in\operatorname{Gal}(L/F)$ and a finite set $S$: the primes of $F$ in the class of $g$ have positive density. Those of absolute degree $\ne1$, those ramified in $L$, those in $S$ and those dividing $\operatorname{disc}F$ have density zero. So some $v$ of absolute residue degree one, unramified in $L$ and over $\mathbb Q$, has Frobenius class containing $g$. The places of $L$ above $v$ have Frobenius elements running over the whole class, so some place has Frobenius exactly $g$. Extend it to a place $B$ of $\Omega$ and any Frobenius lift $\sigma$ restricts to $g$.

*Open normal.* Apply the degree-one case to the finite Galois extension $L=\Omega^U$ and to the image of $g$. Then $\sigma g^{-1}\in U$, the inertia at $B$ lies in $U$ because $v$ is unramified in $L$, and $e(v/\mathbb Q)=f(v/\mathbb Q)=1$.

Normalization: Frobenius is $x\mapsto x^{N\mathfrak p}$ modulo the prime, both in the source and in Lean `IsFrob`. The Brauer–Nesbitt clause of D-7 is transferred to S3.

### S6-24. Hecke $L$-functions (PCVB-Fth-18, six declarations, 102 route consumers in total). SOURCE_NOT_LOCATED
Hecke (Math. Z. 1, 1918, and Math. Z. 6, 1920) and Tate's thesis were not opened. Convention flags: `HeckeFunctionalEquationAbs` uses $(\lvert\operatorname{disc}E\rvert\,N\mathfrak f)^{1/2-s}$ with $\lvert\varepsilon\rvert=1$ for unitary $\chi$ of CM infinity type, and `PartialZetaFunctionalEquation` pairs classes $C$, $C'$ with $CC'=[\mathfrak d]$. Both depend on normalization and need line-by-line comparison. This is the highest-use S6 group still open. GDZ hosts Math. Z., so it can be done without a paywall.

### S6-25 to S6-28. Classical analysis (PCVB-C-17, Fth-19, C-4, C-5, C-3). SOURCE_NOT_LOCATED
Textbook facts. Not opened. For Markov's inequality in vector form, the scalar real inequality applied to $\varphi\circ q$ for each real-linear functional $\varphi$ of norm $1$, followed by the supremum over $\varphi$ (Hahn–Banach), gives the vector form with the same constant $2d^2/L$. The compactness of $N(F)\backslash N(\mathbb A)$ in Fth-19 is transferred to S1.

### S6-29. Radford shuffle algebra. MISMATCH_REPAIRABLE
Radford, J. Algebra 58 (1979), Theorem 3.1.1(e), p. 446: over a field of characteristic $0$, the elements $v_p$ for $p$ in Radford's set $P$ of "primes" of the free monoid form a polynomial basis of the shuffle algebra. The alphabet is totally ordered and may be infinite, which matches Lean. Radford states that his notion of prime differs from that of Chen, Fox and Lyndon, while Lean `IsLyndon` is the standard Lyndon condition ($w<v$ for every proper suffix $v$). The match between the two generating sets was not established. Repair: cite Reutenauer, *Free Lie Algebras* (1993), Chapter 6, where the shuffle algebra over $\mathbb Q$ is a polynomial algebra on Lyndon words, or write the translation between Radford's primes and Lyndon words.

### S6-30 to S6-32. Chevalley units, Brauer degree-zero form, Siegel–Klingen. SOURCE_NOT_LOCATED
None of these was opened. Two flags:
- `ChevalleyUnits` asks for a rational integer modulus coprime to a prescribed $b$. Whether Chevalley's modulus can be chosen prime to $b$ must be checked.
- `BrauerDegreeZero` is not a one-line corollary of Brauer's induction theorem, because the leftover terms $\operatorname{Ind}_H1-[G:H]1_G$ need an argument.

### S6-34. $\Theta(y)\le1.04\,y$ in Section 4. VERIFIED_EXACT
Rosser and Schoenfeld Theorem 12, (3.35), p. 71: $\psi(x)<1.03883\,x$ for $x>0$.

## 2. Transfers (not audited by S6)

| Item | Recommended owner |
|---|---|
| PCVB-Fcov-5 (Chowla–Selberg, Kronecker limit formula) | S5 |
| PCVB-E-12, `QuadraticClassFieldTheory` | S3 |
| `V.DefQuatExists`; `V.HilbertEisOne`, `V.HilbertOne` | S2 (S5 for Hilbert modular geometry) |
| `PublishedIntClos` (Serre, *Corps locaux*), `DeligneRibet` | S4 |
| Brauer–Nesbitt clause of PCVB-D-7 | S3 |
| Compactness of $N(F)\backslash N(\mathbb A)$ in PCVB-Fth-19 | S1 |
| PCVB-C-7, C-8, C-9, C-12, C-13 (hermitian lattices, mass formulas, volume of $GL_j$) | S2 |
| PCVB-A-1, A-2, A-3, V10, C-1 (standard monomial theory, straightening, Capelli) | S1 |
| PCVB-D-2, D-4, D-5, D-14, D-15 (commutative algebra, deformation, K-theory) | S4 |

## 3. Manuscript consequences (for the integration agent)

1. Section 5, (C7): replace the paraphrase of Gallagher with the statement of Theorem 7 and insert the orthogonality deduction of S6-01.
2. Section 5, (C5): cite Montgomery, Invent. Math. 8 (1969), Theorem 1.
3. Section 5, (C1) and Section 2 (Chebyshev, Mertens): cite Rosser and Schoenfeld, Theorems 2, 6 and 12.
4. Section 5, (C9): weaken it to the case used ($h=1$, $\log(4dM^2)\le10(\log X)^{2/5}$) before looking for a source.
5. Section 5, (C8), and the character facts: short local proofs are available (S6-10, S6-18, S6-20).
6. Section 10: the $q$-Vandermonde proof of S6-33 can replace the open TODO on Andrews (3.3.10).

## 4. Self-audit

1. Every assigned row is in `Proposed_Ledger_Updates.tsv` (34 rows).
2. Every VERIFIED row names an opened page and an equation or theorem number.
3. Every VERIFIED_DERIVED row has its deduction written above.
4. Convention-sensitive rows (S6-01, 04, 07, 23, 24, 29) have explicit normalization notes.
5. No proposed status rests on an abstract, a snippet or a citing paper. Radford was read in full text through the publisher's page via a text extractor, not as a page image; it is marked MISMATCH_REPAIRABLE in any case.
6. Every unresolved row is in `Blockers.md`.
7. The global ledger and the manuscript were not edited.
8. Transfers are listed in Section 2 and in `Assigned_Rows.tsv`.

## 5. Summary

| | count |
|---|---|
| total assigned obligations | 34 |
| VERIFIED_EXACT | 1 |
| VERIFIED_DERIVED | 7 |
| MISMATCH_REPAIRABLE | 2 |
| MISMATCH_SERIOUS | 0 |
| SOURCE_NOT_LOCATED | 21 |
| NOT_EXTERNAL_OBLIGATION | 3 |
| unresolved blockers | 23 |
