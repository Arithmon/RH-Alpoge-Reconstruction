# Can the unified restriction evaluate the JustRH period?

**Verdict C (conditional) for JustRH ↔ Unified and Unified ↔ Lean.** Literal transport fails before one chooses a scalar. The
upper ranks separate at every positive stage, including for the selected Lean
family. The CM fields of the two texts have different degrees. This
rules out the stagewise dictionary with identical data for **any** word.
It leaves open a comparison of the induced bilinear forms via other maps.
There is no pair of admissible entries here witnessing incompatible values.

This note adds a rank obstruction, a change of level and a signed branching
formula to the [descent audit](../period_map_descent.md). [Source key](sources.md)
gives the pins and line ranges. The arguments below are paper proofs except
for the two finite summation lemmas in [Mass.lean](Mass.lean).

## 1. Data before scalars

Keep the selector and `IsSel` witness of the parent audit, a fixed primitive
$\psi_0$, small positive $\varepsilon$ and the supplied $Fm,CH$ for
`(GChi ψ₀).cls (3 / 2)`. Fix $x$ above the parent's common threshold,
$i:Fm.Ix(x)$, $D=Fm.D(x,i)$, $L=Fm.L(x,i)$ and one $u:D.\mathrm{what}_2.\mathrm{Word}$.
Keep the printed $T,T_2,u_0$, nodes and source type fixed. The shift $u_0$
is distinct in role from the possible native word `D.u₀`. These are bound
variables. The family witness supplies no table of values. Even the extra
selection in pending #51 yields an existential basis entry without selecting
this word.

| JustRH | Unified | Lean | Evidence | Status |
|---|---|---|---|---|
| $E_J=K_e(\sqrt{-d},\sqrt{-q})$, type fixing $\sqrt{-d}$, coefficient $F$ | $E_U=\mathbb Q(\sqrt{-d},\zeta_{q_1})$, type extending the fixed quadratic embedding, §11 uses $E_U^+$ | `host.E`, `host.K`, `embAt` through `LL` and `embLL` | J4, U3, U11, N1–2 | CM fields differ. Coefficient transports unprovided |
| Standard definite $E_J^{N_j}$ | Definite $X_j$, growing $Y_j$ starting with a signed string, final standard hyperplane | `Ranks.N`, `rankY`, `rankX'`, `Lsh_til` | J7, U6, U11, U14, N1, N4 | Different dimensions |
| $u_i(\rho)$, append $t_r+1$ copies of $-w_j$, step characters and determinant ideles | $\Delta=2r^8$, kept columns $K(h)$, twist $\vartheta$ and splitting characters | `hcW u`, `lamT`, `sgT`, `chr` | J7, U3, U6, U19, N3–4 | No matched weights or character extensions |
| $T_u=\varpi_u\bar\varpi_u$ under (C9), word levels | $M,N,Q_\vartheta$, Gaussian $\pi_N$, chosen places and twist parabolics | `piT u`, `rowTyG`, `levQX` at the base tuple | J15, U3, U11, N2–3 | No prime match, literal generators impossible |
| $K_{j,u}$ uses a finite translate combination on lattice classes | Jointly invariant sum on $Mq$ with separate $N$ gluing | `col` on the level-zero embedding, lifted classes `tilC` | J7, U14, U19–20, N4–5 | No word-to-sum map |
| $N_u$ to $R^\vee$, prescribed rows | $X_{\rm ram}$ to forms on $Y_m$, possible good translates | `Nu u`, `RR`, `sec` at `mu0` | J7, J13–14, U14, N5 | Source and projected row maps missing |

**Ranks.** Even granting the same $k,m$, put $r=k+m-1$. JustRH §7
explicitly selects $t_r$ as in long Proposition 5.15(i), including its
equation, stronger than the two bounds in JustRH §6 (J6, J7, Long). With the long text's
$f_J\ge1$ it gives
$$
 t_r-5r=(8f_J-6)r+4+T_O n_W\ge 2r+4.
