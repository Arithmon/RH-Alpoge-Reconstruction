# The base maximal slope from the Fock pairing

For the base model of JustRH §15, the normalized Fock pairing yields
$\mu_{\max}(M_u)\le C_\varepsilon N_Ta x^\varepsilon$. The norms
specified by the base hypothesis agree with the permanent pairing
transported from the metrized input lattices. The comparison is
internal to that model; its realization by the prescribed theta
family remains the open base hypothesis. The tensors carry the
pairing over the CM compositum of the base embeddings. Metrized base
change transfers their maximal slopes to the full coefficient field.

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
$-2\deg(L_{c'})=2f\log T_u$. The pairing identifies the hermitian
dual with the conjugate of the module dual isometrically; summing
over embeddings removes the conjugation from the degree formula. Thus $\mu(L_{c'})=-\log T_u/k$, and a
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

## The metrics in the base hypothesis

The existing base hypothesis describes a metrized orthogonal sum.
Its factors are the polynomial lattices of §11 applied to the
metrized base changes $Q_{c',\rho}$. The Fock convention of the
long manuscript at `r4:R4:schur` uses orthonormal frames of the
input metric. The mean-slope proof in JustRH already uses that
convention to transport the normalized form and equip the Weyl
and minor lattices with the same metrics. The restriction to
invariants uses the norms of the tensor product.

Here is the transport on the minor lattice itself. At an embedding,
let $B$ be the matrix of the chosen $Q$-basis in an orthonormal
frame, with basis vectors as columns. The variable Gram matrix is
$B^*B$. On products of generators, the permanent of the entries
of $B^*B$ is exactly the pairing of the images under
$X_{aj}\mapsto\sum_b B_{ba}X_{bj}$ in the standard Fock form.
By Cauchy--Binet the same substitution is the basis change of the
minor span in §11. Including $\det(B)^{\lambda_k}$ on the
polynomial agrees with the determinant-line factor in that basis
change; in squared norms it contributes $|\det B|^{2\lambda_k}$
for either sign. Changing the orthonormal frame acts by a
unitary substitution, and the determinant factor has modulus
one. Dividing by the squared norm $D_\nu$ of the standard
highest vector therefore gives the stated normalized Fock norm
in every frame. This proves equality of the pairings on the
specified finite model at every embedding.

Class weights enter the theta sum in JustRH §7 and the edge
sums in §11, where the weights are reciprocals of stabilizer
orders. The base hypothesis equips its orthogonal invariant
summands with the normalized Fock norms of its tensor factors.
The theta and edge weights do not occur in that metric
specification. The corresponding source calculation includes
a class weight in `termN`, and `weight_level_zero_eq_one`
removes it for the archive's trivial stabilizers in the
level-zero comparison. The present slope argument only uses
inclusion of the invariant lattice with its induced metric.
For a realization with a separate inverse stabilizer weight
on squared norms, the cost would be $\log|\Gamma_{c'}|$ as in
the general comparison above. Such a weight would have to be
accounted for when identifying that realization with the
base hypothesis. This makes no inference about the level
of the prescribed $M_u$.

Normalizing a single vector would be insufficient without the
specified Fock form. For example take $Q=\mathbb Z[i]^2$ with
Gram matrix $\operatorname{diag}(1,T)$, $T\ge2$ an integer, and
weight $(2,0)$. The dual index is $T^2$, and the normalized
Fock Gram matrix on $x^2,xy,y^2$ is
$\operatorname{diag}(1,T/2,T^2)$. Replace it at both embeddings
by $\operatorname{diag}(1,T/(2R),RT^2)$ for $R>0$.
This preserves the finite lattice, the norm of the highest
vector and the mean slope, even with a trivial stabilizer.
The line spanned by $xy$ now has slope $\log(2R/T)$, which
is unbounded as $R$ varies. The replacement form fails the
Fock transport above, so this is a counterexample to using
highest-vector and mean-slope data alone.

## Descent of the class tensor

Let $\iota_\rho:E\to F$ be the embeddings used in the base
hypothesis and $E_0$ the compositum of their images inside $F$.
In general, after fixing an embedding into $\mathbb C$, ordinary
conjugation preserves each CM image, so it preserves $E_0$.
Every embedding of $E_0$ into $\mathbb C$ intertwines conjugation
on each generating field, hence on $E_0$. The fixed field is
totally real, and the involution is nontrivial since $E_0$
contains a CM image. Thus $E_0$ is CM. In the actual construction
$E/\mathbb Q$ is Galois by JustRH §4, and all its images in $F$
already coincide.

Construct each variable lattice over $\mathcal O_{E_0}$ by base
change of $L_{c'}$ along $\iota_\rho$ with image in $E_0$.
Integrality of the hermitian pairing follows from
$L_{c'}\subseteq L_{c'}^\#$, and its archimedean metrics are
the pullbacks of the original metrics. Base change further to
$F$ gives the given metrized $Q_{c',\rho}$ by transitivity.
The exterior and symmetric powers commute with base change.
Since $\mathcal O_F$ is torsion-free and therefore flat over
the Dedekind ring $\mathcal O_{E_0}$, the image of the
alternating-column product map commutes with this extension.
This gives the exact $W_{\nu_\rho}(Q_{c',\rho})$ at the finite
places. The determinant-line twists commute with extension,
including the duals of the determinant lines, which are finite
projective of rank one. Both constructions commute with taking
the class tensor product.

At an embedding $\sigma:F\hookrightarrow\mathbb C$, the
identification of the complex spaces over $\sigma$ and over
$\sigma|_{E_0}$ takes the variable metrics to one another.
The permanent and the signed determinant twist use exactly
those metrics and a standard rational normalization scalar.
This identifies the whole class tensor with the metrized
pullback from $E_0$ at every infinite place as well. In
particular, $\sigma$ and its complex conjugate carry
conjugate norms, regardless of whether $F$ itself has an
involution. The argument applies to the whole class tensor
before taking invariants. It therefore needs no descent of the
stabilizer action or of its invariant lattice.

Proposition 1.2 of Bost and Chen applies to a finite projective
lattice with these conjugation-compatible archimedean norms
and to its pullback by a finite number-field extension. It
preserves the Harder--Narasimhan filtration after scalar
extension and preserves each of its normalized slopes. Their
degree sums logarithms of norms over all embeddings and
divides by the field degree. The slopes here are twice theirs,
so the same invariance holds for $\mu_{\max}$. Apply it to
each full class tensor, then bound the invariant sublattices
over $F$ by inclusion. [Published Proposition 1.2, p. 439][bost-chen-print]
· [arXiv version, §1.3][bost-chen-arxiv]

For example, $F=\mathbb Q(i,\sqrt[3]{2})$ with the real cube
root in its chosen embedding contains the CM field $\mathbb Q(i)$
but admits no involution inducing conjugation at all embeddings.
One would have to fix $\sqrt[3]{2}$ in the chosen embedding,
whereas an embedding sending it to a nonreal root of $X^3-2$
would require the involution to exchange that root with its
conjugate. The class-tensor construction and the slope comparison
still apply over such an extension. As a control on the word
“metrized”, extend the trivial line from $\mathbb Q(i)$ to this
field and replace its squared norm by $R^{-2}$ on one complex
pair and by $1$ on the two others, with $R>1$. The finite
lattice remains the scalar extension and the norms still
respect conjugation, but the doubled slope becomes
$\tfrac23\log R$. This metric is not a pullback and the
invariance proposition does not apply to it.

[bost-chen-print]: https://webusers.imj-prg.fr/~huayi.chen/Recherche/bost_chen.pdf#page=4
[bost-chen-arxiv]: https://arxiv.org/pdf/1203.0216#page=5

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

## The bound on the selected words

Fix $0<\varepsilon<1/52$, the node and word exponents of JustRH §7,
and the same selected mesh points, windows, sets $T_2,T$ and shift
$u_0$ as in §18. Put $L=x^\varepsilon$, $b=e^L$, $a=xb$ and
$b'=a/Z$, with $Z=\exp(x^{\varepsilon/3})$. At every top the
shift $u_i-(k+1)/2+i$ gives $\lambda_{\rho,1}=a_t$ and
$\lambda_{\rho,k}=-b_t$. At a non-top the bottom weight is
$k/2-1\ge0$, also for $k=2$. Dominance and integrality follow
from the strict ordering of the half-integers with gaps at
least one, and even $k$. The other top entries and all non-top
entries have absolute value at most $3S_c+k$, where $S_c=4k\Delta$.
This is at most $b'$ for large $x$ because $\Delta$ is polynomial
and $\log b'=L+\log x-x^{\varepsilon/3}$.

Thus $d_\rho=|\nu_\rho|$ is at most $2a+3kb'$ at a top and
$2kb'$ elsewhere. These bounds use $a_t\le2a$ and $b_t\le2b'$
and hold also when the set of intermediate indices is empty.
Consequently
$$
\sum_\rho d_\rho\le 2N_Ta+3fkb',
\qquad
\sum_\rho(-\lambda_{\rho,k})_+=\sum_{t\in T}b_t\le2N_Tb'.
$$
The field choice gives $n<2x^{2+8\varepsilon}$ and $f=2n$.
Section 5 gives $1\le N_T\le n$ for large $x$ and §6 gives
$m\le x^{1/2+\varepsilon/2}$. The rank choice cited in §7
(long manuscript `ranks`) gives $k\le2x^{9/2+10\varepsilon}\le x^5$
for sufficiently large $x$. Proposition `prop:height-prime`(v)
gives $0\le\log T_u\le22mL$ on the selected words. For every fixed
power $C$, $x^C/Z\to0$ at fixed $\varepsilon$, because
$x^{\varepsilon/3}/\log x\to\infty$. Hence $fkb'=o(N_Ta)$
and $fmb'=o(N_Ta)$. Also $k/Z\to0$, so $d_\rho=O(a)$
individually and $\log\max(1,d_\rho)=O_\varepsilon(L)$.
The estimates give $\sum_\rho\log D_{\nu_\rho}=O_\varepsilon(N_TaL)$
and a determinant contribution $O_\varepsilon(mN_Tb'L)$.

If the only extra metric factor is $1/|\Gamma_{c'}|$ and
$\Gamma_{c'}$ acts faithfully on the underlying $L_{c'}$, then
$\log|\Gamma_{c'}|=O((fk)^2)$ suffices. Indeed the kernel of reduction
modulo $3$ in $\operatorname{GL}_{2fk}(\mathbb Z)$ has no nontrivial
torsion. For a prime-order element $1+3^tB$ with $B$ nonzero modulo
$3$ and $t\ge1$, expansion modulo $3^{t+1}$ excludes order prime
to $3$. Expansion modulo $3^{t+2}$ excludes order $3$ by retaining
$3^{t+1}B$. Thus the finite group injects into a group of order
at most $3^{(2fk)^2}$. This cost is $o(N_TaL)$ by the size of $b$.
This observation requires the specified factor and faithful action.
A different metric comparison must supply its own bound.

For fixed $\varepsilon$, the size threshold may depend on the fixed
word exponent and the window parameters of the construction. All
bounds above apply uniformly to the words of the selected shift
at each sufficiently large mesh point. The polynomial and determinant
estimates give the required upper bound with the induced Fock
metrics. For the base model the class metrics are already specified by both
operations in the hypothesis, scalar extension of a metrized
lattice and normalized Fock transport. The class comparison has
zero discrepancy, and the field-extension argument preserves the
resulting bound over $F$.

The base lattice here is the $M_u$ of §12 whose saturated sublattice
has induced metrics before the finite rescaling to $N_u$.
Section 13 bounds the spread through this same maximal slope.
In §18 the mean bound gives $-\langle\mu^M_u\rangle\le e_7$,
and the independent bound on $\log(\max_u T_u/\min_u T_u)$
is still needed in the displayed sufficient estimate for $V_M$.
The target cutoff $s+\mu_{\max}(R)$, coefficients of the budget
and window selection retain their existing hypotheses. Condition
(K8) of the long manuscript uses $C_\ast N_Ta\Lambda_a$ for the
maximal slope together with lower and upper slope conditions on
$M_u$ and $N_u$. Its record hypothesis also ranges over all shifts
in the indicated set at every point of the window, with the same
constants, for each primitive character and fixed sufficiently
small $\varepsilon$. The argument here supplies just the maximal
slope contribution for the chosen RH words, subject to the stated
base hypothesis. (K7), including the spread of auxiliary primes,
is a separate condition.

## Comparison with the pinned archive

The source pin is `40e56bab026552e089d7afcfeff08d2defb9c005`.
Thirty-one files in this trace were compared byte for byte with their
Git objects. The [passage ledger](../../review/passage-ledger.tsv)
records the base slope comparison at P51 and the auxiliary
counting at P50. The [source-name review](../../review/issue3-source-name-review.md)
distinguishes the original and community pins. The existing literature
entry for Weyl branching records the transpose convention. The cap
on $D_\nu$ here is elementary, so no Capelli or representation-duality
citation needs to be upgraded.

| Comparison | Original source and conventional argument | Status for JustRH |
| --- | --- | --- |
| The level-zero lattice and word | The object bounded is `((D.fm u).lat 0).muMax`. In [`FlipTwoThree.lean`, lines 369–437][colval], `ColVal` uses one class evaluation map `co` for both `fin` and `inf`, with finite bases for its `Q` and the real majorant of the same lattice. `PColFin.localization_lattice_eq` gives the local transport on class bases. | This identifies the source object internally. The class representatives, finite level and evaluation map still need to be identified with the $M_u$ used in §§12 and 15. |
| Finite coefficient lattice | `IntSpanAt` uses tensor products of `delSq ℤ` and `actAll` with the inverse matrix of a local basis. [`DataCoeff.lean`, lines 17–71][coeff] defines `delSq` by `weyl`, which is generated by divided row operators in `GradedWeylDivisibility/StatementA.lean`. The latter file defines products of minors separately. | JustRH assumes the span $W_\lambda$ and already distinguishes it from this Weyl lattice. Even with the same rational representation, the finite equality cannot be inferred. |
| Variable pairing and field | The class form is `(D.sp.X 0).hT` over the CM field `D.host.E`. `dualSub` requires $h_T(L,x)$ integral, and `LatT` requires containment and the stated additive index. `columnHypotheses` records total complexity, positivity, degree $2f$ for the base field and the finite place transport. | Integrality on $L_{c'}$ follows from the dual inclusion in §15. The permanent form supplies integrality on the covariant variable module after hermitian base change. The variable pairing is defined over the CM compositum of the images of $E$, and its norms extend to the coefficient field. |
| Finite base change and archimedean isometry | `ColBase_exists` and `base_exists` in [`StandardIntegralLatticeExists.lean`, lines 826–855][colbase] construct `bc_L` and `bc_norm` from the class form. `rhoC` in `SigDEqStar.lean` uses the host embedding composed with the CM conjugation and the selected automorphism, and `rhoC_conj` verifies the relation with the complex label. `TransposeBaseMatrixInfinity.finCo_of` supplies the finite clause with its inverse and transpose transports. | The archive checks both comparisons for its chosen map and field `D.what₂.LL`. The words “metrized base changes” describe the pullback on $Q$. Its polynomial transport gives the normalized Fock metrics in the base hypothesis. Identifying that model with the selected realization remains part of the hypothesis. |
| Highest vector and determinant line | `DomWeight.natW` subtracts the last entry and `extremal` is the leading-minor product. `nfAll` divides by the product of its standard Fock squared norms, and `PColInf.majorant_lattice_eq_sum` uses inverse complex frames and swaps the arguments to put the form in the second-linear convention. `actAll` multiplies by determinants to the signed bottom powers. `PacketOfFrameDegree.classMapT_of` combines the norm of the fractional determinant ideal and the archimedean determinants via `q_frame_degree` and `q_lattice_slope`. | This verifies the sign and representation conventions in the source. The direct calculation for $W_\lambda$ uses the corresponding signed line on the prescribed $Q$, with its metric and finite identification explicit. |
| Stabilizers and class metric | `colRest_of_fin` invokes `inf_coT` of [`WeightLevelZeroEqOne.lean`, lines 25–120][weights] with trivial stabilizers from `adm3`. `weight_level_zero_eq_one` removes the inverse stabilizer weight; `latT_of_sym` supplies the index and integral containment for that level. In [`ThirdPropositionOfClass.lean`, lines 13–90 and 93–109][class], the projections preserve the lattice and the sublattices are orthogonal. | This does not identify the level in `hyp:height-base`. For induced invariant metrics a nontrivial stabilizer causes no cost. Any different class normalization enters the stated norm comparison. |
| Assembly and uniformity | The archive applies the bound on each `ColVal D u` and obtains `SlopeMaxOpenPart D 4`. Its family statement concerns all available words for each record, and `SlopeMaxB.boundB_of_sel` obtains a polynomial-in-$x$ times $b$ bound from the selected family and its auxiliary-prime hypothesis. | The result here has the JustRH order $N_TaL$ and requires the same upper comparison uniformly on its selected words and windows. It supplies no additional family existence or selection statement. |

The archive slope is the doubled degree convention. In
`HarderNarasimhan/StatementPl.lean` the slopes `muDef` and
`muMaxDef` double the raw lattice slopes and add
$-\log 2+\log|\operatorname{disc}F|/[F:\mathbb Q]$. Concretely, `PMuFrames.mu_of_frames` writes rank
times slope as minus the average log Gram determinant minus twice
the finite sum with weights $\log N\mathfrak p/[F:\mathbb Q]$.
This is the frame formula for the determinant-line normalization
above, using all embeddings in the degree convention.

The proof suppliers in the active route start with
`PStmtFree.slopeMaxGiven_free`. It applies `slopeMaxGiven_of_class`
to `slopeMaxClass_of_map`, with `class_map_of_archimedean` and
`class_map_archimedean` providing the coefficient map from each
class to a Fock monomial lattice with a fractional ideal. The short
vectors lie in the hermitian dual of the class lattice and are
provided by `shortDual_holds`. The explicit class bound, with
$v=\mathrm{rd}_E/2$, has terms
$$
|\nu_\tau|\log(4k^4v^2)+\log c_{\nu_\tau}
  -\lambda_{\tau,k}\log T_u .
$$
Here `muMax_le_mon` supplies the bound on monomial slopes and
`class_map_of_archimedean` averages the logarithm of the short-basis
cost over embeddings. Hook and size estimates give
`slope_inequality_constant_four` and `slope_inequality_family_four`.
The factor four in that statement is on the term
$|\nu_\tau|\log(kv)$. It is neither the Fock normalization scalar
nor the constant $C_\ast$ of the long record. The selected-family
consumer `SlopeMaxB.slopes_of_values` uses this route and
`slopes_family_of_column_values`, and `slopes_of_sel` obtains
the column comparison by `tCV_of_ties` from the selected
record. `colValOfTiedS_holds` supplies the immediate comparison
from `ColsTiedSym` and `adm3` through the class and frame ties
in the table. [Class coefficient estimate][classmap] · [Slope supplier][pstmt] · [Family consumer][consumer]

The related `Columns/ColForms.lean` model has `MfL = ColL u 0`
with `ColL = intDel`. Its `colVal` uses `roundPk` and
`delAtr` on the decorated lattice `Lsh`, so its variable
lattice `EEC` is `dualFr (tauLat ... Lsh)`. The definition
of `dualFr` in `CoefMod.lean` is a bilinear coordinate dual;
the action `rhoVr` uses inverse transpose and the pairing
`pairVr` uses the inverse-transpose Gram. In the standard
Gram-one coordinates `colValH_eq_tenH` gives its tensor
model; `max_slope_summand_of_fock` uses a short basis in
`Lsh`, the substitution norm estimate and a separate
determinant ideal calculation. This related result is distinct
from the `ColVal` supplier used by `SlopeMaxB`. Its
coordinate dual is not a license to put the original metric
on an arbitrary dual variable lattice.

These comparisons are source inspection and conventional deductions.
They do not supply a compiled Lean check or an isometry to the
independently selected JustRH class lattices. The exact choices of
coefficient embeddings and inverse frames, the finite model at the
chosen level, and the class metrics on that model are the first
comparison to establish. The polynomial argument uses the base-model hypothesis directly and is
independent of an identification with the source Weyl lattice.

[colval]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/FlipTwoThree.lean#L369-L437
[coeff]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalRingCardinality/DataCoeff.lean#L17-L71
[colbase]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/StandardIntegralLatticeExists.lean#L826-L855
[weights]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/GlobalTheory/WeightLevelZeroEqOne.lean#L25-L120
[class]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/GlobalTheory/GL4/ThirdPropositionOfClass.lean#L13-L109
[classmap]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/GlobalTheory/GL4/ThirdLinkOfArchimedean.lean#L18-L59
[pstmt]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/GlobalTheory/GL4/PStmtFree.lean#L11-L19
[consumer]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/Divisibility/DivisibilityRemainder/ValueBounds/SlopeMaxB.lean#L137-L167

## Verification

Run the exact controls with
`python3 audit/base_maximal_slope/check_examples.py`. They passed
under Python 3.14.4. The small rational and integer computations
exercise sign and normalization, including the split conjugate
ideals, determinant degree after scalar extension, the repeated
variable factorial, a nonintegral dual form, the strict difference
between the minor and Weyl lattices, and the cost of a class scale.
The synthetic weight examples test the Harish-Chandra shift. The
uniform estimates use the inequalities in §7 and the fixed
window parameters.

Baseline and revision were built in separate scratch directories.
`latexmk` was unavailable, so each copy used the manual sequence
recorded in the prior period-index audit.

```sh
pdflatex -halt-on-error -interaction=nonstopmode main.tex
bibtex main
pdflatex -halt-on-error -interaction=nonstopmode main.tex
pdflatex -halt-on-error -interaction=nonstopmode main.tex
pdfinfo main.pdf
```

The tools were pdfTeX 1.40.28 and BibTeX 0.99d (TeX Live
2025/Debian). The baseline produced 76 pages and the revision 77.
All 189 existing labels retain their numbers and anchors, with
40 page fields shifted and one new proposition label (15.7).
The 132 citation records and the byte contents of the bibliography
output agreed. Both builds had transient reference and citation
warnings on the initial passes. The revision had seven additional
first-pass reference warnings. Both final pdfLaTeX passes and
both BibTeX runs were warning-free. The proposition was inspected
in the revised PDF using `pdftotext -layout`. The patch passed
`git diff --check`.

The proof builds on Jimmie Adriazola's base-lattice and slope
discussion and on the Fock normalization in the Alpöge–Claude
archive. Prepared with OpenAI Codex assistance. Verification consists
of conventional proofs, exact calculations, pinned source inspection
and manuscript builds. Lean execution, independent model review
and human specialist review remain pending for this contribution.

### Metric transport and descent revision

The comparison for this revision starts at
`087594b890b84b1ad7a2f581822a208c067d5105`. The expanded exact
checks passed under Python 3.14.4. They compare the permanent
form with substitution in two orthonormal frames, check a negative
determinant twist, and test the effects of altering a norm away
from the highest vector or changing metrics in a scalar extension.
The field and slope assertions are proved above and use the
published Proposition 1.2 as stated.

Both clean scratch builds produced 77 pages with the same
pdfLaTeX and BibTeX commands and versions as above. All 190
label numbers and anchors agreed, with eight page fields shifted
and the maximal-slope proposition retitled. The citation records
increased from 132 to 134, with one additional citation of the
long reconstruction and one of Bost–Chen. The bibliography
changed only by adding the Bost–Chen entry and updating its item
count. Initial passes had the usual unresolved references and
citations, including two additional reference warnings and two
additional citation warnings on the first revision pass. Both
final pdfLaTeX passes and both BibTeX runs were warning-free.
The revised proposition was inspected with `pdftotext -layout`,
and `git diff --check` passed. This follow-up used OpenAI Codex
assistance and did not add Lean execution or independent review.
