# The base maximal slope from the Fock pairing

For the base model of JustRH §15, the normalized Fock pairing yields
$\mu_{\max}(M_u)\le C_\varepsilon N_Ta x^\varepsilon$ when the finite span
of products of minors and the archimedean forms are transported by the
same polynomial functor from the integral hermitian lattices. It suffices
to compare the squared norms in one direction, with a uniform logarithmic
cost of this order. The first comparison needed for the prescribed
$M_u$ is between its class metrics and those induced by the global
hermitian forms on the very lattices used at the finite places.

The base is `1d45f30cc37c442eca003329219b623c5df8e90c`, the common
`main` of the fork and upstream after fetching. It contains PRs #22,
#28 and #35, the mass-formula proof in PR #31, and the introduction
correction in PR #33. Issues #16, #29, #30 and #34 were open in the
GitHub listing. The maximal-slope statement is the middle inequality
of (K8) in `r6:R6:def:record`; (K7) concerns the auxiliary primes.
The long manuscript already describes a maximal-slope argument at
`r4:R4:Mmax`, and the archive has a proof for its own lattice.
The deduction here works directly with the span of products of
minors in the corrected JustRH model. It uses the doubled degree
convention of the [period index audit](../period_integrality_cost/README.md)
and the conjugate-place convention of the [twisted discriminant audit](../twisted_discriminant/README.md).

## Integral hermitian forms

Let $F$ be the common coefficient number field, with an involution
$z\mapsto\bar z$ acting as complex conjugation at each embedding in
the metrics. In the application $F$ contains the CM field $E$ through
the coefficient embeddings $\rho$. We require those embeddings to
respect the involutions. The proof uses all embeddings, counting both
members of a complex pair with conjugate metrics. Write $n_F=[F:\mathbb Q]$.
In the doubled convention of JustRH §3 and the long manuscript
`r4:R4:slope`, $\mu(S)=2\deg(S)/(n_F\operatorname{rk}S)$, where
$\deg$ uses logarithms of norms. For a totally complex field the long
manuscript also writes this as $\degh(S)/((n_F/2)\operatorname{rk}S)$.
Its sum of log Gram determinants over one embedding per complex pair
equals the sum of log determinant-line norms over all embeddings.

Let $A$ be a finite projective lattice with a global hermitian form
$h$, positive at every infinite place, and metrics induced by it.
Suppose $Dh(A,A)\subseteq\mathcal O_F$ for a positive integer $D$.
For any nonzero submodule $S\subseteq A$ of rank $r$, write
$\det S=I x$ with a fractional ideal $I$ and rational generator $x$.
This determinant line uses the form induced on the span of $S$. With
$g=h_{\det}(x,x)$, the degree formula is
$$
\mu(S)=-\frac{2\log N(I)+\log |N_{F/\mathbb Q}(g)|}{n_Fr}.
$$
Indeed, the finite part of the unnormalized degree is $-\log N(I)$
and the infinite part is $-\tfrac12\sum_\sigma\log\sigma(g)$.
The determinant of $Dh$ gives the ideal containment
$D^r g\bar I I\subseteq\mathcal O_F$. The norm of this nonzero
integral ideal is at least one, and its logarithm is
$n_Fr\log D+\log|N_{F/\mathbb Q}(g)|+2\log N(I)$.
This proves $\mu_{\max}(A)\le\log D$. The submodule $S$ can be
nonsaturated. A scalar $D$ on squared norms changes the doubled slope
by $-\log D$.