$$
Unified §3 fixes $t_0=5r$ and **independently** specifies
$n_j=k+j(t_0+1)$. Thus $n_j-N_j=j(t_0-t_r)<0$ for $1\le j\le m$.
The lower rank is $r+jt_0=n_j+m-1-j$, one below the upper rank only at
the end. On the native side `Fm.parT x hx i` exists since $x>Fm.x1$.
Its `split` and `nP_eq` give $r+t=8fr+4+TO\cdot nWn$ with $f\ge1$
(in fact `t_ge_fourth_power_rank` gives $t\ge128r^4$). Hence the same
strict gap holds with `D.R.N j` in place of $N_j$. This uses the family
field, beyond the weaker constraints of `Ranks` alone. Even allowing
different mesh parameters cannot give identical chains with the same
number of arrows and initial rank, which already fix $m,k$.

**Fields and prime orientations.** $[E_J:\mathbb Q]=4\cdot2^e$ whereas
$[E_U:\mathbb Q]=2(3l_0\,2^s h)$ is divisible by three. This says nothing
about an isomorphism of the *coefficient* fields. Moreover $\pi_N$ lies
in $\mathbb Q(i)$, whereas both the JustRH generator and the native
`PreX.piT` lie in their respective $\mathbb Q(\sqrt{-d})$ with $d$ prime
and $d\equiv7\bmod16$. Each intersects $\mathbb Q(i)$ in $\mathbb Q$.
An equal embedded generator, even after conjugation, would be rational
integral with square a prime. Thus even a shared rational prime would
leave a nontrivial phase per generator. Products with signed exponents
could still agree.

## 2. Three evaluations

Work at one embedding. To compare on the same tensors, one needs fixed
maps from the complexified $N_u,R$ to each model, including the parent's
$J_0,J_R$ over a specified $F\simeq D.\mathrm{what}_2.\mathrm{LL}$ and an
embedding compatible with `embLL`. We suppress these maps on inputs $v,r'$.

**Printed.** $z_p=K_{m,u}\cdots K_{1,u}v$ and
$p_u(v,r')=(P_u z_p)(r')$. J7 and long (15.5) stop at this map.
The bounded evaluation assumed in long Theorem 15.51 and the conditional
Bessel relation $\rho A_u=\kappa_u B_{u,v}I_u$ do not evaluate it.

