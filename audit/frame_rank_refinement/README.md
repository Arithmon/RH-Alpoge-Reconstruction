# Frame rank and mean-slope estimates

Reviewed upstream revision `ab28e8239624fc2fc90ad51d4e6d4cf327f13041`.
Both fork and upstream main resolved to this revision. The points of
comparison are [JustRH §13, lines 61–142][rank], [§14, Proposition 14.3
and Corollary 14.6][bessel], [§18, lines 57–91][assembly], and the
[frame lemma and integration in the long manuscript][long]. The searches
covered both manuscripts, tracked public notes (including text extracted
from the JustRH notes PDFs), the upstream merge history, public issue
search, the open pull-request page, and the linked issue and pull-request
threads. The public API listing of all pull requests was inaccessible
through the browser. The original Lean archive was outside this review.

Following [issue #2][issue2], [PR #14][deficit] bounds the integrated deficit by
`uH/(u+H)` in the long manuscript. Its proof uses the mean lower bound
and the per-entry upper bound by `s+u`. Both hold there, so that quantity
can also serve as the bound on the deficit integral when applying the
weighted rank refinement there. The integral is zero at either zero
endpoint. [PR #19][costs] treats word-dependent denominator costs in
JustRH. The searches found no equivalent centered rank estimate in the
material inspected. The inequalities used here are classical.

## Checks of the rank argument

For full source spaces, the range of the frame operator is the joint
image because `ker Q` is the intersection of the kernels of the adjoint
maps. On its positive eigenvalues, Cauchy–Schwarz gives
$t^2\le\operatorname{rk}(Q)\operatorname{tr}(Q^2)$, with equality when
the positive eigenvalues are equal. The trace lower bound is
$t\ge\Delta(1-\sqrt e)>0$. The source construction and nonempty word
set give $\Delta>0$ in JustRH, and $D'\ge D\ge1$ is explicit. In the
long manuscript the standalone frame lemma allows ambient dimension zero
in its wording, though its displayed trace quotient requires a positive
dimension. Its positive total source dimension and diagonal hypothesis
exclude dimension zero. Positive weights are absorbed by replacing
$A_i$ with $\sqrt{\gamma_i}A_i$, which preserves each filtered image.

For a second derivation of the centered inequality, write $a=\operatorname{tr}(PQ)/t$
and $y=\operatorname{tr}(P)/D'$. When $0<y<1$, the two diagonal
compressions of $Q/t$ in the splitting given by $P$ have traces $a$
and $1-a$. Cauchy–Schwarz on their eigenvalues, with the off-diagonal
squared norms nonnegative, gives
$1+\eta\ge a^2/y+(1-a)^2/(1-y)=1+(a-y)^2/(y(1-y))$.
At $y=0$ or $1$ one has $a=y$. This yields the manuscript's
centered estimate over the complex numbers. When $\eta=0$ it gives
$y\le c$ directly. When $p=1$ the bound $y\le1$ suffices. For fixed
$c$ the refined allowance for $y$ tends to one as $\eta$ increases.

The target rank uses rank-nullity for the restriction of $\rho$ to the
joint image. Scalar extension preserves rank, as can be seen from the
nonzero minors of the concatenated period matrix. In the Bessel case
$I_u$ identifies the coordinates with $(N_u)_v$, and
$\rho A_u=\kappa_u B_{u,v}I_u$ gives the inclusion in the period-map
image for every scalar. The filtration argument uses the corresponding
inclusion into the target slope step.

Exact SymPy 1.14.0 calculations reproduced the following cases.

| Data | Result |
| --- | --- |
| First three coordinate columns in dimension five | $p=0$, $y=2/5$, $\eta=2/3$. Projection to the last three coordinates loses two ranks and attains the target bound. Projection to the last two kills the image. |
| Two isotropic coordinate columns, with the first source filtered to zero and a zero-dimensional block adjoined | $p=y=1/2$, $\eta=e=0$. The first full image is nonzero and its filtered image is zero. Filtering every column gives $p=y=1$. |
| One column of length $1/\sqrt{2}$ in dimension one | $e=1/4$, $t=1/2$, $p=y=\eta=0$. |
| Column $(1/2,0)$ of weight four, and separately one unit column in dimension 64 | Full-space equality at $\eta=1$ and $\eta=63$, respectively. |
| Columns $(1,0)$ and $(3/5,4i/5)$ with only the first retained | $p=y=1/2$, $\eta=9/25$, $\operatorname{tr}(PQ)/t=8/25$. The centered inequality is strict, since $9/50<3/10$. |

Two deliberately weakened versions fail. If $Q=0$ in dimension one,
the trace-moment inequality holds with $\eta=0$ and the proposed rank
lower bound would be one. The empty family has $\Delta=0$ and gives
this example under the two Gram inequalities. For $A=(1,0)^{\mathsf T}$,
$\rho=(0,1)$, $B=(1)$ and $\kappa=0$, the scalar-row identity holds
but reversing the image containment would put a nonzero line in zero.

## Mean slope and denominator costs

The refined allowance uses $M=\min(U,H)$ as in the JustRH proof.
The inequalities $\sqrt{HM}\le H$, $1-\sqrt e\ge1/2$ and $1+\eta\ge1$
show that it is at most the coarse allowance. For
$(H,M,\sqrt e,\eta,\delta)=(4,1,1/4,1,1/2)$ the two allowances are
eight and twenty-four, respectively.

When denominators vary by word, the proof can be applied to the
auxiliary maps $D_u B_u$ with $J_u/D_u$ or $\kappa_u/D_u$, so the Gram
matrices stay fixed. The new thresholds must be computed with the
shifted heights. The old $H$ still works and the spread is at most
$U+\bar c-c_{\min}$. The refined allowance increases with $M$,
so this spread bound can be used before adding $\bar c$ to translate
back. The existing bound $8U+12b$ and the accounting in §18 still apply.
The uniform denominator estimate in [issue #16][issue16] remains open.

The hypotheses of JustRH §14 give $\sqrt e=o(\sigma)$,
$\eta\le\sigma+o(\sigma)$, $H\le b/\sigma$ and $1-\delta\ge1/2$.
Writing $a=\sqrt e$, one has
$2(M+a\sqrt{HM})/(1-a)\le 2M+4aH/(1-a)$.
The refined allowance is thus at most $4U+(2+o(1))b$ in this regime.
The same hypotheses already give the coarse allowance at most
$8U+(2+o(1))b$. The coefficient of $U$ improves by keeping the
trace normalization and the square-root deficit term. The factor
$1/(1+\eta)$ tends to one in this regime. This coefficient improvement
leaves the order of the assembly bound and its final exponent unchanged.

## Verification scope

`FrameRank.lean` was checked in an existing Mathlib installation with
Lean 4.33.1 (commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`)
and Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`.
From that project, run `lake env lean -j 1 /absolute/path/to/FrameRank.lean`.
The four declarations and their axiom inventories compiled with
`propext`, `Classical.choice`, and `Quot.sound` as the only axioms
reported. The first attempt at the integrated comparison failed in
`linarith`. The final proof scales the intermediate bound explicitly
and uses the multiplication identity for the denominator. The Lean
check starts with the centered scalar inequality. The matrix proof,
rank transport and integration are conventional proofs.

JustRH was built in scratch copies with TeX Live 2025 using
`pdflatex -interaction=nonstopmode -halt-on-error main.tex`, then
`bibtex main`, then two more identical pdfLaTeX passes. The baseline
had 74 pages and the patched version had 75. Both logs reported the
same pre-existing overfull box in §15, with no unresolved references
or citations. All 188 label numbers and 169 citation records, and the
generated bibliography, matched between builds.

Prepared and checked with OpenAI Codex. Verification comprised the
scalar Lean check, exact example calculations and a second derivation
of the matrix inequality. No human specialist or original-archive
kernel review was performed for this contribution.

[rank]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ab28e8239624fc2fc90ad51d4e6d4cf327f13041/JustRH/sec13_period_slopes.tex#L61-L142
[bessel]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ab28e8239624fc2fc90ad51d4e6d4cf327f13041/JustRH/sec14_bessel_periods.tex#L88-L212
[assembly]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ab28e8239624fc2fc90ad51d4e6d4cf327f13041/JustRH/sec18_assembly.tex#L57-L91
[long]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/ab28e8239624fc2fc90ad51d4e6d4cf327f13041/manuscript/sec13_frame.tex#L79-L254
[issue2]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/2
[deficit]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/14
[costs]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/19
[issue16]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/16
