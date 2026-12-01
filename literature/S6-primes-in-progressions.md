# Primes in progressions and real zeros

These checks concern the classical inputs in [Section 5 of the reconstruction](../manuscript/sec5_auxiliary.tex). The row identifiers below refer to the [literature ledger](Literature_Ledger.tsv).

### The least prime and the polynomial range (PCVB-AF-3)

Linnik's Part II, p. 347, theorem (2), gives an absolute constant \(C_0\) such that the least prime in **each** reduced class \(l\bmod D\) is less than \(D^{C_0}\). The introduction specifies that Part II also covers the classes for which a possible exceptional character takes value \(+1\), including the class \(1\). Set \(D=M\), \(l=1\) and \(A_L=\max(1,C_0)\) for the manuscript. For the archive's `GlobalTheory.Published.Linnik`, reduce an arbitrary coprime \(a\) modulo \(q\ge2\), and take \(p=2\) for \(q=1\). A multiplicative constant 2 in the archive's formulation covers this last case. [Linnik, Part II, p. 347](https://www.mathnet.ru/eng/sm6202)

The row also mentions the relative prime count used on the archive's route to this conclusion. The following verifies its polynomial range, including moduli with only one factor of 2.

### The relative prime count (PCVB-V1, PCVB-AF-2, PCVB-AF-3)

For \(8\mid N\) apply Thorner–Zaman's Theorem 1.4 to \(\mathbf Q(\zeta_N)/\mathbf Q\), with the whole Galois group as abelian subgroup and a unit residue as the singleton conjugacy class. The largest conductor is \(N\), since at each prime power dividing \(N\) one can choose a primitive local character and multiply these characters. The fixed field is \(\mathbf Q\). The theorem therefore counts primes in the chosen class for \(X\ge N^{c_2}\), with relative error

\[
O\left(\exp(-c\log X/\log N)+\exp(-\sqrt{c\log X})\right).
\]

The paragraph following (1-11) specifies the zero window. The possible secondary term is indexed by a real character with a zero \(1-1/(8\log N)<\beta<1\), the interval specified in (C7). Removing Euler factors at primes dividing the modulus preserves zeros with positive real part. The choice of lower endpoint for the logarithmic integral cancels between the terms when the character value is \(+1\), and otherwise costs \(O(1)\) against a main numerator of order \(X/\log X\). This verifies the manuscript's current proof of (C7). [Thorner and Zaman, (1-11) and Theorem 1.4, p. 1042](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf#page=6)

For the archive's `GlobalTheory.Lin.PrimesRel`, let \(M\ge3\), \(N=8M\), and take its exceptional-zero constant to be \(c_1=1/32\). Since \(\log N\le3\log M\), every zero in the archive's window belongs to the window of the theorem at modulus \(N\). Sum the estimates over all unit classes modulo \(N\) above the chosen unit class \(b\bmod M\). The reduction of unit groups is surjective. Orthogonality cancels the secondary terms if the exceptional character is nontrivial on the kernel. Otherwise it descends to a character modulo \(M\), with value at \(b\) equal to the common value in the fiber. The individual main terms are nonnegative for sufficiently large \(X\), so their sum controls the sum of the absolute errors. If the descended zero lies outside the narrower window, its secondary term divided by \(\operatorname{Li}(X)\) is \(O(X^{\beta-1})=O(\exp[-c_1\log X/\log M])\), which fits the required error. Here \(\beta\) is bounded away from 0 by the original window.

The sum counts every desired prime except possibly 2. To absorb the resulting \(O(1)\), the smallest possible main term is \((\operatorname{Li}(X)-\operatorname{Li}(X^\beta))/\varphi(M)\). By (C8) below this is

\[
\gg\frac{X\min(1,(1-\beta)\log X)}{\varphi(M)\log X}
\gg\frac{X}{M^{3/2}\log^2 M\log X}.
\]

