"""Exact controls for the normalized Fock pairing and doubled slopes."""

from fractions import Fraction
from itertools import combinations, permutations
from math import factorial, prod


def permutation_sign(p):
    return (-1) ** sum(p[i] > p[j] for i, j in combinations(range(len(p)), 2))


def multiply(p, q):
    product = {}
    for a, x in p.items():
        for b, y in q.items():
            monomial = tuple(sorted(a + b))
            product[monomial] = product.get(monomial, 0) + x * y
    return {monomial: coefficient for monomial, coefficient in product.items()
            if coefficient}


def monomial_factorial(monomial):
    return prod(factorial(monomial.count(variable)) for variable in set(monomial))


def standard_fock(p, q):
    return sum(a * q.get(m, 0) * monomial_factorial(m) for m, a in p.items())


def leading_minor(size, rank):
    return {
        tuple(row * rank + p[row] for row in range(size)): permutation_sign(p)
        for p in permutations(range(size))
    }


def highest_vector(weight):
    rank = len(weight)
    polynomial = {(): 1}
    for size, (a, b) in enumerate(zip(weight, weight[1:] + (0,)), start=1):
        for _ in range(a - b):
            polynomial = multiply(polynomial, leading_minor(size, rank))
    return polynomial


def permanent_pair(gram, a, b):
    return sum(prod(gram[i][j] for i, j in zip(a, p)) for p in permutations(b))


def expand_product(vectors, monomial):
    result = {(): 1}
    for i in monomial:
        result = multiply(result, {(j,): x for j, x in enumerate(vectors[i]) if x})
    return result


def fock_controls():
    gram = ((2, 1), (1, 2))
    vectors = ((1, 1, 0), (1, 0, 1))  # Isometric in the standard rational space.
    changed = (vectors[0], tuple(a + b for a, b in zip(*vectors)))
    matrices = {
        2: [[8, 4, 2], [4, 5, 4], [2, 4, 8]],
        3: [[48, 24, 12, 6], [24, 24, 18, 12],
            [12, 18, 24, 24], [6, 12, 24, 48]],
    }
    for degree, expected in matrices.items():
        monomials = [(0,) * (degree - j) + (1,) * j for j in range(degree + 1)]
        assert [[permanent_pair(gram, a, b) for b in monomials]
                for a in monomials] == expected
        for basis in (vectors, changed):
            basis_gram = [[sum(x * y for x, y in zip(v, w)) for w in basis] for v in basis]
            expanded = [expand_product(basis, m) for m in monomials]
            assert [[standard_fock(p, q) for q in expanded] for p in expanded] == [
                [permanent_pair(basis_gram, a, b) for b in monomials] for a in monomials
            ]
        for size in range(1, len(expected) + 1):
            assert sum(permutation_sign(p) * prod(expected[i][p[i]] for i in range(size))
                       for p in permutations(range(size))) > 0

    # The metric on the rational dual of diag(1,T) has a nonintegral entry.
    dual_norm = Fraction(1, 5)
    assert permanent_pair(((1, 0), (0, dual_norm)), (1, 1), (1, 1)) == Fraction(2, 25)

    for weight, expected in (
        ((0,), 1), ((3,), 6), ((2, 0), 2), ((1, 1), 2),
        ((2, 1), 3), ((2, 2), 12), ((3, 0, 0), 6),
        ((1, 1, 1), 6), ((2, 1, 1), 8), ((2, 2, 2), 144),
    ):
        highest = highest_vector(weight)
        degree = sum(weight)
        assert highest and all(len(m) == degree for m in highest)
        assert all(isinstance(a, int) for a in highest.values())
        denominator = standard_fock(highest, highest)
        assert denominator == expected
        numerator = prod(factorial(a + len(weight) - i - 1) for i, a in enumerate(weight))
        hook_factor = prod(weight[i] - weight[j] + j - i
                           for i, j in combinations(range(len(weight)), 2))
        assert numerator == denominator * hook_factor
        assert denominator <= factorial(degree) * len(weight) ** (2 * degree)


