"""Exact controls for the integral-source index examples."""

from fractions import Fraction
from itertools import product
from math import comb, gcd, lcm, prod


def check_reduction(matrix, smith_entries, kernel_step, expected_index):
    """Compare direct reduction with the integral Smith entries."""
    denominator = lcm(*(x.denominator for row in matrix for x in row))
    cleared = [[int(denominator * x) for x in row] for row in matrix]
    image = set()
    for vector in product(range(denominator), repeat=len(kernel_step)):
        residue = tuple(
            sum(a * b for a, b in zip(row, vector)) % denominator
            for row in cleared
        )
        in_kernel = all(x % step == 0 for x, step in zip(vector, kernel_step))
        assert in_kernel == (not any(residue))
        image.add(residue)

    smith_index = prod(denominator // gcd(denominator, x) for x in smith_entries)
    assert len(image) == smith_index == prod(kernel_step) == expected_index
    print(f"D = {denominator}, Smith = {smith_entries}, index = {len(image)}")


def diagonal(entries):
    return [
        [Fraction(x if i == j else 0) for j in range(len(entries))]
        for i, x in enumerate(entries)
    ]


def main():
    check_reduction(diagonal((2, 3)), (1, 6), (1, 1), 1)
    check_reduction(diagonal((0, 0)), (0, 0), (1, 1), 1)
    check_reduction(diagonal((Fraction(1, 4), Fraction(1, 2), 2)), (1, 2, 8), (4, 2, 1), 8)
    check_reduction(diagonal((Fraction(1, 9),) * 3), (1, 1, 1), (9, 9, 9), 729)
    check_reduction(diagonal((Fraction(1, 2), 1)), (1, 2), (2, 1), 2)

    denominator = 3**12
    row = tuple(Fraction(x, denominator) for x in (1, 2, -1, 0))
    assert lcm(*(x.denominator for x in row)) == denominator
    assert gcd(*(int(denominator * x) for x in row)) == 1
    print(f"Rank one: D = index = {denominator}")

    for degree, expected in ((0, 1), (1, 1), (8, 280), (12, 27720)):
        coefficients = [comb(degree, i) for i in range(degree + 1)]
        denominator = lcm(*coefficients)
        assert denominator == expected
        assert gcd(*(denominator // x for x in coefficients)) == 1
        assert lcm(*range(1, degree + 1)) % denominator == 0
        print(f"Binomial degree {degree}: D = index = {denominator}")


if __name__ == "__main__":
    main()