**Unified.** Send $v$ to $\phi\in X_{\rm ram}$ and take
$\psi_u(v)=\operatorname{Upper}_{\vartheta,\mathcal G(\Psi_\vartheta)}\phi$.
The index $u$ here presupposes a choice of data. At fixed intermediate
representatives the sum runs over $t,y$ with coefficients
$\Psi_\vartheta(t)$ and translates $t_j+z_j(y)$, with the original
unnormalized gluing. The supported $t$ vanish outside $Mq$ and
$\bar\pi_M t_j$ is integral away from $q=\operatorname{Nm}Q_\vartheta$.
The $z_j$ are supported over $N$. Only the joint tensor has the stated invariance.
Supply a lower automorphic row $x=x_u(r')$ on $Y_m$. For a common fixing
level $K$ let $y_h=\psi_u(v)(\operatorname{diag}(h,1))$. Then
$$
 q_u(v,r')=\langle x,\operatorname{Res}\psi_u(v)\rangle
 =\frac{\operatorname{vol}(K)}{D_m c_N}
 \sum_{[h]}\frac{x_{\rm alg}(h)^*G B y_h}{|\Gamma_h|}.
$$
Here $B=\bigotimes B_0$ is unscaled and $D_m$ is the lower Weyl
dimension. Here $c_N=\prod_{\tau\in\Phi}\tau(\bar\pi_N)^{b_\tau}$ occurs
once because $\operatorname{Res}=c_N^{-1}B$ after block evaluation.
For $P_s=|H|e_0s\mathcal P$, replace the restricted column
by the sum of its right translates by $\jmath(k_hk_s)$ weighted by
$a_h\xi_\vartheta(k_hk_s)$ (U19), using exact covariance in the fixed
splitting of U14. Equivalently move each translation by its adjoint
and conjugate its scalar on the row. The initial cut series $\mathcal P$
uses $t_{\mathcal P}$. The endpoint coefficient integral instead equals
$\lambda_t D_m c_N q_u$, possibly zero. Global descent uses $C_{\ell_\xi}$
inside its recursion. The final seesaw equates the restricted column
with $\Theta_\vartheta\mathcal P(c_{\rm ss}^{-1}\phi)$, allowing
$\Psi_\vartheta=0$, $c_{\rm ss}=1$ in the zero branch. None of these
facts licenses division by $\lambda_t$.

**Native.** At `I.perIn u I.mu0` write $C=(D.\mathrm{mem}\ u).C$,
$z_n(v)=C.\mathrm{col}((D.\mathrm{fm}\ u).\mathrm{emb}\ 0\ (D.\mathrm{nuIn}\ u\ J_0v))$,
and $G_c(r')=\mathrm{rd}((D.\mathrm{eMt}\ u)^{-1}\mathrm{sec}_{\mu_0}(D.\mathrm{jEE}(J_Rr')))(c)$. Use the rational
embeddings first and extend complex-linearly. Then
$$
 n_u(v,r')=\sum_{c\in S'.\mathrm{Cl}}
 \frac{\mathrm{pairB}_{\mathrm{sgT}}(L_c(z_n(v)),G_c(r'))}
      {|\mathrm{Stab}(c)|}.
$$
`tilPt` lifts the lower representative, `tilC` takes its upper class.
`trTo` moves that representative to the lift by
$F(y)\mapsto\sigma(\chi(g))F(\mathrm{frMul}(g^{-1},y))$.
Read by `polOf` at `fr0` with top shift, then apply `PerIn.br`.
In this construction `tz` is the conjugate of `piT u`. Thus the
multiplier of `brStdP` is $c_n^{-1}$ with
$c_n=\prod_\tau\mathrm{embAt}_\tau(\mathrm{tz})^{\mathrm{nBr}_\tau}$.
In particular $\overline{\mathrm{tz}}\mathrm{tz}=T_u$ on the native side.
The subgroup `H` in `PerIn` is full here. The `Mt` law uses the inverse
character and `rhoP`, and `rd` reads the row at the lower representative.
The lower `fnOf` at $1$ followed by `polOf` at `fr0` cancels by
`polOf_fnOf_one` with the very same lower shift. This gives $L_c$.
`TC.cols` supplies this realization under its laws. The family ties
give `BuDefQ` and retained evidence supplies `BuRational` as traced in
the parent. `PerDec0At` concerns a class isolated by `resC`, with
`pcL` multiplying its inner product by the stabilizer order. That
multiplier does not enter `per`.

## 3. Level change with stabilizers

Let $\Delta_G$ be the rational group acting on the finite points and
$\Gamma_h=\Delta_G\cap hKh^{-1}$. For $K'\subset K$ of index $d$, the map
$kK'\mapsto[h k]_{K'}$ surjects onto the fibre over $[h]_K$.
Two images coincide exactly when $\gamma hk_1=hk_2 k'$ for some
$\gamma\in\Delta_G,k'\in K'$. This forces $\gamma\in\Gamma_h$ and gives
precisely its left action by $h^{-1}\gamma h$ on $K/K'$. The stabilizer
at $kK'$ is $\Delta_G\cap hkK'k^{-1}h^{-1}$, the fine stabilizer.
No normality is used.

For a fine scalar integrand $f$ constant on these orbits, orbit–stabilizer gives
$$
 \sum_O\frac{f(O)}{|\Gamma_{h,O}|}
 =\frac1{|\Gamma_h|}\sum_{a\in K/K'}f(a),\qquad
 \sum_O\frac{\operatorname{vol}(K') f(O)}{|\Gamma_{h,O}|}
 =\frac{\operatorname{vol}(K)}{|\Gamma_h|}\frac1d\sum_a f(a).
$$
Indeed $|\Gamma_{h,O}|^{-1}=|O|/|\Gamma_h|$ and the fine volume is
$\operatorname{vol}(K)/d$. For a descended value the raw sum scales by
$d$ and the Haar sum is unchanged. For the transposition on three cosets,
the two orders are $2,1$. Values $5,-1$ on the singleton and pair give
coset mean $1$. Giving each orbit equal weight would give $2$.
This supplies the weighted reading
of U14 lines 1585–1587 even outside free levels.

For U6 forms the rational action uses $\tau(\bar\gamma)$. Branching
intertwines its block inclusion and unitarity preserves $G$. On the right
the multiplier is $\bar\chi_x\chi_{B\psi}$, hence one for equal unitary
characters or on a common fixing subgroup. In different frames require
$T_x^*G_{\rm new}T_y=G_{\rm old}$, including all twists. Otherwise take
the mean of the transported products, keeping any nontrivial character.
This explains exactly when the paired value descends.

**Applying both conventions.** Write $S_K$ for the raw sum using the
already scaled restriction. U6's definite class pairing is $S_K$, whereas
U14 gives $q=\operatorname{vol}(K)S_K/D_m$. At the U11 terminal level
$J=J_{m,\vartheta}$ with both data of that level, this is $S_J/(D_m I_\vartheta)$,
in agreement with `eq:chain-class-metric`. Writing $g_a(w)=|\mathrm{GL}_a(k_w)|$,
$R=r+mt_0$ and $H_m=mrt_0+\binom m2 t_0^2$, U11 gives
$$
 I_\vartheta=\prod_{w\in C}g_R(w)
 \prod_{w\in Q_\vartheta}\frac{g_R(w)}
 {g_r(w)g_{t_0}(w)^m |k_w|^{H_m}}.
$$
On the native side `stepX` uses `rowTyG` and the reduction level `levQX`.
Under the disjointness in N3, forgetting frames is surjective, respects
the actions and lifts any relation between images. It therefore bijects
orbits. `card_stabilizer_toRow` keeps the orders, so a pulled-back raw
pairing has **no frame index**. This is different from shrinking a compact.
There is no specified adelic identification of this quotient with $J$.

Suppose a dictionary realizes the native sum at a level $K_n$. Take
$H'=K\cap K_n$ on that common group and put $d_n=[K_n:H']$. Pull the
native integrand to $H'$ and denote its raw sum by $S^n_{H'}=d_n n$.
If $S_{H'}=\beta S^n_{H'}$ on the tensors, then
$$
 q=\frac{\operatorname{vol}(H')d_n}{D_m}\beta n
 =\frac{\operatorname{vol}(K_n)}{D_m}\beta n .
$$
For example if $K_n\subset J$ has index $d_n'$ there, the factor is
$\beta/(D_m I_\vartheta d_n')$. Neither $\beta=1$ nor the level index
follows from the standard compact having volume one.

## 4. A signed coefficient comparison

Here we compare **operators on common diagrams**, independently of the
incompatible family parameters. At one embedding use a U6 diagram
$\lambda$ on $l+1$ rows, $l\ge1$, its prescribed removal to $\mu$ and
common determinant exponent $e$. Match the full shifted weights
$\Lambda_i=\lambda_i+e$, $\Sigma_i=\mu_i+e$ in `Br`. In zero-based indices,
$$
 a_i=\Sigma_i-\Lambda_{i+1},\qquad b_i=\Lambda_i-\Sigma_i
$$
count the kept and removed columns of height $i+1$, respectively, by counting
boxes in the two rows. Thus interlacing and `SameShift` hold and
$\mathrm{nBr}=e+\sum_i b_i$. In particular the U6 terminal value would be
$b_\tau=a_\tau-m\Delta/2$. Native `lamT` and `sgT` both subtract
$m\lfloor(t+1)/2\rfloor$ at the endpoint. A common shift of both lists
by $s$ changes `nBr` by $s$ because the lengths differ by one.

Identify the Weyl coordinates by $P_\lambda v=\sum (G_\lambda v)_U p_U$.
Its image over $\mathbb C$ is exactly the flag-minor span since $G_\lambda$
is invertible. These products have the required column degrees and are
invariant under additions of earlier columns to later ones, hence belong
to `dualWeyl`. Conversely `sSBasis` consists of products of initial minors
of that shape. Tensoring gives `VV`. U6's transpose substitution with
$\det^e$ agrees with `rhoK` (N6). Since $G_\lambda F_\lambda=h_\lambda I$
and `extremal` is $f_\lambda$, we have
$$
 \frac{[P_\lambda v,P_\lambda w]}{h_\lambda}
 =v^{\mathsf T}G_\lambda w,\qquad
 \mathrm{extNormB}=\prod_\tau h_{\lambda_\tau}.
$$
Indeed $G_\lambda^{\mathsf T}F_\lambda G_\lambda=h_\lambda G_\lambda$,
and factorials multiply across disjoint variable blocks. At the lower
weight this identifies the Hermitian product with
`pairB` on $P_\mu y,P_\mu\bar x$ in that order. There is no conjugation
inside `pairB`. A linear row $r'$ requires an antilinear $x_u$ (or a
conjugate row space), since $x^*Gy=\bar x^{\mathsf T}Gy$. Replacing $r'$
by $ir'$ must multiply the answer by $i$. A linear lift would give $-i$.
The native `sec` projects onto the range of `iotaQ` and inverts there.
For another lift $s'$ of the same projection in `V0`, the difference
$s'-\mathrm{sec}$ lies in `Usp`. It disappears exactly when its evaluation
against every used column vanishes. `PerKillsU` suffices by N5. The
equivalence there alone does not furnish a new row transport.

**Branch factor.** Put $\epsilon=(-1)^{\sum i b_i}$,
$c_B=h_{\mu^{(q-1)}}$ (U6 removes the first $q-1$ rows, $q=k$ at the
terminal application), and $\xi=\mathrm{xiBr}$. Then
$$
 P_\mu B_0 P_\lambda^{-1}
 =\epsilon\,\frac{c_B}{\mathrm{cBr}}\ \mathrm{brStd}.
 \tag{1}
$$
In fact the map on the left intertwines by U6. The multiplicity-one
result N7 gives a multiple of `brStd` under exactly the interlacing,
shift and equivariance just checked. To find it, fix $\xi$ before taking
any period. U6 puts the last row **first** in each removed minor of
$K_B(I,Z)$, whereas `zMinor` places it **last**. Moving it through $i$
rows gives $K_B(I,Z)=\epsilon\xi(Z)$. For any $p=P_\lambda v$,
$$
 (P_\mu B_0 v)(I)=c_B[K_B(I,\cdot),p]/h_\lambda.
$$
Both sides agree on $v=\operatorname{ev}_Z$ by the branching kernel and
reproduction identity. These vectors span since a functional vanishing
on them is an identically zero combination of the independent $p_U$.
At $p=\xi$ the answer is $\epsilon c_B\,\mathrm{kapBr}$.
On the other side `coefLast` extracts the last-row powers $b_i$ and
`projVV` fixes the resulting $f_\mu$ by `brStd_xiTen`. Thus `brStd`
gives $\mathrm{cBr}\,\mathrm{kapBr}\,f_\mu$ with $f_\mu(I)=1$.
N7 proves the product nonzero, proving (1). Tensor the identity over
matched embeddings. It concerns coefficient spaces, with no assertion
that $\xi$ occurs as a chain value.

| Factor | Owner and direction | Dependence and count | Evidence |
|---|---|---|---|
| $\Psi_\vartheta(t)$, gluing and projected translates | Unified upper sum, then lower translation with $a_h\xi_\vartheta$ if prescribed | Once per summand, twist and projection. Word assignment open | U14, U19–20 |
| Frame, character and determinant actions | Both evaluations at the same lifted point, inverse character on the native row | Once per move and class, level and word | U6, N3–5 |
| $\epsilon c_B/\mathrm{cBr}$ | Unscaled Unified over native | Once per embedding and weight block, independent of class | (1), N6–7 |
| $c_n/c_N$ | Unified divides by $c_N$, native divides by $c_n$ | Once per column, depends on weights and word generator | U6, U14, N2–4 |
| $1/\mathrm{extNormB}$ | Native factorial pairing realizes $G$ | Once per lower tensor, already included | U6, N6 |
| Reciprocal stabilizer | Both raw sums | Once per class at their own levels | U6, N3–4 |
| $\operatorname{vol}(K)/D_m$ | Unified automorphic pairing from the scaled raw sum | Once at the chosen common level and lower type | U11, U14, §3 above |

Consequently in a single matched type with exact column and conjugate-row
transports, $\beta=(c_n/c_N)\prod_\tau\epsilon_\tau c_{B,\tau}/\mathrm{cBr}_\tau$
in §3, provided the same projected translates and their coefficients are
used on both sides. Multiple blocks must share the total factor or satisfy the summed
identity directly. Classwise discrepancies may cancel.

**Separate use of §11.** For the flat blocks $(n-20,4,4)$ of $\Xi$,
$G_{\rm ch}=\prod_{w\in C}|\mathrm{GL}_{rt_0}(k_w)|$,
$D_j=M^{2fb_j}$ and $c_j=G_{\rm ch}D_j^2/\operatorname{Nm}(Q_j)^{b_j-1}$
occur once per contraction with weights $A_j(h)/d_{j,h}$. Only
$Q_2=Q$ is twisted. Integrality excludes primes dividing $\operatorname{Nm}(Q)$
for the combined test (U8, U11). $N_c$ is the source mass. The paired integral
coordinates $R(A_h^{\mathsf T})\iota(\bar v_-),R(A_h^{-1})\iota(v_+)$
use a transpose Gram identity and **one further** $G_{\rm ch}$ to clear
stabilizers for $n\le rt_0$. None is a multiplier in (1) or U14.

## 5. What would settle the two arrows?

For JustRH to Unified, first supply a comparison across different ranks
and fields on the fixed source and projected rows. Specify the twist,
joint sum and good projection, then assert or evaluate independently
$(P_u z_p)(r')=q_u(v,r')$ with the proposed normalization. For Unified
to Lean, supply a map of those columns and conjugate rows to the base
`stepX` quotient, including its level and frame actions, or a direct
identity on the tensors. Neither arrow has such data for this word, the
family, or a universal construction. The rank obstruction excludes
literal reuse universally. It does not imply a counterexample of type D.

For either ordered pair $(a,b)=(p,q),(q,n)$, fix bases before evaluation.
If both vanish there is no identifiable ratio. If only $b$ vanishes no
scalar works. If only $a$ vanishes the unique scalar is zero. Otherwise
use a fixed $b_*\ne0$ and test $a_*b_{ij}-b_*a_{ij}$, starting with an
independent pair in a different block when available. Any failure refutes
a scalar. Vanishing on a basis of tensors gives equality for ratio one
and nonzero proportionality otherwise. There is no exported common pivot.

Only after proving $p=\lambda n$ with nonzero $n$ and $\lambda\in F^\times$
in the rational frames, take the fractional ideal generated by $n(N_u,R)$
on the transported printed lattices. Its local valuation $m_w$ is the
minimum entry valuation in local lattice bases by bilinearity. Integrality
in the dual is equivalent to $v_w(\lambda)+m_w\ge0$ everywhere. A lower
bound gives only sufficiency. Include volume indices, $D_m$, both branch
normalizations, generators, stabilizers, frame denominators and exceptional
primes, including those excluded from the flat argument. No such ideal is
computed here. Hypothesis 13.1 remains open.

## Replay

From the repository root with Python 3.10+ for the parent scripts (3.9+
for the new one), and Lean 4.33.1 in a Mathlib environment at
`0df444a360eaa60ab8c11dca51a86af692955474`, run

~~~bash
set -eo pipefail
a=audit/period_map_correspondence
for name in check aux_hecke_check descent_check; do
  python3 -B "$a/negative_controls/$name.py" |
    diff -u "$a/negative_controls/${name%check}result.txt" -
done
python3 -B "$a/unified_terminal/check.py" |
  diff -u "$a/unified_terminal/result.txt" -
lean "$a/unified_terminal/Mass.lean"
~~~

The [Python receipt](result.txt) contains synthetic controls only.
For $\lambda=(4,1,0),\mu=(3,0),q=1$, the two `cBr` index products
are $12,-3$, $h_\lambda=30$, $[\xi,\xi]=10$, $\epsilon=-1$ and $c_B=6$.
Thus the two reference coefficients are $-2,-12$. With artificial
index seven, dimension four and a common divisor five the ratio is
$1/168$. The test rejects a second division. The matrix and symmetric
square tests check row conjugation and factorial normalization separately.
Lean checks the finite orbit sums for arbitrary actions over a characteristic
zero field, with only `propext`, `Classical.choice` and `Quot.sound`.
The adelic fibre argument and coefficient comparison remain paper proofs.
Native declarations were read at the pin. No archive rebuild, companion
replay or numerical native period is claimed.
