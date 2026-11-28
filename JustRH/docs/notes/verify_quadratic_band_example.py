"""Reproduce the finite-field and relaxed-scalar checks in Quadratic_Band_Survivors."""

from math import gcd, isqrt


def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def quadratic_character(u, q):
    """The primitive character of discriminant -q for q prime and q = 3 mod 4."""
    residue = pow(u, (q - 1) // 2, q)
    return -1 if residue == q - 1 else residue


def residue_witness(q, p, e, a, auxiliary_prime, z):
    """For known primes and z of order q*p**a, return the residue symbol and capped depth."""
    ell = auxiliary_prime
    precision = p**a
    modulus = q * precision
    if a < 1 or (ell - 1) % modulus or (e % 2, q % 4) != (1, 3):
        raise ValueError("Check depth, splitting, twist, and quadratic discriminant")
    if pow(z, modulus, ell) != 1 or any(pow(z, modulus // r, ell) == 1 for r in (q, p)):
        raise ValueError("The chosen root has the wrong order")
    product = 1
    for u in range(1, modulus):
        if gcd(u, modulus) == 1:
            exponent = quadratic_character(u, q) * pow(u, e, precision) % precision
            product = product * pow(1 - pow(z, u, ell), exponent, ell) % ell
    symbol = pow(product, (ell - 1) // precision, ell)
    power = symbol
    order_exponent = 0
    while power != 1:
        power = pow(power, p, ell)
        order_exponent += 1
        if order_exponent > a:
            raise ValueError("The residue symbol is outside the expected group")
    return symbol, a - order_exponent


def smoothed_scalar(q, p, e, a):
    precision = p**a
    modulus = q * precision
    numerator = sum(
        quadratic_character(u, q) * pow(u, -(e + 1), precision)
        for u in range(1, (modulus + 1) // 2)
        if gcd(u, modulus) == 1
    )
    denominator = 2 - quadratic_character(2, q) * 2 ** (e + 1)
    return numerator * pow(denominator, -1, precision) % precision


def main():
    ell, q, generator = 6_220_567, 11, 5
    factors = (2, 3, 11, 89, 353)
    assert all(is_prime(r) for r in (*factors, ell))
    assert ell - 1 == 2 * 3**2 * 11 * 89 * 353
    assert all(pow(generator, (ell - 1) // r, ell) != 1 for r in factors)
    expected = {89: [31, 57, 88, 14], 353: [69, 111, 98, 16]}
    for p, expected_logs in expected.items():
        w = pow(generator, (ell - 1) // p, ell)
        z = pow(generator, (ell - 1) // (q * p), ell)
        logs = {pow(w, k, ell): k for k in range(p)}
        observed = []
        for e in (1, 3, 5, 7):
            symbol, depth = residue_witness(q, p, e, 1, ell, z)
            assert depth == 0
            observed.append(logs[symbol])
        assert observed == expected_logs
        print(f"p={p}, witness logs {observed}, strict lengths [0, 0, 0, 0]")
    scalar = smoothed_scalar(11, 89, 7, 2)
    assert scalar == 7298 == 82 * 89
    print(f"Relaxed scalar at (89, 7) modulo 89 squared: {scalar}")


if __name__ == "__main__":
    main()
