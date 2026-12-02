# Normalized source lattice indices for the period maps

This note accompanies a conditional alternative to the scalar denominator
input in JustRH. It uses the common coefficient number field $F$, which
contains the auxiliary CM field $E$ (JustRH §§12, 15–16). Write
$\mathcal O_F$ for its ring of integers and $n_F=[F:\mathbb Q]$. Ranks are
dimensions over $F$. At a fixed mesh point, take one finite nonempty
family $W$ from the chosen weight set and shift, with $d_u=\operatorname{rk}N_u>0$
and $\Delta=\sum_u d_u$. The prescribed $N_u$ is the rescaled lattice of
§12, with the original hermitian norms. The common target is $C=R^\vee$,
also with its original norms. Each prescribed $B_u$ is $F$-linear
from $N_u\otimes F$ to $C\otimes F$. [JustRH §12](../../JustRH/sec12_inert_gain.tex)
· [JustRH §18](../../JustRH/sec18_assembly.tex)

## Baseline and attribution

The base is upstream main at
2a007c5095ee24f8ac6fe8c71b54573146b92ce5 (2 December 2026).
Issue #16, opened by erythrofr, asks how much integrality the mean-slope
argument needs. Jimmie Adriazola's merged PR #19 records the exact
scalar denominator, the word-dependent estimate and the binomial
coefficient-lattice obstruction. PR #14 supplies the integrated-deficit
estimate for the long manuscript. A search of the current manuscripts,
notes and fork and upstream discussions found scalar denominator costs
and related Smith-form computations in other settings. The proposed
input uses the finite additive index of the integral source for the
JustRH mean-slope step. The only intervening merged PR since the base
of PR #22 was PR #23 on the short-interval ray class estimate.
[Issue #16](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/16)
· [Integrated denominator note](../../JustRH/docs/issue16-denominator-reduction.md)
· [PR #19](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/19)
· [PR #14](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/14)
· [PR #23](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/23)

The review used the public issue and PR discussions and the final
in-tree version of the issue #16 note. It treats the pinned original
Lean release as a scope reference for the reconstruction. Prepared
and checked with OpenAI Codex assistance. The lattice and slope
arguments are conventional proofs.

## Integral source sublattice and slope

Define
$$
N_u^{\mathrm{int}}=N_u\cap B_u^{-1}(C),\qquad
\ell_u^{\mathrm{int}}=\frac{2}{n_Fd_u}\log[N_u:N_u^{\mathrm{int}}],
\qquad
\overline\ell^{\mathrm{int}}
=\frac1\Delta\sum_u d_u\ell_u^{\mathrm{int}}.
$$
The index is the cardinality of the finite additive quotient. To see
finiteness, choose a finite set of generators of $N_u$ over $\mathbb Z$
and write their images in a $\mathbb Z$-basis of $C$. Those coordinates
are rational because $C\otimes_\mathbb Z\mathbb Q=C\otimes_{\mathcal O_F}F$.
Their denominators have a common positive integer multiple $D_u$.
Thus $D_uN_u\subseteq N_u^{\mathrm{int}}\subseteq N_u$. The middle
lattice is full and is projective over the Dedekind ring $\mathcal O_F$
because it is finitely generated and torsion-free. It is the largest
sublattice of $N_u$ on which the map is integral. Its saturation in
$N_u$ is $N_u$. Reduction of $B_u$ modulo $C$ has kernel
$N_u^{\mathrm{int}}$, so it identifies $N_u/N_u^{\mathrm{int}}$ with
its image in $(C\otimes F)/C$. For the zero map the quotient is trivial.

With the induced norms the additive index multiplies the covolume
of the original lattice. Accordingly the normalized Arakelov degree
decreases by $n_F^{-1}\log[N_u:N_u^{\mathrm{int}}]$. JustRH §3 uses
twice this degree divided by rank. Therefore
$$
\mu(N_u^{\mathrm{int}})=\mu(N_u)-\ell_u^{\mathrm{int}},
\qquad
\mu_{\max}(N_u^{\mathrm{int}})\le\mu_{\max}(N_u).
$$
For the second inequality, any nonzero sublattice of
$N_u^{\mathrm{int}}$ is a sublattice of $N_u$ with the same induced
norms. If one takes the supremum only over saturated sublattices,
pass to its saturation in $N_u$. This preserves rank and increases
degree by the normalized logarithm of the saturation index.
[JustRH §3](../../JustRH/sec3_accounting.tex)
· [Long manuscript §13](../../manuscript/sec13_frame.tex)

The inclusion of the auxiliary lattice induces an isomorphism after
tensoring with $F$ and at every complex embedding. Under it the
extension of the integral restriction is $B_u$. Its archimedean
height for $B_u\ne0$ is identical to the original height, since the
operator at every embedding has the same source and target norms.
The zero map requires no height. For the rows at the chosen embedding,
compose $J_u$ (or $I_u$ in the scalar-row formulation) with the
inverse of the complexified inclusion. This gives the same row
identity with the same $A_u$, $\rho$, Gram operator, ranks and
proportionality scalars. The original source lattice remains the one
used in the construction and accounting.
[JustRH §13](../../JustRH/sec13_period_slopes.tex)
· [JustRH §14](../../JustRH/sec14_bessel_periods.tex)

## Local invariant factors and scalar clearing

At a finite place $w\mid p$ let $\mathcal O_w$ be the local ring of
integers with residue cardinality $q_w=p^{f_w}$ and uniformizer $\pi_w$.
Use $v_w(\pi_w)=1$ and $e_w=v_w(p)$, so the valuation normalized by
$v_p(p)=1$ in the denominator note is $v_w/e_w$. Localization or
completion preserves the kernel of reduction modulo the target by
flatness. The two projective modules admit bases over this DVR.
Multiply the local matrix by $\pi_w^k$ for $k$ large enough to make
it integral. Take its Smith normal form and subtract $k$ from each
of the nonzero invariant-factor valuations. The resulting signed
valuations $a_{u,w,j}$ are independent of $k$ and of the choice of
integral bases. There are $\operatorname{rk}_F B_u$ such entries.

In these bases the $j$th nonzero diagonal entry restricts its source
coordinate to $\pi_w^{b_{u,w,j}}\mathcal O_w$, where
$b_{u,w,j}=\max(0,-a_{u,w,j})$. Zero diagonal entries and unused source
coordinates impose no condition. Thus
$$
\operatorname{length}_{\mathcal O_w}
   ((N_u/N_u^{\mathrm{int}})_w)=\sum_j b_{u,w,j},\qquad
\log[N_u:N_u^{\mathrm{int}}]
   =\sum_w\log q_w\sum_j b_{u,w,j}.
$$
Each composition factor has cardinality $q_w$. The local contributions
multiply to give the global index because the finite quotient splits
into its primary parts. A fixed clearing integer bounds the support.
This argument applies to nonfree global projective modules.

The least rational-integer denominator has $p$-exponent
$$
\max_{w\mid p}\left\lceil\frac{\max_j b_{u,w,j}}{e_w}\right\rceil,
$$
where an empty maximum over $j$ is zero. Indeed $p^k$ adds $e_wk$
to each local valuation. The least invariant-factor valuation equals
the minimum valuation of the entries, since the first Smith divisor
generates the entry ideal of the cleared matrix. This recovers the
entrywise formula in §6 of the issue #16 note.
[Exact scalar denominators](../../JustRH/docs/issue16-denominator-reduction.md#6-exact-denominators-for-a-fixed-finite-family)

If $D_u$ clears $B_u$, then $b_{u,w,j}\le v_w(D_u)$. Also
$\sum_w v_w(D_u)\log q_w=n_F\log D_u$, since the principal ideal $(D_u)$
has norm $D_u^{n_F}$, or by $\sum_{w\mid p}e_w f_w=n_F$. Consequently
$$
0\le \ell_u^{\mathrm{int}}\le
   \frac{\operatorname{rk}_F B_u}{d_u}\,2\log D_u\le 2\log D_u .
$$
This comparison includes ramification and residue extensions and
holds for any clearing integer. The frame lemma controls a joint
image and supplies no useful upper bound on the individual ranks.

## Exact examples and counterexamples

The following matrices act between standard integral lattices over
$\mathbb Q$. In the table $D_0$ is the least clearing integer, the
Smith entries are for $D_0B$, and the index is the order of the image
of $D_0B$ modulo $D_0$. An integer Smith entry $s_j$ contributes
$D_0/\gcd(D_0,s_j)$ to this order, with a zero entry contributing one.

| $B$ | $D_0$ | Smith entries | Integral source | Index |
| --- | ---: | --- | --- | ---: |
| $\operatorname{diag}(2,3)$ | 1 | $1,6$ | $\mathbb Z^2$ | 1 |
| $0_{2\times2}$ | 1 | $0,0$ | $\mathbb Z^2$ | 1 |
| $\operatorname{diag}(1/4,1/2,2)$ | 4 | $1,2,8$ | $4\mathbb Z\oplus2\mathbb Z\oplus\mathbb Z$ | 8 |
| $(1,2,-1,0)/3^{12}$ | $531441$ | $1$ | $x_1+2x_2-x_3\equiv0\bmod 3^{12}$ | $531441$ |
| $p^{-k}I_d$ for $k\ge1$ | $p^k$ | $1$ repeated $d$ times | $p^k\mathbb Z^d$ | $p^{kd}$ |

For the mixed diagonal the local valuations at 2 are $-2,-1,1$.
The denominator exponent is 2 and the length is 3. In the rank-one
case the first coordinate alone surjects onto $\mathbb Z/3^{12}$.
The normalized index cost is one quarter of the scalar cost.
The full-rank scalar matrix gives equality of the two costs, so
there is no universal strict saving.

For a ramified example take $F=\mathbb Q(i)$, $p=2$, $\pi_w=1+i$,
$e_w=2$ and $q_w=2$. With $B=\operatorname{diag}(\pi_w^{-3},\pi_w^{-2})$
on $\mathbb Z[i]^2$, the two source coordinates are multiples of
$\pi_w^3$ and $\pi_w^2$ respectively. The length is 5, the index
is 32, the minimal rational denominator is 4, and the normalized
cost is $(5/2)\log 2$ compared to $4\log 2$ for the scalar. Thus
neither the sum 5 nor the maximum 3 is the rational denominator
exponent 2. In general with the same two valuations at a place
with $q_w=p^{f_w}$ the local contribution to the index is $p^{5f_w}$,
while the local constraint on the rational denominator exponent is
$\lceil3/e_w\rceil$.

The $B=\operatorname{diag}(1/2,1)$ example with unit Euclidean norms
also checks the slope and filtration. The new lattice is
$2\mathbb Z e_1\oplus\mathbb Z e_2$, a proper full-rank sublattice
whose saturation is $\mathbb Z^2$. Its mean is $-\log2$ and its
Harder–Narasimhan slopes are $0,-2\log2$. Indeed its shortest
nonzero vectors are $\pm e_2$, and the orthogonal quotient by
$\mathbb Z e_2$ has generator of length 2. The old lattice is
semistable of slope zero. Its step at threshold zero intersects
the new lattice in the entire new lattice, whereas the new step
there is $\mathbb Z e_2$. In particular both slope and filtration
can change while the rational space stays fixed.

### The binomial coefficient-lattice obstruction

Use the example of §8 in Adriazola's issue #16 note, with degree $m$
in this example only. On the full monomial lattice in degree $m$ set
$B(X^iY^{m-i})=1/\binom mi$. It is integral on the coefficient lattice
generated by $\binom mi X^iY^{m-i}$. Let $D_0=\operatorname{lcm}_i\binom mi$.
The integer row $D_0B$ is primitive, since for each prime dividing
$D_0$ some binomial coefficient attains the maximum valuation at
that prime. Hence $B$ has image $(1/D_0)\mathbb Z$, giving index $D_0$
and comparing the two costs as follows.
$$
2\log D_0\ge 2m\log2-2\log(m+1),\qquad
\ell^{\mathrm{int}}=\frac{2\log D_0}{m+1}.
$$
The lower bound follows from the maximum binomial coefficient being
at least the average $2^m/(m+1)$. For $m\ge1$, Legendre's formula gives
$$
v_p\binom mi=\sum_{a\ge1}
 \left(\left\lfloor\frac m{p^a}\right\rfloor
 -\left\lfloor\frac i{p^a}\right\rfloor
 -\left\lfloor\frac{m-i}{p^a}\right\rfloor\right)
 \le\lfloor\log_p m\rfloor .
$$
Each summand is zero or one and vanishes for $p^a>m$. Hence $D_0$
divides $\operatorname{lcm}(1,\ldots,m)$, and $D_0\le m!\le m^m$
implies $\ell^{\mathrm{int}}\le2\log m$. For $m=0$ both costs are
zero. Scalar extension to $\mathcal O_F$ gives image
$(1/D_0)\mathcal O_F$ and index $D_0^{n_F}$, with the same normalized
cost. When $m$ is comparable with $b$ the scalar cost is bounded
below by a positive constant times $b$, and the index cost is
$O(\log b)=o(b)$. The example is an abstract coefficient-lattice
calculation. Individual ranks and integral source indices of the
actual theta maps remain to be estimated.
[Issue #16 note, §8](../../JustRH/docs/issue16-denominator-reduction.md#8-why-the-lattice-sandwich-alone-does-not-give-a-cheap-denominator)

Run `python3 -B audit/period_integrality_cost/check_examples.py` from the repository root. The script enumerates
the finite modular kernels and images for the small matrices and
compares their orders with the hand-computed Smith entries. For the
large rank-one row and binomial rows it uses integer gcd and lcm.
For binomial degrees $0,1,8,12$ it returns indices $1,1,280,27720$.
The calculations use exact integers and fractions. The ramified
case and the filtration comparison above are checked directly.
