# Testing the native candidate

## Same-family test

Use the [#16 selection with #51's simultaneous strengthening](../period_map_rank_defect/native.md#select-before-projecting).
Retain the real-place condition **before** selecting the family. For the
selector and each primitive character, take the supplied cutoff, a positive
epsilon below it, then one $Fm,CH$ with evidence, raw conditions and
construction witness. Take a single threshold above $Fm.x1$ covering
source fullness, division, period, stabilizer and rank estimates and any
printed comparisons. Fix $x$ on the window above it, $i:Fm.Ix(x)$,
$D=Fm.D(x,i)$ and $L=Fm.L(x,i)$. The conclusions must hold for every
required point and word.

**Native calculation.** Start with the record word `D.u₀`, distinct
from the printed shift. Its `cOf_ne` is a nonvanishing statement in the
host field, with `cOf_eq` relating prime norms. It cannot certify a
nonzero period. No separate earlier word pilot was found in the checkout or the two
attachments. This is a reconstruction from the record fields. Keep this
word even on the zero branch. The following test works for it and
simultaneously for all $u$.

Write $K=D.\mathrm{what}_2.\mathrm{LL}$, $B^n_u=D.\mathrm{div}.\mathrm{Bk}\ u$,
$h^n_u=D.\mathrm{div}.h\ u$. In the native bases use the analytic functional

$$
 M^n_u(x,r)=D.\mathrm{besS}\ u
  \big(U_u(D.\mathrm{jN}\ u\ x),V(D.\mathrm{jEE}\ r)\big).
$$

Here `besS` is the inner product of the conjugate-linear `sEE` row
with the `Pu` column on the retained type. The basis fields extend
these inputs to the complex fibers. By `LinkDIV_at` clause 4,
`BesselId` provides the common row isometry $V$, word isometry $U_u$
and $\alpha_u\ne0$. Combining its two conjuncts gives on every basis pair

$$
 \alpha_u M^n_u(x,r)=\mathrm{Bu}_u(\mathrm{jN}_u x,\mathrm{jEE}\ r)
 =\mathrm{embLL}(B^n_u(x)(r)).
$$

Thus the native augmented rank equals the native generator rank, one
if $B^n_u\ne0$, zero otherwise. This is a symbolic membership check.
Evidence clause 12 supplies eventual `NuFullF` and clause 17 supplies
`LinkDIV`. Its point clauses 1, 5 and 6 give integral image, row
fullness and the guarded native height. The field is totally complex.
Use the archive frames at its chosen embeddings and the conjugate frames
at the other embeddings. The mean log squared norm is then `HN.htMap`.
The [lemma](filtration.md) therefore filters **these native pairings**
at $h^n_u$. On the strengthened selection [#51](../period_map_rank_defect/native.md#what-the-pivot-establishes)
also gives a nonzero basis entry for *some* word, without naming the
indices or proving nonvanishing at `D.u₀`.

**First missing comparison.** No identification is supplied taking
the printed mesh, $T,T_2$, weights, shift, levels, prime labels and words
to this family. For instance the standard record already excludes
$c_h\le754$ by [Remark 7.1](../../JustRH/sec7_theta_chain.tex#L17-L39).
Fix, as hypotheses, matched data and an isomorphism $\iota:F\to K$
with $v=\mathrm{embLL}\circ\iota$, semilinear source transport $J_0$
and a single row transport $J_R$ as in [#46](../period_map_correspondence/period_map_descent.md#selected-family-and-rational-frames).
Pull back $B^n_u$ to the rational candidate
$b_u(x)(r)=\iota^{-1}(B^n_u(J_0 x)(J_R r))$.
Write $n=b_{u,v}$ and $M$ for the **printed** analytic pairing, evaluated
by the §14 integral. Even granting the transports, for a single nonzero
generator we still need, on all basis tensors $z$ with a fixed pivot $z_*$,

$$
 M(z)n(z_*)-M(z_*)n(z)=0,\qquad n(z_*)\ne0.
$$

Equivalently it suffices to identify the printed projected seed operator
with the native one up to a common scalar on this type, after the above
isometries. If a Petersson isometry takes the row and column to $d_u'$
and $f_u'$ times those native vectors, the factor multiplying $n$ is
$c_u^{-1/2}\overline{d_u'}f_u'/\alpha_u$. Zero is allowed for the
mean. For $n=0$ the one-generator test needs $M=0$. No independent
printed seed and projection comparison was found in #38's worked
example. A larger span would require the common relations in
[the analytic test](filtration.md#analytic-rows). No numerical matrix
or separating tensor for the printed data follows.

## Signed transport on printed lattices

For $b_u\ne0$ compute its content on the printed source and rows.
After the above transports, put
$a_w=\lfloor e_w z_{uw}\rfloor$, $b_w=\lfloor e_w L.\mathrm{sg}(u,w)\rfloor$.
The respective local sources are $\pi^{-a_w}\Lambda^p$ and
$\pi^{-b_w}\Lambda^n$ by §12 and `Fm.nprimeDef`, since only the
local prime survives in `DV.Iu`. Use the same normalized place via
`D.plEq`. Take $\pi^{s_w}\Lambda^p\subseteq\Lambda^n$ and
$\pi^{t_w}R^p\subseteq R^n$. Integers of either sign are allowed.
Clearing denominators in both directions for full lattices allows
$s_w=t_w=0$ off a finite set per point and word. The exponent supports
are finite as well. In identified coordinates, for $x\in\Lambda^p,r\in R^p$,

$$
 b_u(\pi^{-a_w}x)(r)=\pi^{b_w-a_w-s_w-t_w}
 B^n_u(\pi^{s_w-b_w}x)(\pi^{t_w}r)
 \in\pi^{b_w-a_w-s_w-t_w}O_w .
$$

Indeed the two inner arguments are native lattice elements and
`OneMapIntoCC` localizes. Thus $m_w\ge b_w-a_w-s_w-t_w$.
This retains credits even when the sufficient local integrality
test of [#44](../period_map_correspondence/README.md#finite-place-transport)
fails elsewhere.

* On the ordinary branch of #44, matching the Minkowski argument and
  lift count gives $a_w-b_w=-e_w m(v_p(D_\Gamma^p)-v_p(D_{\Gamma,u}^n))\le0$.
  This pays that part with $s_w=t_w=0$ **if** both directed inclusions hold.
* [#45](../period_map_correspondence/auxiliary_hecke_lattices.md)
  can give $s_w=0$ on the inactive auxiliary half under the base
  inclusion. The active Hecke product and orientation, both projected
  row lattices, type and ramified remainders and inert orbit terms
  still require comparison. The missing orbit term is flagged in
  [§16](../../JustRH/sec16_finite_correction.tex#L103-L113).

In the [frame convention](../period_map_correspondence/normalization_ledger.md),
the matrix is $X_C^{-1}B X_N$ in common rational bases. Use

$$
 c_{u,\sigma}=\|(X_C^p)^{-1}X_C^n\|_{\mathrm{op}}
               \|(X_N^n)^{-1}X_N^p\|_{\mathrm{op}},
 \qquad \delta^{\mathrm{met}}_u=2\,\mathbb{E}_\sigma\log c_{u,\sigma}.
$$

The two comparison matrices act on the left and right of the native
framed operator, respectively. The target frame is inverse transpose of the row frame.
The metric cost is separate from the rank defect. Submultiplicativity and
the local estimates give

$$
 H_{\mathrm{ad}}(b_u)\le W_u:=h^n_u+\delta^{\mathrm{met}}_u+
    2\sum_w\ell_w(a_w+s_w+t_w-b_w).
$$

**Budget test.** The extra inequality $W_u\le h_u$ remains open.
With native lattices and metrics on both sides one can take
$s_w=t_w=0$, $a_w=b_w$ and $c_{u,\sigma}=1$. This certifies the native
budget exactly as an upper bound, without comparing it to the printed one. For fixed generic map and metrics,
replacing $\Lambda^p$ by $N^p$ subtracts $a_w$ from each content order.
Both $H_{\mathrm{ad}}$ and every source slope therefore gain

$$
 2\sum_w\ell_w a_w=2\sum_p g_p\log p+\mathcal L-E_u-R_u,
 \qquad R_u=2\sum_w\ell_w\{e_w z_{uw}\}.
$$

This uses $\sum_{w\mid p}e_w\ell_w=\log p$ and the signed floor even
for negative exponents. Relative to the saturated base, §12 also
subtracts $2\sum_w\ell_w k_{uw}/d_u$ for pre-rescaling colengths.
The $\tau_p$ part of its bound converts gross gain to $\Gamma$.
Neither colength nor the existing rescaling is an extra operator charge.

For [§15](../../JustRH/sec15_heights.tex#L37-L139) the prescribed offset is

$$
 H_{15}=\max_u(t_u+A\log T_u),\quad
 t_u=-A\log T_u-c+e_{P,u}+e_{{\mathrm{fr}},u}+\sum_j e_{K,j,u}
 +\sum_{j,\rho}\left(\sum_i\phi(\nu_{j\rho i})-b_{j\rho}-n_{j\rho}\ell\right).
$$

Here the pairing supplies $-A\log T_u$, the kernels supply the degree
sum, and the inverse row factors supply $-c-b_{\mathrm{fr}}$ before the
hook bound. The common row factor cancels the opposite target slope
change with fixed lattice. A lattice change still needs its determinant
index. Keep the signed target estimate, degree remainders and uniform
allowances of §15. For a nonempty set of nonzero candidates test

$$
 \max_{b_u\ne0}(W_u+A\log T_u)\le H_{15}
 \le \mathcal L+H_\Omega-\mu(C^p)+e_4 .
$$

For several generators include all used nonzero ones in the left
maximum. If none are used omit the left test. The right test covers
**all** words, including those with zero printed composite. Clause 7 only bounds
$\mu(C^n)+h^n_u-L.\mathrm{Fo}\le L.\mathrm{MAIN}(u)+E^n_u$
with its two explicit errors. To certify the outer inequality from it,
one needs an upper bound $e_4$ on

$$
 L.\mathrm{MAIN}(u)+E^n_u+A\log T_u-H_\Omega
 +\mu(C^p)-\mu(C^n)+L.\mathrm{Fo}-\mathcal L+W_u-h^n_u .
$$

Even this would allow a choice of offset without proving domination by
the prescribed $H_{15}$. Averages and the native spread do not give
the missing maximum. An over-budget upper estimate is inconclusive.

## Independent test of Hypothesis 13.1

Evaluate $p(x,r)=P_u(K_{m,u}\cdots K_{1,u}x)(r)$ on the effective
chain image and every projected base row. The [native formula (2)](../period_map_correspondence/period_map_descent.md#the-two-composites)
uses `col`, `evz`, `lowerMap` and `period` with the orthogonal
section `sec` at `mu0`. It follows using `BuRational` and
`(Fm.ties x i).bu_def`. Equality up to one scalar requires the cross
differences above with $p$ replacing $M$, including across blocks.
This requires the actual printed evaluation with its class and volume
weights. [Long §15](../../manuscript/sec15_heights.tex#L786-L805)
assumes the factorization and evaluation bound. The [Unified
comparison](../period_map_correspondence/unified_terminal/README.md#1-data-before-scalars)
rules out a literal substitution by rank and field degrees.
The §14 relation $M=\kappa_u p$ cannot recover $p$ when $\kappa_u=0$.

For $p,n\ne0$, after proportionality, the fixed pivot ratio
$p(z_*)/n(z_*)$ must belong to $v(F^\times)$ on rational basis tensors.
This is necessary by rationality of both entries and sufficient by
multiplying $b_u$ by the preimage $\lambda$. With that descent and
$J=J(b_u)$, the remaining two clauses are **equivalent** to

$$
 I=\lambda J\subseteq O,\qquad
 H_{\mathrm{ad}}(b_u)+2\log\mathrm{N}(I)/d\le h_u .
$$

Indeed $I$ is the exact content and the left side in the inequality is
$h_\infty(\lambda b_u)$ by the product formula. Integrality makes its
extra term nonnegative. For slack in $[0,2\log(2)/d)$ the only possible
norm is one, forcing $I=O$. Some scalar can do this exactly when $J$
is principal. The prescribed scalar must itself generate $J^{-1}$.
At equality norm two is also allowed if realized in the ideal class.
Negative slack excludes every integral rescaling. See the
[nonprincipal example](negative_controls.md).

A proved zero $p$ descends and meets the guard and inclusion directly.
If $n=0$, check $p$ independently. A nonzero $p$ then rules out this
comparison only. The missing printed evaluations preclude a verdict
on the actual scalar, its ideal or a violation of 13.1.
