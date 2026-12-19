# Fourth-root invariance of the JustRH theta kernels

Related to [#43](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/43).

**Verdict A for witness invariance.** Fix the entire mixed fourth tensor and all auxiliary data. Changing
its rank-one witness leaves the base product, both of its transports
and the permitted inert combinations unchanged at every JustRH step. A change
of the fourth tensor by a factor $a$ scales the complex kernel by $a^{NN'/4}$
under the fixed operations below. The first open comparison is the normalization
of the standard vector in [§7](../../JustRH/sec7_theta_chain.tex#L139-L162).
Lean checks through `IsComb`. The use of that premise by `IntFirst` and
the integrality theorem was checked by reading their pinned sources.

**Prior work.** D3m0sthene5 and the Claude Fable analysis attached to #43
identified the normalization issue and traced the family used for integrality.
The Alpöge–Claude archive **already proves the block formula** for the selected
vector. See
[thZero_eq_kappa_pow_mul_prod_kerB](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/Proofs/DivisorProofs/ThetaVacuumEqKappaPowMulBlockKernels.lean#L9-L33).
Under $B.\mathrm{StdOK}$ it writes $B.\mathrm{thZero}$ at $(2n,2n')$ as
$\kappa^{n'n}$ times the product of the four-copy kernels on the $2\times2$
blocks. The archive also proves uniqueness up to a fourth root of unity under
its theta-space hypotheses. Here we compare arbitrary witnesses, including
the degenerate product cases, and check exactly where that comparison enters
the inert theorem. See the [source map](source_map.tsv) and [replay](verification.md).

## The product computation

Let $f,g:X\to\mathbb C$ and $z:I\to X$ with $I$ finite. Write
$T_4(f)(x)=\prod_{r\in\mathrm{Fin}(4)} f(x_r)$ and $P_I(f,z)=\prod_{i\in I}f(z_i)$.
Suppose $T_4(g)=aT_4(f)$ **on every quadruple**. If $|I|=4q$, choose a
bijection $e:I\simeq\mathrm{Fin}(q)\times\mathrm{Fin}(4)$ by cardinality.
With $x_{s,r}=z(e^{-1}(s,r))$, reindex twice to get

$$
P_I(g,z)=\prod_s T_4(g)(x_{s,\bullet})
=\prod_s \bigl(a T_4(f)(x_{s,\bullet})\bigr)=a^q P_I(f,z).
$$

No division occurs. For $q=0$ both products and $a^0$ are one even at $a=0$.
Taking $a=1$ gives invariance. Given just $T$, compute $\prod_s T(x_{s,\bullet})$
directly. If $T=T_4(f)$ this equals $P_I(f,z)$ for every grouping. An arbitrary
four-variable function need not have this property.

This criterion is sharp for universal invariance. The constant functions $1$
and $\mathrm i$ on a singleton have the same tensor, but their products agree
exactly when $4\mid |I|$. Diagonal data alone also fail. On two points,
$(1,1)$ and $(1,\mathrm i)$ agree in pointwise fourth powers and give $1$ and
$\mathrm i$ on $(0,0,0,1)$. An independent phase in one cell can likewise
change a product. For $g=(1+\mathrm i)f$ the quartic factor is $-4$, and
eight entries give $16$.

## Native specialization and the two paths

In [LateralTheory](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/KernelLattices/LateralTheory.lean#L23-L35)
the domain $X$ is $n\to\mathbb C$. Currying sends $v$ to
$(r\mapsto(\tau\mapsto v(r,\tau)))$ with inverse $x\mapsto((r,\tau)\mapsto x_r(\tau))$.
The native `slice` is exactly this restriction. `tens4` multiplies the four
values, while `pow4` constructs a subgroup by requiring membership on each
slice. For `tensPow θ N N'` take $I=\mathrm{Fin}(N')\times\mathrm{Fin}(N)$,
$z_{ij}(\tau)=z(\tau,i,j)$, target row first. Each cell already contains
the entire tuple of embeddings.

[JustRH §7](../../JustRH/sec7_theta_chain.tex#L89) gives $k=2b$, $t_r=2d+1$
(where $b$ here means half the initial rank) and
$N_j=k+j(t_r+1)=2(b+j(d+1))$. For $0\le j<m$ take $N=N_j$, $N'=N_{j+1}$.
The text numbers the lift by its **target**, so this is $K_{j+1}$. Thus

$$
q=(b+j(d+1))(b+(j+1)(d+1)).
$$

Evenness of both ranks suffices. The product identity also covers $(1,4)$
and excludes a universal claim at $(2,3)$.

For any two `IsThM` witnesses with the same parameters, the second conjunct fixes `tens4`.
At fixed $K_4$ require $\kappa'=a\kappa$ directly. A ratio $\kappa'/\kappa$
requires $\kappa\ne0$. If the kernel also varies, compare
$\kappa'K'_4=a(\kappa K_4)$ as functions in the same coordinates.
Spanning a line leaves the scale undetermined.

The choice `thM` uses `Classical.epsilon`. A competing `B.IsThMM` witness
itself proves existence, so `epsilon_spec` compares it to `B.thMM`.
Independently, the archive supplies `kThetaVector` via `fourth_root`.
`thM_spec` uses its existence clause under `StdOK` and $\kappa\ne0$.
`Base.thMM_spec` uses `Base.kappa_ne_zero`, and `SO.stdOK` supplies the
standard-data hypothesis from the curve ideal and discriminant root.

[NativeTheta.lean](lean/NativeTheta.lean) frees only the initial function.
At `B.thMM` the following paths reduce by definition to
[lines 153–178](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/KernelLattices/LateralTheory.lean#L153-L178).

* `thZero → eY` uses one `Iop` from the standard pair to $(L,L')$.
* `thZero → thHalf → thMoved → eNat` goes via $(L,\mathrm{std})$
  and multiplies by `chiFac` for fixed $\chi$.

Equality follows by congruence. For scaling, `U` evaluates the function
at $z+x$ and multiplies by a fixed exponential. Conjugation in the
Hermitian form affects coordinates only. The normalized weighted sum
`Iop` and multiplication by `chiFac` preserve the same scalar. Each path
therefore carries one copy of $a^q$. The [long §7](../../manuscript/sec7_chain.tex#L127-L153)
uses a direct move and a character. Its path lemma applies on the initial
theta space for self-dual even-rank pairs with at most two values on one
side, as in this triple. Applying it across texts still requires matching
forms, semicharacters, lattices and operator normalizations. We use no
equality of the two paths. The native `SignP` definition alone would
allow a sign.

## What reaches integrality

[`kernels_integral_inert`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/InertKernelTheory/KernelsIntegralInert.lean#L7-L9)
requires `Fact CM2`. Its [`IntInert`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/InertKernelTheory/StatementInt.lean#L9-L26)
uses `IntFirst` with **`B.eNat χ`**. The only occurrence of the family
inside `IntFirst` is in [`IsComb`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalSchurBounds/GeneralLinearActions/IsDiscriminantTwelfthRootOfIdealLattice.lean#L286-L296).
Every translated term there uses the same $N,N'$ even when the lattice
pair changes. Admissibility gives both parities. In [the native proof](lean/NativeTheta.lean),
`isComb_iff` takes just the mixed equality and `isComb_witness` derives it
from the competing witness. The equivalence
preserves the very same series $F$, so its subsequent model, basis and
integrality conditions are unchanged. This argument neither equates families
at unrestricted ranks nor moves an arbitrary complex scalar through `pSer`.

## Remaining question for #43

Which data in §7 identify the standard vector with the product of a single
rank-one function $f$ satisfying, on **all** $v$,

$$
\prod_{r=0}^3 f(\tau\mapsto v(r,\tau))
=\kappa\,\bigl(I_{\mathrm{std}\to g(\Lambda_M^4)}F_0\bigr)(gv)?
$$

Here $F_0$ uses the normalized marked half-period translate in every
coordinate. Specify the period and marking, the embedding coordinates and
$\Lambda_M$, the four-copy isometry $g$, the semicharacter, the normalized
intertwiner and the coefficient $\kappa$. In native terms this is
`B.kappa • kernel4 B.L B.ω₀ B.lamM (alphaQ B.cq (stdH B.L (Fin 4 × D.what₂.Tau))) B.gC`.
Alternatively identify the standard
vector directly with the corresponding grouped product. The period lattice
and a nonzero vector on the line do not fix that equality.

After this first comparison, the remaining implications are conditional.

| Operation | Compatibility needed |
|---|---|
| Translates and level sum | Match shifts, phases, weights, induction factors and a common scalar across terms. |
| Normalized derivatives at zero and projection to $V_j$ | Same coordinates, factorials, polynomial substitution and complex-linear projection. |
| $A_j$ and class sum $K_j$ | Match frames, determinant twists, stabilizers and class indexing. A scalar must be common to all contributing pairs to factor out of the map. |
| $B_u$ | With the same linear terminal pairing and fixed input, step multipliers multiply under composition. A conjugate-linear slot conjugates its scalar. |

The [prescribed series](../../manuscript/sec11_lifts.tex#L148-L167) also needs
the level coefficients, character, frame, determinant and local length factors
and their arithmetic comparison. We prove neither [Hypothesis 8.3](../../JustRH/sec8_inert_kernel.tex#L168-L183)
nor [Hypothesis 13.1](../../JustRH/sec13_period_slopes.tex#L33-L38).
Descent, lattice inclusions and height bounds remain outside this audit.