def degree_and_class_controls():
    # For rank one over Q, exp(-mu) is the squared norm of the generator.
    for gram, slope_factor in ((1, 1), (7, Fraction(1, 7)), (Fraction(1, 7), 7)):
        assert 1 / Fraction(gram) == slope_factor
        assert 1 / (9 * Fraction(gram)) == Fraction(slope_factor, 9)
    # A finite integral reference metric alone allows an arbitrarily large cost.
    assert 1 / Fraction(1, 2**40) == 2**40

    # I = (2+i)^2/(2-i) has norm 5. Conjugation exchanges its exponents.
    exponents = (2, -1)
    conjugate = exponents[::-1]
    h_exponents = (-1, -1)  # h = 1/5.
    assert tuple(a + b + c for a, b, c in zip(exponents, conjugate, h_exponents)) == (0, 0)
    assert tuple(-b - c for b, c in zip(conjugate, h_exponents)) == exponents
    assert tuple(-a - c for a, c in zip(exponents, h_exponents)) != exponents
    ideal_norm = Fraction(5) ** sum(exponents)
    element_norm = Fraction(1, 25)
    assert ideal_norm ** 2 * element_norm == 1
    # Compare exp(-mu) before and after a quadratic base change without logs.
    element_norm = Fraction(4, 25)
    before = ideal_norm ** 2 * element_norm
    after = ideal_norm ** 4 * element_norm ** 2
    assert before == 4 and after == 16 and after == before ** 2

    # W_(2,0) and V_(2,0) with the standard highest norm 2.
    minor_span = (Fraction(1), Fraction(1, 2), Fraction(1))
    weyl = (minor_span[0], 4 * minor_span[1], minor_span[2])
    assert prod(weyl) / prod(minor_span) == 4  # Index two squared.
    assert min(minor_span) == Fraction(1, 2) and min(weyl) == 1

    prime = 5
    raw = [permanent_pair(((1, 0), (0, prime)), m, m)
           for m in ((0, 0), (0, 1), (1, 1))]
    assert raw == [2, prime, 2 * prime ** 2]
    for twist in (-2, -1, 0, 1, 2):
        twisted = [Fraction(g, 2) * Fraction(prime) ** twist for g in raw]
        assert min(twisted) == Fraction(prime) ** twist
        assert all((2 * a / Fraction(prime) ** twist).denominator == 1 for a in twisted)
    assert 1 / Fraction(prime) ** -2 == prime ** 2  # Determinant-only twist.

    # Distinct-variable monomials have norm 1 before dividing by 2! or 3!.
    a = {(0, 1): 1}
    b = {(0, 1, 2): 1}
    tensor_norm = Fraction(standard_fock(a, a), 2) * Fraction(standard_fock(b, b), 6)
    assert tensor_norm == Fraction(1, 12)
    # Sign change on the second coordinate leaves the first line fixed.
    weighted_class = (tensor_norm, 1, 1)
    fixed_line = weighted_class[0]
    assert 1 / (fixed_line / 2) == 2 / fixed_line
    assert min(weighted_class + (Fraction(1, 5),)) == fixed_line
    # Two norm-one coordinate lines in a nonorthogonal sum.
    assert 1 + 1 - 2 * Fraction(3, 4) == Fraction(1, 2)



def metric_transport_controls():
    # The columns of B describe an integral basis in an orthonormal frame.
    basis = ((2, 0), (1, 1))
    gram = ((4, 2), (2, 2))
    monomials = ((0, 0), (0, 1), (1, 1))
    expected = [[16, 8, 4], [8, 6, 4], [4, 4, 4]]
    assert [[Fraction(permanent_pair(gram, a, b), 2) for b in monomials]
            for a in monomials] == expected
    # Change the orthonormal frame by a rational rotation.
    rotated = tuple((Fraction(3 * x - 4 * y, 5), Fraction(4 * x + 3 * y, 5))
                    for x, y in basis)
    for frame_coordinates in (basis, rotated):
        expanded = [expand_product(frame_coordinates, m) for m in monomials]
        assert [[Fraction(standard_fock(p, q), 2) for q in expanded]
                for p in expanded] == expected
    det_squared = (basis[0][0] * basis[1][1] - basis[0][1] * basis[1][0]) ** 2
    assert Fraction(expected[0][0], det_squared) == 4  # Twist by det^{-1}.

    # The highest vector and the determinant of the metric can agree while
    # the slope of a different line changes. The diagonal is for Q with norm T.
    t, r = 5, 2 ** 20
    fock = (1, Fraction(t, 2), t ** 2)
    rescaled = (1, Fraction(t, 2 * r), r * t ** 2)
    assert fock[0] == rescaled[0] and prod(fock) == prod(rescaled)
    assert 1 / rescaled[1] == r / fock[1]



def extension_metric_controls():
    # Three complex pairs above one pair in Q(i), using squared norms.
    downstairs = (Fraction(5),) * 2
    upstairs = downstairs * 3
    assert prod(upstairs) == prod(downstairs) ** 3
    # Compare exp(6 * mu) in the doubled slope convention.
    r = 17
    moved = (Fraction(1, r ** 2),) * 2 + (Fraction(1),) * 4
    assert 1 / prod(moved) == r ** 4


def weight_controls():
    # Synthetic half-integral parameters from the form of the level-zero rule.
    k = 4
    a, b = 100, 12
    top = (a + Fraction(3, 2), Fraction(11, 2), Fraction(3, 2), -b - Fraction(3, 2))
    other = (Fraction(49, 2), Fraction(11, 2), Fraction(3, 2), Fraction(-1, 2))
    for parameters, bottom, degree in ((top, -b, 143), (other, 1, 27)):
        weight = tuple(h - Fraction(k + 1, 2) + i for i, h in enumerate(parameters, 1))
        assert weight == tuple(sorted(weight, reverse=True))
        assert all(t.denominator == 1 for t in weight)
        assert weight[-1] == bottom
        assert sum(t - bottom for t in weight) == degree


if __name__ == "__main__":
    fock_controls()
    degree_and_class_controls()
    metric_transport_controls()
    extension_metric_controls()
    weight_controls()
    print("Exact Fock, degree, determinant twist, and weight controls passed.")