For \(X\ge M^A\) with \(A\) sufficiently large this dominates \(X^{1/2}\) uniformly. Increasing \(A\) also ensures \(X\ge N^{c_2}\). The relative contribution of the omitted prime is then absorbed by the square-root exponential error. Since \(1/32<1/(3B)\) for McCurley's constant \(B\) below, his simple-zero bound, applied to the single modulus \(M\), ensures uniqueness in the narrower window, including uniqueness of the zero itself. Bound (C8) implies the archive's additional lower bound \(1-\beta\gg1/(M^2\log M)\). This covers the arithmetic statement used to deduce the least prime by the relative-error route.

### The prime number theorem for characters (S6-04, C2)

The manuscript's \(\Theta(u,\chi)\) counts prime powers with the von Mangoldt weight and includes \(n=u\). This is Ruzsa and Sanders's \(\psi(u,\chi)\). Their Corollary 4.3 defines one possible exceptional primitive character at level \(D\) by a real zero with \(1-\beta\le c_E/\log(3D)\). Theorem 4.5, for every real \(u\ge1\), subtracts \(u^\beta/\beta\) from the main term exactly for the characters it induces. Its error is

\[
 O\!\left(u(\log D)^2\exp\!\left(-\frac{c_3\log u}{\sqrt{\log u}+\log D}\right)\right).
\]

For primitive \(\chi\bmod N\), \(N\ge3\), take \(D=KN\) with a fixed integer \(K\ge1\) large enough that \(c_E/\log(9K)<1/2\). Thus every source exception has \(\beta>1/2\). Write \(B=1+\log K/\log3\), so \(\log D\le B\log N\) and \(\log(3D)\le(B+1)\log N\). Choose \(0<c_1\le\min(1/2,c_E/(B+1),c_3/B,c_4)\), with \(c_4\) from Theorem 4.6. The manuscript's strict window lies inside the source window, and a primitive character induced by the exceptional primitive character equals it. If the source includes a zero outside the strict window, then \(u^\beta/\beta\le2u\exp(-c_1\log u/\log N)\), within the displayed error with the reduced constant. This gives (C2) with \((\log N)^2\), hence also with \((\log N)^4\). Theorem 4.6 at \(q=1\) gives the untwisted bound. For each fixed nonprincipal \(\chi\), the convergence proved below under S6-11 lets us take \(\sigma\downarrow1\) in \(\sum_n\Lambda(n)\chi(n)n^{-\sigma}=-L'(\sigma,\chi)/L(\sigma,\chi)\) by Abel's theorem. The right-hand side is continuous at 1 by nonvanishing. [Ruzsa–Sanders, *Difference sets and the primes*, Acta Arith. 131 (2008), pp. 283–285, Corollary 4.3 and Theorems 4.5–4.6](https://www.impan.pl/shop/en/publication/transaction/download/product/82894#page=4)

The archive's `QH.psi_thin` fixes \(c_0>0\) and assumes no real zero in \((1-c_0,1)\) for a nonprincipal quadratic character. Any retained exceptional term then costs at most \(2u\exp(-c_0\log u)\). For \(\lambda\ge\max(1,\log N)\), absorb it into the error with exponent constant \(\min(c_0,c_1)\), replace \(\log N\) in the denominator by \(\lambda\), and bound \((\log N)^2\) by \((\log u+\lambda)^2\). This gives the asserted estimate for \(u\ge e\). The primitive principal character has conductor 1, for which `PI.psi0` subtracts \(u\) and Theorem 4.6 applies. There is no primitive character of conductor 2. The companion zero-count argument below can reduce \(c_1\) further.

### Uniformity over conductors (S6-06, C3)

