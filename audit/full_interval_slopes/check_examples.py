"""Coordinate-frame controls for JustRH §§13 and 18. Run with assertions on."""

from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product


def mean(values):
    return F(sum(values), len(values))


def integral(slopes, lo, hi):
    # Count by thresholds, independently of the individual deficit formula.
    return sum(mean([z < t for z in slopes]) for t in range(lo + 1, hi + 1))


def check():
    cases = sharp = 0
    for d in range(1, 6):
        # An orthonormal frame, followed by projection onto retained coordinates.
        for slopes in combinations_with_replacement(range(-1, 2), d):
            for costs in product(range(2), repeat=d):
                shifted = [z - c for z, c in zip(slopes, costs)]
                s, ell = mean(slopes), mean(costs)
                hi = max(slopes)
                U = hi - s
                for k in range((d + 1) // 2, d + 1):
                    a = F(k, d)
                    for keep in combinations(range(d), k):
                        target = [shifted[i] for i in keep]
                        lo = min(0, min(target), min(slopes))
                        Z = integral(shifted, lo, hi)
                        assert a * integral(target, lo, hi) <= Z
                        assert Z <= min(hi - lo, U + ell)
                        loss = s - mean(target)
                        assert loss <= Z / a - U <= U + 2 * ell
                        cases += 1
                        if a == F(1, 2) and U and ell and loss == U + 2 * ell:
                            sharp += 1

    # Unequal multiplicities of frame directions. Each column is a unit
    # vector. In each retained row use the highest incident source slope.
    uneven = 0
    for rows in product(range(3), repeat=4):
        counts = [rows.count(i) for i in range(3)]
        eta = F(3 * sum(c*c for c in counts), 16) - 1
        for slopes in product(range(-1, 2), repeat=4):
            hi = max(slopes)
            Z = 0
            for t in range(0, hi + 1):
                hit = {i for i, z in zip(rows, slopes) if z >= t}
                missed = 1 - F(len(hit), 3)
                p = mean([z < t for z in slopes])
                assert max(0, missed - p)**2 <= eta * missed * (1 - missed)
                Z += missed
            B = hi - mean(slopes)
            assert max(0, Z - B)**2 <= eta * Z * (hi + 1 - Z)
            target = [max((z for i, z in zip(rows, slopes) if i == j),
                          default=-1) for j in range(2)]
            assert hi - mean(target) <= F(3, 2) * Z
            uneven += 1
    assert sharp > 0
    print(cases, "projections,", sharp, "sharp with both costs positive,",
          uneven, "frames with repetitions")


if __name__ == "__main__":
    check()
