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

### Uniformity over conductors (S6-06, C3)

McCurley's Theorem 1.1 gives at most one zero, necessarily simple, of the product of all Dirichlet \(L\)-functions modulo \(k\) in the real interval \(\sigma\ge1-1/(B\log\max(k,10))\), with \(B=9.645908801\). If two distinct primitive characters of conductors \(q_1,q_2\le R\) had real zeros in (C3), induce them to the common modulus \(k=\operatorname{lcm}(q_1,q_2)\le R^2\). Their inductions remain distinct by uniqueness of the primitive inducing character. For \(R\ge3\), \(\max(k,10)\le R^3\), so \(c_2=1/(3B)\) places both zeros in McCurley's interval. Two different zeros contradict uniqueness, and coincident zeros contradict simplicity. [McCurley, Theorem 1.1, p. 266](https://www.ams.org/mcom/1984-42-165/S0025-5718-1984-0726004-6/S0025-5718-1984-0726004-6.pdf#page=2)

### The class 3 modulo 8 and the distance from 1 (S6-09, C6 and S6-10, C8)

For \(q=8\), Bennett, Martin, O'Bryant and Rechnitzer give \(c_\pi(8)\le1/840\) and \(x_\pi(8)\le8\cdot10^9\). Thus \(\varphi(8)c_\pi(8)<1\), and Theorem 1.4 gives \(\pi(U;8,3)>U/(4\log U)\) for \(U\ge10^{10}\). The discarded count up to \(\sqrt U\) is at most \(\sqrt U\le U/(20\log U)\) in this range, since \(\sqrt U/\log U\) is increasing there. Subtracting gives (C6) with \(U_0=10^{10}\). [Theorems 1.1 and 1.3, equations (1.10)–(1.13), p. 431](https://personal.math.ubc.ca/~bennett/BeMaObRe-IJM-2018.pdf#page=5) · [Theorem 1.4, p. 433](https://personal.math.ubc.ca/~bennett/BeMaObRe-IJM-2018.pdf#page=7)

Every real nonprincipal Dirichlet character is quadratic. Proposition 1.11 of the same paper gives \(1-\beta\ge40/(\sqrt M\log^2M)\) for a positive real zero, including imprimitive characters. The last paragraph of its proof passes from conductor to modulus. For \(\beta\le0\), \(1-\beta\ge1\) and \(\sqrt M\log^2M>1\) for \(M\ge3\). Hence (C8) holds for all real zeros with \(c_7=1\). [Proposition 1.11, p. 436](https://personal.math.ubc.ca/~bennett/BeMaObRe-IJM-2018.pdf#page=10) · [Proof, p. 494](https://personal.math.ubc.ca/~bennett/BeMaObRe-IJM-2018.pdf#page=68)