McCurley's Theorem 1.1 gives at most one zero, necessarily simple, of the product of all Dirichlet \(L\)-functions modulo \(k\) in the real interval \(\sigma\ge1-1/(B\log\max(k,10))\), with \(B=9.645908801\). If two distinct primitive characters of conductors \(q_1,q_2\le R\) had real zeros in (C3), induce them to the common modulus \(k=\operatorname{lcm}(q_1,q_2)\le R^2\). Their inductions remain distinct by uniqueness of the primitive inducing character. For \(R\ge3\), \(\max(k,10)\le R^3\), so \(c_2=1/(3B)\) places both zeros in McCurley's interval. Two different zeros contradict uniqueness, and coincident zeros contradict simplicity. [McCurley, Theorem 1.1, p. 266](https://www.ams.org/mcom/1984-42-165/S0025-5718-1984-0726004-6/S0025-5718-1984-0726004-6.pdf#page=2)

### Zero counts and the truncated explicit formula (S6-07, C4)

Throughout (C4), a zero lies in the open critical strip. Montgomery and Vaughan's Theorem 10.17 and its proof give the symmetry \(\rho\mapsto1-\bar\rho\) for a fixed primitive character and a bound \(O(\log(N(|t|+2)))\) on each unit-height interval, counting multiplicities. Applying it on \([t-1,t]\) and \([t,t+1]\) gives the manuscript's count. [Theorem 10.17, p. 351](https://ndl.ethernet.edu.et/bitstream/123456789/23715/1/Hugh%20L.%20Montgomery.pdf#page=370)

For primitive \(\chi\bmod N\), \(N\ge3\), Theorem 12.10 uses the strict cutoff \(|\operatorname{Im}\rho|<T\) for every real \(T\ge2\). Its parity terms are \(-\tfrac12\log(u-1)-\tfrac12\chi(-1)\log(u+1)\), hence \(O(\log u)\) for \(u\ge2\). The half-weight at an integer endpoint costs at most \(\tfrac12\log u\). For \(2\le T\le u\), (12.8) bounds the remaining error by \(O(\log u+(u/T)\log^2(Nu))\), since \(\log(NuT)\le2\log(Nu)\). [Theorem 12.10, (12.6)–(12.8), pp. 403–404](https://ndl.ethernet.edu.et/bitstream/123456789/23715/1/Hugh%20L.%20Montgomery.pdf#page=422) · [Publisher's chapter](https://doi.org/10.1017/CBO9780511618314.014)

Without an exceptional zero the constant \(C(\chi)\) in (12.6) is \(O(\log N)\). If the source has an exceptional zero \(\beta\), it is real and simple, and \(C(\chi)=1/(1-\beta)+O(\log N)\). Choose the absolute \(c_1\) in (C2) small enough that its window lies in the source's zero-free region at height zero and \(c_1\le(\log3)/4\). Shrinking \(c_1\) preserves (C2): a secondary term removed in the narrower window has \(u^\beta/\beta\ll u\exp(-c_1\log u/\log N)\), since the old window has \(\beta>1/2\). For a source exception outside the new window, \(1/(1-\beta)\le(\log N)/c_1\), so both zeros may stay in the sum. For an exception inside the window, put \(\delta=1-\beta\le1/4\). On separating the term at \(\beta\), the contribution of the term at \(\delta\) together with \(C(\chi)\) is

\[
 -\frac{u^\delta-1}{\delta}+O(\log N)
 = O(u^{1/4}\log u+\log N).
\]

Indeed \((u^\delta-1)/\delta=\int_0^{\log u} e^{\delta v}\,dv\). The remaining \(O(\log N)\) fits in \((u/T)\log^2(Nu)\). This gives (C4) for both parities and with the same exceptional-zero condition as (C2). [Theorem 11.3, p. 360](https://ndl.ethernet.edu.et/bitstream/123456789/23715/1/Hugh%20L.%20Montgomery.pdf#page=379) · [Discussion after Corollary 12.11, (12.11), pp. 405–406](https://ndl.ethernet.edu.et/bitstream/123456789/23715/1/Hugh%20L.%20Montgomery.pdf#page=424)

### The class 3 modulo 8 and the distance from 1 (S6-09, C6 and S6-10, C8)

For \(q=8\), Bennett, Martin, O'Bryant and Rechnitzer give \(c_\pi(8)\le1/840\) and \(x_\pi(8)\le8\cdot10^9\). Thus \(\varphi(8)c_\pi(8)<1\), and Theorem 1.4 gives \(\pi(U;8,3)>U/(4\log U)\) for \(U\ge10^{10}\). The discarded count up to \(\sqrt U\) is at most \(\sqrt U\le U/(20\log U)\) in this range, since \(\sqrt U/\log U\) is increasing there. Subtracting gives (C6) with \(U_0=10^{10}\). [Theorems 1.1 and 1.3, equations (1.10)–(1.13), p. 431](https://personal.math.ubc.ca/~bennett/BeMaObRe-IJM-2018.pdf#page=5) · [Theorem 1.4, p. 433](https://personal.math.ubc.ca/~bennett/BeMaObRe-IJM-2018.pdf#page=7)

Every real nonprincipal Dirichlet character is quadratic. Proposition 1.11 of the same paper gives \(1-\beta\ge40/(\sqrt M\log^2M)\) for a positive real zero, including imprimitive characters. The last paragraph of its proof passes from conductor to modulus. For \(\beta\le0\), \(1-\beta\ge1\) and \(\sqrt M\log^2M>1\) for \(M\ge3\). Hence (C8) holds for all real zeros with \(c_7=1\). [Proposition 1.11, p. 436](https://personal.math.ubc.ca/~bennett/BeMaObRe-IJM-2018.pdf#page=10) · [Proof, p. 494](https://personal.math.ubc.ca/~bennett/BeMaObRe-IJM-2018.pdf#page=68)

### The boundary line and the weighted partial sums (S6-11)

Montgomery and Vaughan's Theorem 11.3 covers every Dirichlet character, including the principal character. Its zero-free region contains the line \(\operatorname{Re}s=1\), with the only possible exceptional zero real and strictly less than 1. This gives nonvanishing on the boundary (and the usual pole of \(\zeta\) at 1). The absolutely convergent Euler product gives nonvanishing to the right. For \(0<\sigma<1\), \((1-2^{1-\sigma})\zeta(\sigma)=\sum_{n\ge1}(-1)^{n-1}n^{-\sigma}>0\) by pairing consecutive terms. Theorem 2.7(a) gives \(\sum_{n\le x}\Lambda(n)/n=\log x+O(1)\) directly for \(x\ge2\). Chebyshev's bound is already recorded in S6-05. [Theorem 11.3 and proof, p. 360](https://ndl.ethernet.edu.et/bitstream/123456789/23715/1/Hugh%20L.%20Montgomery.pdf#page=379) · [Theorem 2.7(a), p. 50](https://ndl.ethernet.edu.et/bitstream/123456789/23715/1/Hugh%20L.%20Montgomery.pdf#page=69)

Fix any nonprincipal \(\chi\bmod q\), including an imprimitive character. Corollary 11.18 with \(A=1\) gives \(\Theta(t,\chi)\ll t\exp(-c\sqrt{\log t})\) when \(q\le\log t\) and \(t\ge t_0(1)\). Both conditions hold eventually for this fixed \(q\). Partial summation gives \(\Theta(X,\chi)/X+\int_1^X\Theta(t,\chi)t^{-2}\,dt\) for the weighted sum in Section 2. The first term tends to zero and the integral converges absolutely at infinity. This proves the required \(O_\chi(1)\) bound. [Corollary 11.18, (11.31), p. 380](https://ndl.ethernet.edu.et/bitstream/123456789/23715/1/Hugh%20L.%20Montgomery.pdf#page=399)

The Siegel bound behind this corollary has a constant depending on the exponent: for each \(\varepsilon>0\) there is \(C(\varepsilon)>0\) such that \(L(1,\chi)>C(\varepsilon)q^{-\varepsilon}\) for every quadratic character modulo \(q\). The zero version gives \(1-\beta>C'(\varepsilon)q^{-\varepsilon}\) for every real zero of every such character. The proof is ineffective for \(\varepsilon<1/2\). The explicit constant in (C8) above comes separately from Bennett et al. [Theorem 11.14 and Corollary 11.15, pp. 372–374](https://ndl.ethernet.edu.et/bitstream/123456789/23715/1/Hugh%20L.%20Montgomery.pdf#page=391)
