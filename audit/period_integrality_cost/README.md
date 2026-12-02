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

## Mean slope at the original threshold

Use the hypotheses of JustRH §13 through its original rank lemma and
mean-slope theorem, with rationality and the original height bound
for every nonzero $B_u$. The integral restriction supplies the
integrality used by the filtration lemma. Retain the Gram hypotheses
$D'\ge D\ge1$, $\delta=1-D/D'$, $0\le e\le1/4$, $\eta\ge0$ and the
same matrices and rows. The scalar-row version uses the original
hypotheses of the Bessel transfer and its identity
$\rho A_u=\kappa_u B_{u,v}I_u$, allowing $\kappa_u=0$. Keep
$$
s=\langle\mu(N_u)-h_u\rangle,\qquad
U=\max_u(\mu_{\max}(N_u)-h_u)-s,\qquad
H\ge(s+\mu_{\max}(R))_+ .
$$
Here $U\ge0$ since the weighted mean is at most the maximum, and
$\mu_{\min}(C)=-\mu_{\max}(R)\ge s-H$. The shifted slopes
$a_{ui}=\lambda_i(N_u^{\mathrm{int}})-h_u$ have weighted mean
$s-\overline\ell^{\mathrm{int}}$ when counted with multiplicity
(one term per rank), and each is at most $s+U$.

Write $L=\overline\ell^{\mathrm{int}}$ in the following estimates and
$p_{\mathrm{int}}(t)=\Delta^{-1}\#\{(u,i):a_{ui}<s-t\}$ for
$0\le t\le H$. Its integral is the mean of $\min(H,(s-a_{ui})_+)$.
For $H+U>0$ the pointwise estimate adapted from PR #14 is
$$
\min(H,(s-z)_+)\le\frac{H}{H+U}(s+U-z),\qquad z\le s+U .
$$
For $z\ge s$ the left side is zero. For $s-H\le z\le s$,
put $r=s-z\in[0,H]$. The right side minus the left is
$U(H-r)/(H+U)\ge0$. For $z\le s-H$ the left side is $H$ and
$s+U-z\ge H+U$. Averaging and using the pointwise upper bound $H$
gives
$$
\int_0^H p_{\mathrm{int}}(t)\,dt\le
 M_L:=\min\left(H,\frac{H(U+L)}{H+U}\right).
