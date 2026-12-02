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
