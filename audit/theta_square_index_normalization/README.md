# Square indices and composition of theta intertwiners

For the **fixed even-rank Hom family** of [long §7][setup], the positive
normalizing root is an integer. The normalized maps compose exactly on
theta lines for every triple in this family. The raw sums compose with
a positive integer multiplier, computable locally for a change of one
coordinate at a time. The initial parity observation was communicated
by Brieuc de La Fournière.

Fix $E/E^+,\Phi,\iota,\mathfrak a$ and even ranks $r,r'\ge2$ as in
[hostideal and the Hom construction][setup]. For pairs $A=(L_A,L'_A)$
of self-dual lattices in the same standard hermitian spaces, write

$$
M_A=\mathfrak a\operatorname{Hom}_{\mathcal O_E}(L_A,L'_A),\quad
\Lambda_A=\iota(M_A),\quad
n_{AB}=[\Lambda_B:\Lambda_A\cap\Lambda_B].
$$

**Where the ranks enter.** [The tuples][tuples] give self-dual lattices.
[The kernel series][series] uses $N_j,N_{j+1}$, the column and row
counts. For the [selected ranks][selected] $N_j=k+j(t_r+1)$, both
are even and at least two by [§5][ranks] ($k$ even, $t_r$ odd).
The separate $r+jt_r$ in §5 is not the matrix dimension used here.
In the [abstract §11 setup][abstract] $N_j=k_1+1+j(t+1)$, the bounds alone
do not force even ranks. For adjacent ranks one needs $k_1,t$ odd,
as in the specialization $k_1=k-1,\ t=t_r$.

## The index in the second lattice

The common additive injection identifies the intersection and quotient
with those before applying $\iota$. Both modules are full lattices in
one rational space, hence commensurable. Localizing the kernel of
$(x,y)\mapsto x-y$ commutes with intersection by exactness. At each
$w\mid p$ of $E$, cancel a local generator of the common fractional
ideal from both lattices. No global generator is needed.

In Smith bases for the first pair, write the second source and target
bases as $\pi^{a_i}e_i,\pi^{b_j}e'_j$ over the local DVR. The second Hom
entry has exponent $b_j-a_i$, the intersection exponent
$\max(0,b_j-a_i)$. Subtracting the former gives $(a_i-b_j)_+$,
where $x_+=\max(x,0)$. Thus

$$
\ell_w=\sum_{i,j}(a_i-b_j)_+,\qquad
v_p(n_{AB})=\sum_{w\mid p} f(w/p)\ell_w .
$$

Indeed the finite quotient splits into its primary parts by the Chinese
remainder theorem applied to its annihilator. Localization keeps the
corresponding part, and each composition factor has $p^{f(w/p)}$
elements. This uses residue degree, even if $E^+/\mathbf Q$ ramifies.

Write $f_v=[k_v:\mathbf F_p]$ for $v\mid p$ of $E^+$. By [hostideal (i)][setup]
there is no finite relative ramification and every dyadic place splits.

* **Split.** Conjugation exchanges the two components. In the perfect
  cross-pairing the bases dual to $e_i$ and $\pi^{a_i}e_i$ are
  $e_i^\vee$ and $\pi^{-a_i}e_i^\vee$ respectively, using a uniformizer
  from $E^+_v$. Self-duality makes these bases of the conjugate lattices.
  Likewise for the target. Thus the two lists change sign up to
  permutations. Adding both lengths gives a contribution
  $f_v\sum_{i,j}|a_i-b_j|$, even since
  $\sum_{i,j}|a_i-b_j|\equiv r'\sum_i a_i-r\sum_j b_j\pmod 2$.
* **Inert.** The contribution is $2f_v\ell_w$ by relative residue
  degree two. The paired exponents in [hypidem][hyp] are unnecessary
  for this parity argument.

**Local check.** At a split place with $f_v=1$, start from the standard
pair. Take $a=(1,0)$ and $b=(0,0)$, so the source components have bases
$(\pi e_1,e_2)$ and $(\pi^{-1}e_1^\vee,e_2^\vee)$ and the target stays
standard. The lengths are $(2,0)$, reversed to $(0,2)$ on inversion.
The local factor in $n$ is $p^2$, hence the scalar contributes $1/p$.
For a rank-one target $b=(0)$ it becomes $p$ in $n$, while $a=(2,0)$
would still give $p^2$. These are local models only.

Therefore $h_{AB}=\sqrt{n_{AB}}\in\mathbf Z_{>0}$. Set
$D_p(A,B)=v_p(h_{AB})$. For a coefficient field $F$ with
$v_{\mathfrak p}(\pi_{\mathfrak p})=1$ at $\mathfrak p\mid p$,

$$
v_{\mathfrak p}(h_{AB}^{-1})=-e(\mathfrak p/p)D_p(A,B).
$$

The rational scalar is integral there exactly when $D_p=0$, in which
case it is a unit. This holds outside the support of the relative change.

## From restricted triangles to arbitrary Hom triples

Write $I_{AB}$ for the [printed normalized map][maps]. Given $A,B,C$,
take $D=(L_A,L'_B)$. This is another self-dual pair with the same fixed
data, hence admissible by [latticeF1][lat] and commensurable as above.
The manuscript's [pathind][path] applies to $(B,D,C)$ via the repeated
target, and to $(A,B,D)$ and $(A,D,C)$ via the repeated source.
On $\Theta(\Lambda_A)$ this gives

$$
I_{BC}I_{AB}=I_{DC}I_{BD}I_{AB}=I_{DC}I_{AD}=I_{AC}.
$$

By [W1][maps] the source line is nonzero and by [tripleformula (i)][triple]
$I_{AC}$ is invertible there onto the target line. Comparing with (ii)
gives $\mu=1$. The argument uses closure under mixing coordinates.
It gives no such conclusion for arbitrary admissible lattices.

## The multiplier of the raw sums

Temporarily denote the three image lattices by $A,B,C$. Put
$T=A\cap B\cap C$, $X=A\cap B$, $Y=B\cap C$. By [equal covolumes][maps]
$n_{BC}=[B:Y]$, $n_{AC}=[A:A\cap C]$ and $[B:T]=[A:T]$.
Since $(X+Y)/X\simeq Y/T$,

$$
n_{AB}n_{BC}=[B:X][B:Y]=[B:X+Y][B:T],\qquad
\frac{n_{AB}n_{BC}}{n_{AC}}=[B:X+Y]\,[A\cap C:T].
$$

This identity uses no square hypothesis. In the Hom family its right
side is the square of a positive rational, whose reduced denominator
must therefore be one. No separate square roots of the two indices
are required. For the raw sum $S_{AB}=h_{AB}I_{AB}$, linearity gives

$$
m_{ABC}=\frac{h_{AB}h_{BC}}{h_{AC}}\in\mathbf Z_{\ge1},\qquad
S_{BC}S_{AB}=m_{ABC}S_{AC}.
$$

Thus $m=1$ exactly when $B=X+Y$ and $A\cap C=T$. Also
$D_p(A,C)\le D_p(A,B)+D_p(B,C)$ for each $p$. On return to $A$,
$m_{ABA}=n_{AB}$ and the raw composite is $n_{AB}$ times the identity.
In [tripleformula (ii)][triple] the prefactor is $1/m$, so the constrained
sum of phases is exactly $m$. This equality of sums on the theta line
implies no termwise divisibility.

### Corollary for the reduced Gauss sum

Put $Z=A\cap C$, $u=[B:X+Y]$, $v=[Z:T]$ and $N=B\cap(A+C)$.
The [bijection in the proof of (iv)][swap] gives the cyclic identification

$$
Q=\frac{C\cap(A+B)}{Z+Y}\ \simeq\ \frac{N}{X+Y},\qquad [z]\mapsto[y],\quad z+y\in A.
$$

Indeed both additive projections of $P=\{(z,y)\in C\times B:z+y\in A\}$ onto
these quotients are surjective by the numerator conditions and have kernel
$K=(Z\times X)+\{(t,-t):t\in Y\}$. If $z=z_0+t$ with $z_0\in Z$,
$t\in Y$, then $y+t\in X$, and conversely $y=x-t$ gives $z-t\in Z$.

Duality for $E_H$ reverses inclusions and preserves finite indices
(by inverse transpose in lattice bases). It exchanges sums and
intersections by integrality on each summand and biduality. Thus
$Z^\#=A+C$ by self-duality, so $(B+Z)^\#=N$ and
$[B:N]=[B+Z:B]=[Z:T]=v$. Hence $u=v|Q|$ and $m^2=uv=v^2|Q|$.

In the fixed Hom family $m$ is a positive integer. Since $(m/v)^2=|Q|$
is integral, reducing the fraction gives $v\mid m$. The [fibers in (iii)][fibers]
have size $v$. With unrestricted path independence, [tripleformula (iii)][triple]
now gives $1=\mu=(v/m)\sum_{z\in Q}f(z)$, hence

$$
\sum_{z\in Q}f(z)=\sqrt{|Q|}=m/v\in\mathbf Z_{>0}.
$$

Part (iv) alone fixes the magnitude. Path independence fixes the phase.

## The detour in the base vector

Return to pairs. For $A=(L_1,L'_1)$, $B=(L_2,L'_1)$, $C=(L_2,L'_2)$,
use the exponents from $A$ to $C$. The two legs use $(a,0)$ and $(0,b)$.
At split $v$ the contribution to $v_p(m)$ is

$$
\frac{f_v}{2}\sum_{i,j}(|a_i|+|b_j|-|a_i-b_j|)
=f_v\sum_{a_i b_j>0}\min(|a_i|,|b_j|).
$$

At inert $v$ the summand divided by $f_v$ is
$a_++(-b)_+-(a-b)_+$ for each entry. Using $2x_+=x+|x|$ gives the same
half-difference, zero for opposite signs or a zero entry and the smaller
magnitude for equal nonzero signs. Reversal negates both exponents
and preserves the excess. This calculation needs only two lattices
in each coordinate. A general triple need not have simultaneous Smith bases.

In [basevec, line 151][base] take $A=(\mathrm{std},\mathrm{std})$,
$B=(L,\mathrm{std})$, $C=(L,L')$. Then

$$
\theta_{L,L'}=\frac{S_{BC}S_{AB}\theta_0}{h_{AB}h_{BC}}
             =\frac{S_{AC}\theta_0}{h_{AC}}.
$$

At the split place above, $a=b=(1,0)$ gives local denominators $p,p,p$
for $AB,BC,AC$, hence multiplier $p$. Taking $b=-a$ gives $p,p,p^2$
and multiplier one with three distinct image lattices. The extra factor in the
product of scalar denominators cancels against the raw sum. No height
gain follows. Operator integrality and rationality of the period
composite remain separate questions. The character in $e(L,L')$, individual phases, the separate
[W3 factor][maps] and other arithmetic factors remain outside the calculation.

## Comparison with earlier work

[Long §11][orbit] already proves a path law with local restrictions off
one split orbit and factors the index into two dual contributions for
changes there. The calculation here handles non-nested pairs at all
places and removes the path restriction within the fixed Hom family.

The [earlier audit][old] records the moves used in the original proof.
I checked the [pinned archive][pin] at `40e56bab026552e089d7afcfeff08d2defb9c005`
(source tree `b41b516b1f7baee4d83ced235ecc71fd43c97695`).

* [Iop][iop] and [relIdx][idx] take the quotient in the second lattice.
  [TripleFormula][tf] and its [proof][proof], exported as [tripleFormula][export],
  give a scalar on fixed vectors under TripleData. They retain the square roots.
* [relIdx_prod][product] counts repeated blocks. [relIndexFormula][det]
  assumes containment of the standard matrix lattice in its translate.
  Its [determinant calculation][detproof] gives the signed exponent
  $r'\sum a_i-r\sum b_j$, already even here. Without containment that
  exponent can vanish with positive length, as for $a=b=(1,0)$.
* [SqP, Tr0L and Tr0R][moves] concern a rectangle and two triangles
  based at the standard pair. [muOneL_of and its mirror][mu] use sign
  data with a standard coordinate. [sqSplit_of][sq] uses SplitPair.
  [The rectangle proof][sqfinal] actually compares both paths with
  the direct map via [mu_one_of_split][split], which uses split data,
  a nonzero fixed vector, character sums and an eighth-power identity.
  Positivity does not require each phase to be one. [e1path and e2path][axes]
  transport the moved vector in one coordinate at a time.
* The archive's [pairs and Quo][pairs] use $P$ and $P/\mathrm{triv}$.
  The latter indexes the [unreduced sum][sumphi]. [mem_big][big]
  identifies $\mathrm{big}$ with $K$ above. [card_idx and big_swap][cardidx]
  count $v[P:K]$ constrained pairs of representatives and preserve
  $[P:K]$ under the swap. I found no explicit positive integral
  evaluation of the reduced sum in these sources or long §§7 and 11.

I searched the original sources for these declarations and related
index powers, IsSquare, valuations and compositions. I did not locate
the unrestricted statement or the raw integer law in the checked paths.
This is a source comparison without a priority claim. The base-vector
choice in [#43](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/43)
and fourth-root invariance in [#53](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/53)
concern a different normalization. The [family comparison][compare] explains why no identification with JustRH, Unified
or the native family is assumed. JustRH Hypothesis 13.1 remains open.

## Replay

[SquareIndex.lean](SquareIndex.lean) checks split parity, the inert
entry identity, divisibility and the reduced square given the index
equations, and composition given the restricted law.
The lattice and theta arguments above are paper proofs. There is no
native instantiation or archive build.
Lean 4.33.1 with Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`
on `LEAN_PATH` reports only `propext`, `Quot.sound` and `Classical.choice`
across the arithmetic proofs and no axioms for composition.

[check.py](check.py) uses Python 3.9+ standard library (tested on 3.14.4).
It adapts an independently reconstructed synthetic grid. The 729 triples
test only the corner condition. The 35 planes in $\mathbf F_2^4$ test
the index identity outside the Hom hypotheses. Their inverse images in
$\mathbf Z^4$ have equal covolumes, yet 20,790 triples give nonsquare
ratios. On the 15 Lagrangians for the standard symplectic form, all
3,375 ordered triples check the quotient bijection and index identities.
Of 855 triples with square pairwise indices, 375 give $|Q|=1$ and 480
give $|Q|=4$. Outside this subset 1,170 give $|Q|=2$ and 1,350 still
give $|Q|=1$. These tests evaluate no phases and use no native data.

From the repository root, with the Lean dependencies available, run

```bash
set -eo pipefail
a=audit/theta_square_index_normalization
lean "$a/SquareIndex.lean"
for dir in "$a" audit/theta_fourth_power_invariance audit/period_map_correspondence/unified_terminal; do
  python3 -B "$dir/check.py" | diff -u "$dir/result.txt" -
done
t=$(mktemp -d)
sed 's/ + length(neg(a), neg(b))$//' "$a/check.py" > "$t/drop.py"
sed 's/route - direct == 2/direct - route == 2/' "$a/check.py" > "$t/sign.py"
for m in drop sign; do
  if python3 -B "$t/$m.py" > "$t/$m.log" 2>&1; then exit 1; fi
done
grep -Fx 'AssertionError: missing conjugate' "$t/drop.log"
grep -Fx 'AssertionError: corner defect' "$t/sign.log"
```

[setup]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec7_chain.tex#L7-L31
[lat]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec7_chain.tex#L33-L50
[maps]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec7_chain.tex#L57-L73
[triple]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec7_chain.tex#L77-L107
[hyp]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec7_chain.tex#L111-L125
[path]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec7_chain.tex#L127-L145
[base]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec7_chain.tex#L149-L153
[tuples]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec11_lifts.tex#L93-L96
[series]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec11_lifts.tex#L146-L171
[selected]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec18_wordheight.tex#L1-L16
[ranks]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec5_auxiliary.tex#L478-L490
[abstract]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec11_lifts.tex#L17-L23
[orbit]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec11_lifts.tex#L285-L324
[old]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/audit/closure_reports/Final_Kernel_Law/Final_Kernel_Law.tex#L217-L231
[compare]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/audit/period_map_correspondence/unified_terminal/README.md#L1-L46
[pin]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/docs/SOURCE_MANIFEST.md#L5-L18
[iop]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/KernelLattices/ColumnData.lean#L117-L121
[idx]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/TorsionIntegrality/QuadraticSemicharacters/IsSemiChar.lean#L63-L67
[tf]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/TorsionIntegrality/QuadraticSemicharacters/GaussDegenerate.lean#L17-L45
[proof]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/TorsionIntegrality/QuadraticSemicharacters/CayleyGaussianIntegrals/DifferentialRepresentation.lean#L153-L177
[product]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/AlgebraicTheory/AlgebraicTheoryProofs/NormPow.lean#L274-L278
[det]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/KernelLattices/DeterminantCokernelCount/CokernelIndexFactors/ThirdMomentLaw.lean#L110-L118
[detproof]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/KernelLattices/DeterminantCokernelCount/CokernelIndexFactors/ThirdMomentLaw.lean#L188-L342
[moves]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/KernelLattices/ColumnData/ColumnDataEquations/Reduction.lean#L41-L60
[split]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/PairingIndexBounds/SplitPairEquations/SplitTripleEquations/MuOneOfSplit.lean#L146-L267
[sq]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/KernelLattices/ColumnData/ColumnDataEquations/SqLMain.lean#L21-L44
[sqfinal]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/KernelLattices/ColumnData/ColumnDataEquations/SqFinal.lean#L15-L35
[mu]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/KernelLattices/ColumnData/ColumnDataEquations/MuFinal.lean#L59-L126
[axes]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/KernelLattices/ColumnData/ColumnDataEquations/NormOneUnitIdealAlt.lean#L78-L99
[export]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/TorsionIntegrality/QuadraticSemicharacters/SelfDualCovolume.lean#L29-L31
[swap]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec7_chain.tex#L106
[fibers]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ece067b7b686bf41c37d85db90d1317f2b287ecb/manuscript/sec7_chain.tex#L100
[pairs]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/TorsionIntegrality/QuadraticSemicharacters/CayleyGaussianIntegrals/TripleSumEighthOf.lean#L13-L49
[sumphi]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/TorsionIntegrality/QuadraticSemicharacters/CayleyGaussianIntegrals/TripleSumEighthOf.lean#L137-L156
[big]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/TorsionIntegrality/QuadraticSemicharacters/CayleyGaussianIntegrals/TripleEighthProof.lean#L29-L46
[cardidx]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/TorsionIntegrality/QuadraticSemicharacters/CayleyGaussianIntegrals/TripleEighthProof.lean#L73-L110
