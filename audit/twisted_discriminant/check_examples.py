"""Exact controls for local hermitian pairings and normalized indices."""

from fractions import Fraction
from itertools import combinations, permutations, product
from math import lcm, prod


def valuation(value, prime):
    value = Fraction(value)
    assert value
    numerator, denominator = value.as_integer_ratio()
    result = 0
    while numerator % prime == 0:
        numerator //= prime
        result += 1
    while denominator % prime == 0:
        denominator //= prime
        result -= 1
    return result


def determinant(matrix):
    size = len(matrix)
    return sum(
        (-1) ** sum(perm[i] > perm[j] for i, j in combinations(range(size), 2))
        * prod(matrix[i][perm[i]] for i in range(size))
        for perm in permutations(range(size))
    )


def smith_valuations(matrix, prime_valuation, column_count):
    previous = 0
    result = []
    for size in range(1, column_count + 1):
        minors = (
            determinant([[matrix[i][j] for j in cols] for i in rows])
            for rows in combinations(range(len(matrix)), size)
            for cols in combinations(range(column_count), size)
        )
        minimum = min(
            (prime_valuation(minor) for minor in minors if minor), default=None
        )
        if minimum is None:
            raise ValueError("The pairing matrix does not have full column rank")
        result.append(minimum - previous)
        previous = minimum
    return tuple(result)


def check_rational(matrix, expected, effective, signed, scalar_cost=None, prime=2):
    columns = len(expected)
    values = smith_valuations(matrix, lambda q: valuation(q, prime), columns)
    assert values == expected
    assert sum(max(-a, 0) for a in values) == effective
    assert sum(max(a, 0) for a in values) == effective - signed
    if len(matrix) == columns:
        assert -valuation(determinant(matrix), prime) == signed

    # These examples have denominators supported at the tested prime.
    denominator = lcm(*(Fraction(a).denominator for row in matrix for a in row))
    if scalar_cost is not None:
        assert columns * valuation(denominator, prime) == scalar_cost
        assert effective <= scalar_cost
    image = {
        tuple(sum((denominator * a) * z for a, z in zip(row, vector))
              % denominator for row in matrix)
        for vector in product(range(denominator), repeat=columns)
    }
    assert len(image) == prime ** effective


def gaussian_valuation(value, prime):
    """Divide a Gaussian integer repeatedly by the given Gaussian prime."""
    real, imag = value
    p, q = prime
    norm = p * p + q * q
    assert real or imag
    result = 0
    while True:
        real_numerator = p * real + q * imag
        imag_numerator = p * imag - q * real
        if real_numerator % norm or imag_numerator % norm:
            return result
        real, imag = real_numerator // norm, imag_numerator // norm
        result += 1


def check_split_places():
    primes = ((2, 1), (2, -1))
    # M has generator (2+i)^2 / (2-i)^3. Its pairing has generator 1/5,
    # and its dual has generator (2+i)^3 / (2-i)^2.
    lattice = tuple(
        2 * gaussian_valuation(primes[0], w) - 3 * gaussian_valuation(primes[1], w)
        for w in primes
    )
    dual = tuple(
        3 * gaussian_valuation(primes[0], w) - 2 * gaussian_valuation(primes[1], w)
        for w in primes
    )
    assert lattice == (2, -3) and dual == (3, -2)
    assert tuple(b - a for a, b in zip(lattice, dual)) == (1, 1)
    assert tuple(gaussian_valuation((5, 0), w) for w in primes) == (1, 1)
    assert -2 * lattice[0] == -4

    # I has generator (2+i)(2-i)^2 = 10-5i in the projection example.
    congruence = tuple(gaussian_valuation((10, -5), w) for w in primes)
    gram_lambda = tuple(gaussian_valuation((250, 0), w) for w in primes)
    assert congruence == (1, 2) and gram_lambda == (3, 3)
    assert -gram_lambda[0] + congruence[0] + congruence[1] == 0
    assert -gram_lambda[0] + 2 * congruence[0] == -1
    assert -gram_lambda[0] + congruence[0] + 0 == -2  # Other type at minus.
    assert sum(congruence) == sum(reversed(congruence))
    assert sum(Fraction(1, 2) for _ in primes) == 1  # In units of log 5.


def main():
    check_rational([[Fraction(1, 2)]], (-1,), 1, 1)
    diagonal_vector = (1, 1)
    squared_norm = sum(a * a for a in diagonal_vector)
    projection_generator = Fraction(diagonal_vector[0], squared_norm)
    dual_generator = 1 / (projection_generator * squared_norm)
    check_rational([[projection_generator * squared_norm]], (0,), 0, 0)
    check_rational([[a] for a in diagonal_vector], (0,), 0, 0)
    congruence_length = -valuation(projection_generator, 2)
    remainder = valuation(dual_generator, 2)
    projected_discriminant = -valuation(projection_generator ** 2 * squared_norm, 2)
    assert projected_discriminant == congruence_length + remainder == 1
    assert -valuation(squared_norm, 2) + 2 * congruence_length == 1

    quarter = Fraction(1, 4)
    check_rational([[quarter, 0], [0, 1]], (-2, 0), 2, 2, scalar_cost=4)
    check_rational([[quarter, 0], [0, quarter]], (-2, -2), 4, 4, scalar_cost=4)
    check_rational([[1, 0], [0, 1]], (0, 0), 0, 0, scalar_cost=0)
    check_rational([[4, 0], [0, 1]], (0, 2), 0, -2)
    check_rational([[quarter, 0], [0, 4]], (-2, 2), 2, 0)
    # Add twice the second row to the first, then the first column to the second.
    changed = [[quarter, quarter + 8], [0, 4]]
    check_rational(changed, (-2, 2), 2, 0)
    check_rational(changed + [[quarter, quarter + 12]], (-2, 2), 2, 0)
    for clearing_power in (2, 3, 5):
        cleared = [[2 ** clearing_power * q for q in row] for row in changed]
        values = smith_valuations(cleared, lambda q: valuation(q, 2), 2)
        assert tuple(a - clearing_power for a in values) == (-2, 2)
    check_rational([], (), 0, 0)
    try:
        smith_valuations([[0]], lambda q: valuation(q, 2), 1)
    except ValueError:
        pass
    else:
        raise AssertionError("A degenerate pairing passed the rank check")

    ramification = gaussian_valuation((2, 0), (1, 1))
    assert ramification == 2 and gaussian_valuation((1, 1), (1, 1)) == 1
    weight = Fraction(1, 2)  # log N(w) / [F:Q] in units of log 2.
    assert Fraction(-ramification, ramification) == valuation(Fraction(1, 2), 2)
    ramified_factors = smith_valuations(
        [[Fraction(1, 2), 0], [0, 1]], lambda q: ramification * valuation(q, 2), 2
    )
    assert ramified_factors == (-2, 0)
    local_length = sum(max(-a, 0) for a in ramified_factors)
    assert weight * local_length / 2 == Fraction(1, 2)
    assert weight * ramification == 1
    assert 2 ** local_length == 4
    check_split_places()

    # [D:P^#] equals the valuation of a generator of P^# minus that of D.
    assert valuation(1, 2) - valuation(2, 2) == -1
    assert valuation(4, 2) - valuation(2, 2) == 1
    print("Exact rational and Gaussian lattice controls passed.")


if __name__ == "__main__":
    main()