$$
Set $M_L=0$ whenever $H=0$, including $H=U=0$. For $U=0<H$,
$M_L=\min(H,L)$. For $L=0$ and $H+U>0$, $M_0=HU/(H+U)$.
For $L\ge H$ and $H>0$, $M_L=H$. In general
$M_L\le\min(H,U+L)$ and $0\le M_L-M_0\le L$ since the
uncapped expression is affine in $L$ with slope $H/(H+U)\le1$.
These are upper bounds for the integral. For example, with $s=0$,
$H=3$, $U=2$ and shifted slopes $-3,1$, the integral is $3/2$
and $M_L=9/5$. With slopes $-3,2$ it is $3/2=M_L$.
The strict threshold excludes ties from the deficit, as required
by the rank convention for the filtration. The value at an isolated
tie has no effect on the integral. [PR #14](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/14)
· [Long manuscript §13](../../manuscript/sec13_frame.tex)

At each $t$, form the inverse image $V_u(t)$ of the complexification
of $(N_u^{\mathrm{int}})_{\ge s-t+h_u}$ under the transported source
isomorphism. Use the Harder–Narasimhan filtration of this auxiliary
lattice with its induced norms. The total relative codimension of the
$V_u(t)$ is $p_{\mathrm{int}}(t)$. The proof of JustRH's integral-map
filtration lemma applies to the restriction. It sends this filtered
source into $C_{\ge s-t}$. For the Bessel relation multiplication
by $\kappa_u$ preserves the complexified target subspace, even for
zero $\kappa_u$. If $S_t=\sum_u A_uV_u(t)$, then
$\rho(S_t)\subseteq(C_{\ge s-t})_v$. The induced surjection from
$\mathbb C^{D'}/S_t$ onto $C_v/\rho(S_t)$ proves the absolute
codimension comparison. Dividing by $D=(1-\delta)D'$ and using
the current rank lemma gives
$$
\frac1D\#\{i:\lambda_i(C)<s-t\}
\le\frac{\eta+4\sqrt e+4p_{\mathrm{int}}(t)}{1-\delta}.
$$
Every target slope is at least $s-H$. Integration of the target
count therefore equals the mean of $(s-\lambda_i(C))_+$, which
bounds $s-\mu(C)$ from above. This proves
$$
s-\mu(C)\le
E_{\mathrm{index}}=
\frac{(\eta+4\sqrt e)H+4M_L}{1-\delta}.
$$
The index loss appears in the source deficit at threshold $s$.
This is the original center and the estimate has no additional
term $L$. If $H=0$, the target cutoff directly gives $\mu(C)\ge s$
for any $L$. If $L=0$, the bound recovers or improves the original
one since $M_0\le\min(H,U)$. The increase over the bound with $M_0$
is at most $4L/(1-\delta)$.

For comparison, one can apply the original mean-slope theorem to
the auxiliary lattices centered at their new mean $s'=s-L$.
Their actual spread is at most $U+L$ and the original $H$ still
works. Translated to $s$, this gives the separate bound
$$
s-\mu(C)\le L+
 \frac{(\eta+4\sqrt e)H+4\min(H,U+L)}{1-\delta}.
$$
With the same $H$ the original-center estimate is at most this
fallback since $M_L\le\min(H,U+L)$. [JustRH §13](../../JustRH/sec13_period_slopes.tex)
· [JustRH §14](../../JustRH/sec14_bessel_periods.tex)

### Conditional consequence of the centered rank estimate

PR #22 was open at the base snapshot. The manuscript estimate above
uses the current coarse rank lemma. If one also assumes the centered
rank estimate from PR #22 for the same matrices and subspaces, put
$a=\sqrt e$. At source deficit $p=p_{\mathrm{int}}(t)$ that estimate
bounds the ambient relative codimension by
$$
\frac{\eta+2(p+a\sqrt p)/(1-a)}{1+\eta}.
$$
Use the same projection and cutoff. By Cauchy–Schwarz,
$\int_0^H\sqrt{p_{\mathrm{int}}(t)}\,dt\le\sqrt{HM_L}$. Thus the
conditional refinement is
$$
E_{\mathrm{index,refined}}=
\frac{\eta H+2(M_L+a\sqrt{HM_L})/(1-a)}
     {(1+\eta)(1-\delta)}.
$$
It is at most $E_{\mathrm{index}}$. Indeed, $0\le a\le1/2$ and
$M_L\le H$ imply $2(M_L+a\sqrt{HM_L})/(1-a)\le4M_L+4aH$,
and dividing the nonnegative numerator by $1+\eta$ can only help.

In the uniform asymptotic regime of §14, $a=o(\sigma)$,
$\eta\le\sigma+o(\sigma)$, $H\le b/\sigma$ and $1-\delta\ge1/2$.
Writing $2M_L/(1-a)=2M_L+2aM_L/(1-a)$ and using $M_L\le H$ gives
$$
\frac{2(M_L+a\sqrt{HM_L})}{1-a}
 \le 2M_L+\frac{4aH}{1-a}.
$$
The last term is $o(b)$, and $\eta H\le(1+o(1))b$. Since
$M_L\le U+L$, it follows that
$E_{\mathrm{index,refined}}\le4(U+L)+(2+o(1))b$.
This bound uses the centered rank estimate as a separate premise.
The square-root term generally varies like $\sqrt L$ near $L=0$
when $U=0$ and $aH>0$. [PR #22, centered rank estimate](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/22/files)

## Substitution in the assembly and comparison of costs

Keep the original sources of §12 and the original heights
$h_u=h_*-A\log T_u$ from §15. Retain all other hypotheses of the
§18 assembly, including those on the true chain, endpoint inclusions
needed for the gain, source realization and its losses, the
same-family Bessel estimates and cutoff, and the auxiliary primes,
base metrics and finite corrections. The alternative assumes
rationality over $F$ and the original height bound for nonzero
maps, with the normalized index measured on the prescribed $N_u$.

The original proof gives
$$
D_{u_0}\le e_1+\bar e_2+e_3+e_4+e_5+Ae_6+e_7 .
$$
For $1-\delta\ge1/2$ and $(\eta+4\sqrt e)H\le6b$ the index estimate
gives $e_3\le8U+12b+8L$, since $M_L\le U+L$. The same spread lemma
gives $U\le V_M+\bar e_2+2e_5$. Thus
$$
D_{u_0}\le e_1+9\bar e_2+8V_M
  +O_\varepsilon(x^\varepsilon\mathcal B)+8L.
$$
The original cancellation in $E_u-A\log T_u$ still uses the original
heights. The auxiliary lattice does not enter the calculation of
$e_{2,u}$, the height calculation, or the finite corrections.
[JustRH §18](../../JustRH/sec18_assembly.tex)

The simplified scalar allowance in excess of $8U+12b$ is
$9\bar c-8c_{\min}$, which equals $c=2\log D_x$ for a common
denominator. The index allowance is $8L$. The bound $L\le\bar c$
alone gives no ordering. The sharper finite-cutoff formulas
can also be compared directly. For example, take one word with
source and target $\mathbb Z^d$, $D'=D=d$, $\rho=A_u=I$ in the
chosen coordinates, $J_u=B_u^{-1}$ and $e=\eta=\delta=0$.

- With unit metrics and $B_u=D_x^{-1}I_d$ for $D_x>1$, take
  $h_u=-c$. Then $s=H=c$, $U=0$, $L=c$ and $\mu(C)=0$.
  The scalar mean-slope allowance is $c$, attained here.
  The index estimate gives $4c$ with the same cutoff. This
  is a common-denominator example with all directions incurring
  the full denominator.
- Give the first target coordinate norm $D_x$ and the rest unit
  norm, and take $B_u=\operatorname{diag}(D_x^{-1},1,\ldots,1)$.
  With the same unit source norms its height is zero. Now
  $s=U=0$, $H=c$ is the cutoff, and $L=c/d$. The scalar
  allowance is still $c$. The index estimate gives $4c/d$,
  and even the simplified additional allowance $8c/d$ is smaller
  if $d>8$. The map again has full rank.

These examples compare the bounds with the same data within each
example. The two alternatives are complementary. The binomial
saving is particularly large because only one direction contributes.

For each fixed admissible $\varepsilon$ in the §18 window hypothesis,
a sufficient bound is
$L=O_\varepsilon(x^\varepsilon\mathcal B)$, uniformly at all mesh
points of the same selected windows for that $\varepsilon$ and
with the same choices of field, words and shift at each mesh point
as in the other hypotheses. With this additional allowance the
error is still smaller than the fixed
$\delta_\varepsilon x^{5\varepsilon}\mathcal B$ slack for sufficiently
large windows. The stronger uniform bound $L=o(b)$ would make
the additional cost negligible at scale $b$.

The arithmetic quantity still to estimate is
$$
L=\frac{2}{n_F\Delta}\sum_{u,w}\log q_w
       \sum_j\max(0,-a_{u,w,j})
$$
for the prescribed period matrices on those lattices. The exact
formula and the conditional slope argument give no such uniform
bound. The shared-frame, endpoint, auxiliary-prime and normalization
comparisons for the chosen family remain open, as does its
identification with the canonical source family. There is no new
large-prime integrality assertion. Issue #16 remains open.
[Issue #16](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/16)
· [Source transport in the denominator review](../../JustRH/docs/issue16-denominator-reduction.md#9-the-source-result-and-the-missing-transport)

## Verification

- Built scratch copies of upstream main and the revised JustRH
  sources with TeX Live 2025/Debian, pdfTeX 1.40.28 and BibTeX 0.99d.
  In each copy run `pdflatex -halt-on-error -interaction=nonstopmode main.tex`,
  `bibtex main`, and pdfLaTeX twice more with the same options.
  The baseline has 74 pages and the revised build has 75.
  The values of all 188 existing labels and all 171 citation and
  bibliography records in the auxiliary files agree. The new label
  is equation (13.6), and the bibliography output is byte-identical.
- Each final log has the same pre-existing 11.85889 pt overfull box
  in §15 at line 431. Both final builds have zero unresolved
  references or citations, multiply defined labels or underfull
  boxes. A first diagnostic scan mistook BibTeX's `warning$ -- 0`
  function counter for a warning. A scan for actual diagnostics
  and inspection of the two logs confirmed the result.
- With Python 3.14.4, the exact matrix tests above passed. A scratch
  check integrated 17,568 finite counting functions exactly by
  splitting at the thresholds and evaluating on the intervening
  intervals. It used $s=0$, $H,U\in\{0,\ldots,5\}$ and triples
  of integer slopes from $-5$ to $U$ with nonpositive mean.
  A second check used 972 rational choices of $H$, $a$,
  $\sqrt{M_L/H}$ (for $H>0$), and $\eta$ to test the two
  centered-bound comparisons, including $H=0$ with $M_L=0$.
  The universal arguments are the proofs above.
- The attachment in the earlier issue #16 comment could not be
  retrieved separately in the scratch environment. This review
  used the merged note in the repository. The public issue and
  PR comments were available.
- The verification for this contribution consists of conventional
  proofs, exact calculations and the TeX builds. No Lean execution
  or independent specialist review was performed for this contribution.