For a split place $w$, the exponent of $\bar I I$ is the sum of the
exponents of $I$ at $w$ and $\bar w$. The conjugation in the first
slot transports the first lattice from $\bar w$ to $w$. In particular,
on $I$ with form $g\bar x y$ the hermitian dual is $g^{-1}\bar I^{-1}$.
For a field extension of degree $e$ with pulled-back metrics,
$N(I\mathcal O_{F'})=N(I)^e$ and the element norm in the displayed
formula also raises to the $e$th power. The normalized determinant-line
degree is preserved. The integral-pairing bound applies directly to
submodules over the larger field.

If the actual squared norms on the same finite lattice dominate
$e^{-\gamma_v}$ times those induced by $h$, with $\gamma_v\ge0$, the
determinant of the actual Gram matrix on a subspace of rank $r$ is at
least $e^{-r\gamma_v}$ times that of the reference form. This follows
by conjugating the two matrices by the inverse square root of the
positive reference matrix and bounding the eigenvalues below. The
maximal-slope bound increases by at most the normalized embedding
average of $\gamma_v$. A class weight, for example $1/|\Gamma_{c'}|$
on squared norms, contributes $\log|\Gamma_{c'}|$ when present at
every place. The lattice identification is needed for this comparison.

## The span of products of minors

Let $Q$ have rank $k$ and an integral global pairing. Put
$U=Q^{\oplus k}$ with the orthogonal sum pairing, one copy per column.
In a basis $(q_a)$ the variable $X_{aj}$ represents $q_a$ in copy $j$.
Thus $g$ acts by $X_{aj}\mapsto\sum_b g_{ba}X_{bj}$, the transpose
row substitution. The diagonal acts with positive row weights, and
an upper unitriangular matrix adds earlier rows to later rows in
this substitution. It fixes the leading minors. This is the covariant
construction on $Q$ used here. If coordinates on a different lattice
arise by inverse transpose, that dual transport must be made before
using this construction.

On $\operatorname{Sym}^d U$ use the permanent pairing
$$
h_{\mathrm{Fock}}(v_1\cdots v_d,w_1\cdots w_d)
 =\sum_{\sigma\in S_d}\prod_{i=1}^d h_U(v_i,w_{\sigma(i)}).
$$
It is sesquilinear and symmetric separately in the arguments in each
list, so descends from the tensor power to the symmetric algebra
without division. Conjugation of the values interchanges the lists
and replaces $\sigma$ by its inverse. The pairing is integral,
functorial for isometries, and becomes diagonal with entries
$\alpha!$ on the monomials of an orthonormal basis. A permutation
contributes one precisely when it matches the variables, giving
$\prod_i\alpha_i!$ matches. This also proves positivity and gives
the form on any column multidegree. The pairing is $d!$ times the
metric obtained from the averaged symmetric tensor embedding.

For $1\le s\le k$ there is an equivariant map $\bigwedge^s Q$ to the
polynomial module obtained by alternating the $s$ vectors in the
first $s$ column copies. For basis exterior products the image is
exactly the minor with the corresponding row set and first $s$
columns. Multiply these maps with multiplicity $\nu_s-\nu_{s+1}$
for each $s$, and take the image inside the symmetric algebra. In
each local basis it is precisely the span $W_\nu(Q)$ of JustRH §11.
These maps commute with flat base change, and their naturality
gives the integral changes of basis of that section. The image is
a finite projective lattice in its span, with the restricted pairing.
There is no divided-power or fractional structure implicit in
this image construction.

In an orthonormal frame put
$hw_\nu=\prod_s\Delta_s^{\nu_s-\nu_{s+1}}$ for the leading minors,
and $D_\nu=h_{\mathrm{Fock}}(hw_\nu,hw_\nu)$ there. This is the
highest vector and normalization of the long manuscript
`r4:R4:std`. Its norm is the same in every orthonormal frame by
unitary invariance. Consequently the global pairing
$h_{\mathrm{Fock}}/D_\nu$ induces the normalized norms transported
from those frames, with squared norm one on the standard highest
vector. Normalizing a highest vector in a nonorthonormal integral
basis would instead insert a basis-dependent scalar. For example
in degree two the norm of $q_1^2$ is $2h(q_1,q_1)^2$.
The factor $D_\nu$ is the norm of one standard highest vector, as
distinct from $c_\nu=D_\nu/\prod_i\nu_i!$ and a full Gram determinant.

Write $d=|\nu|$. Each minor has coefficient sum in absolute value
at most $s!\le k^s$. The corresponding sum for $hw_\nu$ is at most
$k^d$, since $\sum_s s(\nu_s-\nu_{s+1})=d$ and coefficient sums
are submultiplicative. The product of factorials of any degree-$d$
monomial is at most $d!$. Therefore
$$
1\le D_\nu\le d! k^{2d},\qquad
\log D_\nu\le d\log d+2d\log k
$$
with $D_\nu=1$ and bound zero in degree zero. The diagonal start
of each leading minor gives a nonzero polynomial. This proof
uses the coefficient norm directly and needs no hook formula.

## Determinant twists and the class sum

For the signed weight $\lambda$ the local basis transitions in
JustRH §11 are those of
$W_\lambda(Q)=W_\nu(Q)\otimes(\det Q)^{\lambda_k}$,
with $\nu=\lambda-\lambda_k\mathbf1$. The inverse line with its dual
metric is used for a negative exponent. Orthonormal frames give
a determinant generator of norm one, so this metric convention
preserves the highest-weight normalization of the polynomial factor.

For the base fields $[E:\mathbb Q]=2f$, the given index
$[L_{c'}^\#:L_{c'}]=T_u^{2f}$ and duality give
$-2\deg(L_{c'})=2f\log T_u$. Thus $\mu(L_{c'})=-\log T_u/k$, and a
metrized base change gives $\mu(\det Q_{c',\rho})=-\log T_u$.
Integrality of the pairing is preserved under such a base change
as it extends the integral pairing on $L_{c'}$. The involution
condition identifies the base-changed pairing at each infinite
place with the pulled-back metric.

Take the tensor product of the polynomial pairings over $\rho$
before applying the integral-pairing bound. The product of the
unnormalized forms takes integral values on the tensor lattice,
and $\prod_\rho D_{\nu_\rho}$ clears the normalized form. The
determinant twists combine into one invertible metrized line.
Tensoring by this line and its inverse gives inverse
correspondences on submodules, because the line is invertible
and flat. On determinants of rank-$r$ submodules the twist is
the $r$th power of the line, so every slope shifts by its slope.
It follows that the maximal slope of the class tensor product
is at most
$$
\sum_\rho\log D_{\nu_\rho}
  -\log T_u\sum_\rho\lambda_{\rho,k}
\ \le\ \sum_\rho\log D_{\nu_\rho}
  +\log T_u\sum_\rho(-\lambda_{\rho,k})_+ .
$$
This computes the cost of the determinant twists once. There is
no maximal-slope tensor inequality in the argument.

An invariant lattice with the induced metric is a submodule
and inherits the upper bound. For an orthogonal sum of two
lattices, intersect a submodule with the first and project it
onto the second. The sequence onto the projection is exact
with projective quotient; determinant degrees add with the
quotient metric. Orthogonality makes the norm on the image
from the second summand at most the quotient norm. Thus the
degree of the original submodule is at most the sum of the
degrees of the two comparison submodules. Dividing by rank
gives the maximum of the summand bounds, and each summand
gives the reverse inequality. Iterating ignores zero summands
and introduces no cost for the number of classes. If each
invariant summand's actual metric dominates its reference
form up to a place-dependent factor, add the largest class
average of the logarithmic costs to the displayed bound.

The extra mean-slope hypothesis on invariants in
`hyp:height-base` is separate. The upper bound uses the inclusion
with induced metrics, even for a nontrivial stabilizer.
The triviality proof for the auxiliary-prime level in
`prop:height-prime` concerns that specific level, whose
identification with $M_u$ remains open.

## Exact controls

* Over $\mathbb Q$ the line $\mathbb Z$ with squared norm $g$ on $1$
  has slope $-\log g$, and its sublattice $3\mathbb Z$ has slope
  $-\log g-2\log 3$. This gives the integral examples $g=1,D$ and
  equality in the scalar bound for $g=1/D$. The finite lattice
  $\mathbb Z$ with reference pairing $1$ can be given squared norm
  $2^{-n}$, producing slope $n\log 2$ if the metric comparison is dropped.
* Over $\mathbb Q(i)$ take $I=(2+i)^2(2-i)^{-1}\mathbb Z[i]$. At the
  split prime $5$ its exponents are $(2,-1)$, and
  $(1/5)\bar I I=\mathbb Z[i]$. The form $(1/5)\bar x y$ gives
  $I^\#=I$ and slope zero. The expression $(1/5) I I$ has
  valuations $(3,-3)$ and would give the wrong integrality test.
  With form $(2/5)\bar x y$ instead, $N(I)^2|N(2/5)|=4$ and the
  slope is $-\log 2$. After base change to $\mathbb Q(i,\sqrt 2)$
  the product of norms becomes $16$ with the same normalized slope.
* For the degree-two monomials $x^2,xy,y^2$ with variable Gram
  matrix $\left(\begin{smallmatrix}2&1\\1&2\end{smallmatrix}\right)$,
  the Fock Gram entries by rows are $(8,4,2),(4,5,4),(2,4,8)$.
  For instance $h(xy,xy)=2^2+1^2$ and $h(x^2,x^2)=2!2^2$.
  The vectors $(1,1,0),(1,0,1)$ give the same variable form in a
  rational orthonormal ambient space. Expansion there checks these
  entries and the degree-three entries independently of the
  permanent sum, also in the unimodular basis $x,x+y$.
  On the dual of the lattice with Gram $(1,5)$ the second
  generator has squared norm $1/5$, so its square has Fock norm
  $2/25$ and the integral-pairing premise fails.
* A row of size $d$ has highest vector $X_{11}^d$ and norm $d!$.
  The single-column partition of height $s$ has a determinant
  with $s!$ distinct monomials, each with factorial weight one,
  giving norm $s!$. For rank two, squaring that determinant has
  three monomials, with Fock contributions $4,4,4$. For rank
  three, $X_{11}\Delta_3$ has two monomials with factorial weight
  two and four with factorial weight one. Its norm is eight.
  Exact expansions check these and further small cases against
  the bound and the hook expression of the long manuscript.
* In rank two and weight $(2,0)$ the normalized Gram diagonal
  of the minor span is $(1,1/2,1)$ in the monomial basis.
  The Weyl lattice uses twice the middle vector and its diagonal
  is $(1,2,1)$. Their mean slopes are $\log 2/3$ and
  $-\log 2/3$, and their maximal slopes are $\log 2$ and zero
  by the orthogonal-sum formula. The inclusion raises maximal
  slope on passing to the larger lattice.
* For $Q=\mathbb Z^2$ with Gram $(1,T)$, $T\ge2$ an integer, the
  dual index is $T$ and $\mu(\det Q)=-\log T$. In degree two the
  unnormalized norms are $(2,T,2T^2)$ and the standard divisor
  is two. A twist by an integer $j$ multiplies the normalized
  diagonal by $T^j$ and shifts the slope by $-j\log T$.
  A determinant-only weight has $D_\nu=1$. The degree-two and
  degree-three single-row factors in rank three have normalized
  monomials of squared norms $1/2$ and $1/6$, giving $1/12$ on
  their product. Rescaling an induced invariant metric by $1/2$
  costs $\log 2$. Two norm-one coordinate lines in a nonorthogonal
  metric with off-diagonal entry $3/4$ would give slope $\log 2$
  on their difference. This tests the orthogonality premise.
