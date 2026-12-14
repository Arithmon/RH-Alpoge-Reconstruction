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

## Lean check of the finite inequality

[FullInterval.lean](FullInterval.lean) uses Lean 4.37.0-rc2 and Mathlib
`0c200c9b54fe785fbaeea52be8f47c60245788bc`, the versions used by
[JustRH-Lean](https://github.com/jimjamzola/JustRH-Lean/tree/a2961ca27047a5af607afc42a85296b28f3496ce).
From a Lake project with that Mathlib available, run

```sh
lake env lean -DwarningAsError=true /absolute/path/to/FullInterval.lean
```

The file needs no archive modules. Both printed axiom lists contain only
`propext`, `Classical.choice` and `Quot.sound`.

In `FullInterval.fullInterval`, use the partition from $s-H$ to $s+U$
cut at the interior source and target slopes. The lists $r,t$ have
normalized masses $m,b$ (one over the respective rank per direction).
For a slope $r_j$, the difference of positive parts at the endpoints of
a cell is the length of its portion above $r_j$. Summing cells telescopes,
including when slopes tie, fall outside the interval or the interval
degenerates. The theorem derives both aggregate counting bounds from
the source mean, upper endpoint and target cutoff.

In a cell of width $w$, the Lean inputs $p,z$ to the projector estimate
are **width times** the manuscript fractions. Thus multiplying the
centered estimate by $w$ replaces the two radicals by
$\sqrt{w}\sqrt p$ and $\sqrt{\eta}\sqrt z\sqrt{w-z}$.
The proof applies finite Cauchy–Schwarz, bounding the sum of residual
widths by the interval length, and solves the quadratic.
`FullInterval.zeroDefect` specializes the resulting allowance to
zero Gram errors and a retained fraction of at least one half.

The pointwise frame and filtration comparisons are hypotheses. This
check does not formalize their arithmetic realization, the asymptotic
argument of §18 or any implication for zeta zeros.
