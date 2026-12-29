# From content to the mean slope

## Generic filtration lemma

Use the doubled normalized Arakelov degree and the Harder–Narasimhan
(HN) conventions of [§3](../../JustRH/sec3_accounting.tex#L94-L107)
and [§13](../../JustRH/sec13_period_slopes.tex#L16-L61).
Let $F$ be a number field of degree $d$, $O=\mathcal O_F$, and $N,R$ be full finite
projective Hermitian $O$-lattices. Give $C=\operatorname{Hom}_O(R,O)$
the dual metrics. This is the lattice in the **$F$-linear dual** cut out by
integral evaluations. A trace pairing into $\mathbb{Z}$ would introduce
the codifferent. Write $L_F=L\otimes_O F$ and $L_v=L_F\otimes_{F,v}\mathbb{C}$.

For a nonzero $F$-linear $b:N_F\to C_F$ put

$$
 J=\sum_{x\in N,\ r\in R} O\,b(x)(r),\quad
 m_w=v_w(J),\quad \ell_w=\frac{\log\mathrm{N}\mathfrak{p}_w}{d},
 \qquad
 H_{\mathrm{ad}}(b)=
 \underbrace{\frac1d\sum_\sigma\log\|b_\sigma\|_{\mathrm{op}}^2}_{h_\infty(b)}
 -2\sum_{w\ {\mathrm{finite}}}\ell_w m_w .
$$

**Claim.** If $H_{\mathrm{ad}}(b)\le h$, then for every real $a$,

$$
 b((N_{\ge a+h})_F)\subseteq(C_{\ge a})_F .
$$

The zero map has this inclusion for any $h$, with no height or inverse
ideal needed. The assertion survives extension to $v$ and multiplication
there by any complex scalar.

**Content and normalization.** Evaluating on two finite generating sets
generates $J$ by bilinearity. Fullness gives a nonzero value and clearing
these finitely many denominators gives a fractional ideal. Localization
commutes with this image of $N\otimes_O R$ and with duality. In local
bases, $m_w$ is the minimum valuation of the nonzero matrix entries
($v_w(\pi_w)=1$). The image description proves basis independence.
Fractional ideal factorization gives finite support and
$\log\mathrm{N} J=d\sum_w\ell_w m_w$, with the absolute norm extended
multiplicatively to quotients. Thus $b(N)\subseteq C$ iff $J\subseteq O$.

For $\lambda\in F^\times$, the determinant of multiplication by $\lambda$
has absolute value $\mathrm{N}((\lambda))$ by the lattice index formula
(first for integral $\lambda$, then by division). Its eigenvalues are
the $\sigma(\lambda)$, counting both embeddings in each complex pair.
Taking logarithms gives

$$
 d^{-1}\sum_\sigma\log|\sigma(\lambda)|^2
 =2\sum_w\ell_w v_w(\lambda).
$$

Since $J(\lambda b)=\lambda J(b)$, the two changes cancel even for
fractional content. A scalar given only at $v$ permits no such inference.

**Twisting the entire filtration.** For a nonzero fractional ideal $I$
keep the ambient metrics and put $q_I=-2\log\mathrm{N}(I)/d$.
Saturated subobjects of $L$ are exactly $L\cap W$ for rational
subspaces $W\subseteq L_F$. Locally $I$ is principal, so
$IL\cap W=I(L\cap W)$ by checking every localization. This preserves
inclusions and ranks, with inverse twist $I^{-1}$. Tensoring by $I$
is exact, so subquotients twist the same way. Induced and quotient
metrics agree under the ambient generic identifications.

For any such rank-$k$ lattice $S$, $\det(IS)=I^k\det S$. For integral
$I$ the additive index is $(\mathrm{N} I)^k$, hence doubled degree changes
by $kq_I$. Inverting integral twists proves this also for fractional $I$.
Thus all subobject degrees at rank $k$ change by the same $kq_I$.
Equivalently the HN polygon gains the linear function $xq_I$, and
semistability of each successive quotient is preserved by the same
subobject comparison. By uniqueness the flag twists and every slope
increases by $q_I$. In particular

$$
 (IL)_{\ge t}=I(L_{\ge t-q_I}).
$$

The rightmost contact at a jump retains the whole equal-slope piece.

**Integral step.** For any nonzero integral morphism $f:L\to C$,
project $S=L_{\ge a+h_\infty(f)}$ into $C/C_{\ge a}$. If the image
$A$ has positive rank $k$, the kernel is saturated since the target is
torsion free. Give the source quotient $Q$ its quotient norms and the
actual image $A$ its subspace norms. The map $Q\to A$ is a lattice
isomorphism. Its operator norm at $\sigma$ is at most that of $f_\sigma$
by projection and minimum-norm lifting. Its determinant norm is at most
$\|f_\sigma\|_{\mathrm{op}}^k$ by the singular values. Comparing determinant
degrees in this isomorphism gives

$$
 \mu(A)\ge\mu(Q)-h_\infty(f)\ge a .
$$

Here the second inequality uses the HN quotient property of $S$.
Saturating $A$ would only **increase** its slope by
$2\log[A^{\mathrm{sat}}:A]/(dk)$. Every nonzero saturated subobject of the
target quotient has slope strictly below $a$. This contradiction proves
the integral inclusion, also at ties.

**Untwisting.** Take $L=J^{-1}N$. Its content for $b$ is $O$ and its
shift is $\Delta_J=2\log\mathrm{N} J/d$. The archimedean norm is unchanged.
The step at $a+h_\infty(b)$ on $L$ has the generic subspace at
$a+h_\infty(b)-\Delta_J=a+H_{\mathrm{ad}}(b)$ on $N$. Nesting proves the
claim. For lines $b$ identifies $N$ with $JC$ locally and globally,
so $\mu(N)=\mu(C)-2\log\mathrm{N} J/d+h_\infty(b)$ by the determinant
formula. The bound is exact there. Even $b=2/3$ between standard
integer lines has height zero and fails integral membership. Conversely
13.1 gives $m_w\ge0$ and $h_\infty\le h_u$ on every nonzero word,
hence the claimed bound.

**Literature check.** [Bost–Chen, arXiv:1203.0216v1, §2.6,
Prop. 2.10(3), p. 32](https://arxiv.org/pdf/1203.0216v1#page=32)
uses the logarithm of the operator norm with local degree weights on
models of bundles over $\overline{\mathbb{Q}}$. For compatible conjugate
metrics and lattice sup norms at $w\mid p$, the local norm is
$p^{-m_w/e_w}$ by testing basis vectors. Weighting by $e_w f_w/d$
gives $-\ell_w m_w$, where $f_w$ is residue degree. Infinite weights
count embeddings. Thus our height is twice theirs. Their nonzero-map
inequality compares minimum source slope to maximum target slope plus
height. The proof above works directly over $F$ without identifying
absolute and relative filtrations or requiring conjugate metrics to agree.

## Analytic rows

At one fixed point keep all the [§14 data](../../JustRH/sec14_bessel_periods.tex#L66-L119),
including the words, shift, $X_u=(N_u)_v$, $Y=R_v$, the embeddings and
the column coordinates $I_u$ for which $i_u I_u$ is isometric.
Write $M_u$ **here** for the analytic map, distinct from the §12 base
lattice. With the common surjection $\rho$ and the original $A_u$,

$$
 M_u=\rho A_u I_u^{-1},\qquad
 M_u(x)(r)=c_u^{-1/2}\langle j(r),\mathcal P_u i_u(x)\rangle .
$$

The two conjugations in the row cancel. Injectivity of $j$ and
nondegeneracy of the pairing give surjectivity of $\rho$.

**Sufficient condition.** Suppose $M_u$ belongs to the complex span of
finitely many $b_{uj,v}$ with $b_{uj}:(N_u)_F\to C_F$ nonzero rational
maps of $H_{\mathrm{ad}}\le h_u$ in the actual metrics and lattices.
Allow the empty span for zero. Each generator maps the same filtered
source into the same target, hence so does the sum by linearity.
No arithmetic height is taken on this sum. For blocks one must extend
each map to the full domain and codomain over $F$ and check its actual
content and norms there, including projections and inclusions. Integral
orthogonal direct summands allow extension by zero without change,
since the projection preserves the lattice and has norm one on a
nonzero summand. A complex block splitting alone gives no such control.

In fixed bases let $G$ have columns $\operatorname{vec}(b_{uj,v})$.
The test is $\operatorname{rk}[G\mid\operatorname{vec}(M_u)]=
\operatorname{rk}G$. Equivalently **every common relation** among the
generator entries must vanish on the independently evaluated analytic
entries. Indeed the tuple of generator functionals on $X_u\otimes Y$
has kernel their common kernel. A functional killing it factors through
the image and extends to the tuple space by a basis extension. Its
coordinates give the desired combination. A violating tensor separates.
This also gives a sufficient version of the §14 transfer step by
transferring only these common relations through the unfolding integral.
See [the two linear algebra checks](PeriodSpan.lean).

## Mean estimate

Use $d_u=\operatorname{rk}N_u>0$, $\Delta=\sum d_u>0$,
$D'\ge D=\operatorname{rk}C\ge1$, $\delta=1-D/D'$ and

$$
 z_{ui}=\lambda_i(N_u)-h_u,\quad s=\Delta^{-1}\sum_{u,i}z_{ui},
 \quad U=\max_{u,i} z_{ui}-s,\quad H\ge(s+\mu_{\max}(R))_+ .
$$

The only row input here is
$M_u(((N_u)_{\ge a+h_u})_v)\subseteq(C_{\ge a})_v$
for $a=s-t$, $0\le t\le H$. First filter, then extend. Set
$V_u(t)=I_u^{-1}(((N_u)_{\ge s-t+h_u})_v)$. The sum of their
codimensions divided by $\Delta$ is
$p(t)=\Delta^{-1}\#\{(u,i):z_{ui}<s-t\}$, with strict inequality.

Keep both [Gram bounds and the rank lemma](../../JustRH/sec13_period_slopes.tex#L74-L116)
with $0\le e\le1/4$, $\eta\ge0$. For $Z=\sum A_u V_u(t)$ the map
$\mathbb{C}^{D'}/Z\to C_v/(C_{\ge s-t})_v$ induced by $\rho$ is onto.
Hence

$$
 D^{-1}\#\{i:\lambda_i(C)<s-t\}
 \le\frac{\operatorname{codim}Z}{D}
 \le\frac{\eta+4\sqrt e+4p(t)}{1-\delta}.
$$

The integral of $p$ is the mean of $\min(H,(s-z_{ui})_+)$.
It is at most $H$ and at most the mean positive excess above $s$
by centering, hence at most $U$. Duality gives $\lambda_i(C)\ge s-H$,
so the left integral is the full mean positive deficit. Consequently

$$
 s-\mu(C)\le e_3=
 \frac{(\eta+4\sqrt e)H+4\min(U,H)}{1-\delta}.
$$

This includes $H=0$ by the cutoff alone. The sharper §13 estimate
using $\int\sqrt p\le\sqrt{H\min(U,H)}$ also survives. The full-interval
argument of #50 requires steps up to $s+U$, available from the span
condition for all $a$ (use the original sources and zero index cost).

For the [§14 corollary](../../JustRH/sec14_bessel_periods.tex#L121-L216)
retain the same analytic construction and transfer hypothesis wherever
used, full diagonal and ordered mixed estimates, dimension bound and
uniform window hypotheses. With $\sigma=x^{-C_H}$, $C_H>0$,
$\lambda\le\sigma$, $\tau+\alpha+\beta+1-\vartheta=o(\sigma)$,
compression gives $\sqrt e=\tau/\sqrt\vartheta=o(\sigma)$ and

$$
 1+\eta=\frac{1+\beta}{(1-\sqrt e)^2}
 \left(\frac{1+\alpha}{\vartheta^2}
       +\frac{\lambda(1+\sqrt e)^2}{\vartheta}\right)
 =1+\lambda+o(\sigma).
$$

Thus $H\le b/\sigma$ gives $(\eta+4\sqrt e)H\le6b$ eventually and
$D\ge D'/2$ gives $e_3\le8U+12b$. Keep the original spread bound,
metrics, uniformity, §3 wordwise accounting and all other §18 premises.
This substitutes for a proof of the **mean inequality** only.
At $p=0$ the sharper rank lemma gives joint rank at least
$(1/(1+\eta)-\delta)D'$ after projection. This bounds the sum of
generator images. For the prescribed rational $B_u$ one still needs containment of the
projected analytic images in their image sum, as supplied by the scalar
identity even for zero scalars. Extension of scalars preserves that rank.

## Comparison of costs

If $D_u b$ is integral for a positive integer $D_u$, then
$H_{\mathrm{ad}}(b)\le h_\infty(b)+2\log D_u$ by scaling. The
[denominator argument](../../JustRH/sec13_period_slopes.tex#L179-L237)
allows a shifted mean and spread. Here a signed correction fitting
$h_u$ keeps both unchanged. The [index method](../../JustRH/sec13_period_slopes.tex#L278-L364)
instead filters $N\cap b^{-1}C$ and pays $2\log[N:N^{\mathrm{int}}]/(d\,\operatorname{rk}N)$
in the source mean. For $\operatorname{diag}(1/p,1,\dots,1)$ on standard
rank-$r$ lattices the latter is $2\log(p)/r$ while the content correction
is $2\log p$ and the archimedean height is zero ($r>1$).
Conversely $2/3$ on lines fits $h=0$ with index three. The tests
control different quantities. No ordering of the resulting mean
allowances is needed.
