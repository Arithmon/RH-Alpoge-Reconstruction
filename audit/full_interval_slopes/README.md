# Full-interval mean slope check

[Issue #34](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/34)
by erythrofr proposed integrating above the original mean as well as
below it. The calculation in JustRH §§13 and 18 combines this with the
[normalized source index](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/28).
The center, cutoff, spread and height allowances all refer to the
original data. Only the source filtration in the mean estimate changes.
The argument uses the centered projector estimate before its last
relaxation and solves the resulting quadratic directly.

## Equality with a genuine source index

Work over the rationals with one word. Give the standard basis of
$\mathbb Z^2$ orthogonal lengths $e^{u/2}, e^{-u/2}$ for $u>0$.
Give the target $\mathbb Z$ generator length $m e^{u/2}$ for an integer
$m>1$. The map $(z,w)\mapsto z/m$ has operator norm one, so take
height allowance zero. Take the identity frame, the standard source
identification and that same map as the complex surjection. Both Gram
defects vanish and the retained rank fraction is $1/2$.

The original slopes are $-u,u$, with mean zero and spread $U=u$.
The integral source is $m\mathbb Z\oplus\mathbb Z$. Its index is
$m$, so the doubled loss per source dimension is $\ell=\log m$.
The target slope is $-u-2\log m$. Taking $H=u+2\log m$ gives equality
in the new estimate, with loss $U+2\ell$. The entire index loss falls on the
one direction retained by the projection. Thus an estimate that assumes the index loss is uniformly distributed over the
retained directions can fail even for an identity frame.

This example concerns the abstract filtration and Gram comparison only.
It asserts no realization by the prescribed theta family and no optimality
for the complete arithmetic budget.

## Exact checks

Run `python3 audit/full_interval_slopes/check_examples.py` from the root.
All comparisons use integers or fractions. Integer slopes make the
right-endpoint count with a strict threshold exact on each unit interval.

- 13,790 coordinate projections include tied slopes, truncated auxiliary
  slopes and zero-length intervals. In 42 half-rank cases both losses
  are positive and the bound is attained.
- 6,561 frames with repeated coordinate columns test the centered rank
  inequality and its integrated version with a nonzero Gram defect.
  The cutoff is −1. A row with no incident column has that slope.

These are finite controls. The uniform frame, endpoint, height and
window hypotheses remain necessary, as does control of any index cost.
