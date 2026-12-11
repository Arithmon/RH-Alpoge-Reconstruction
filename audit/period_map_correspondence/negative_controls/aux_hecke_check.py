"""Exact rank-two Z_(3) controls for the auxiliary-prime Hecke lattice comparison.

Synthetic fixtures only; kept strictly separate from evidence about the selected family.
"""

from fractions import Fraction
from math import floor

P_PRIME = 3

Mat2 = tuple[tuple[Fraction, Fraction], tuple[Fraction, Fraction]]


def val_p(x: Fraction) -> int:
    if x == 0:
        raise ValueError("zero has infinite valuation")
    num, den = abs(x.numerator), x.denominator
    v = 0
    while num % P_PRIME == 0:
        num //= P_PRIME
        v += 1
    while den % P_PRIME == 0:
        den //= P_PRIME
        v -= 1
    return v


def is_local_int(x: Fraction) -> bool:
    return x == 0 or val_p(x) >= 0


def mat_mul(a: Mat2, b: Mat2) -> Mat2:
    return (
        (
            a[0][0] * b[0][0] + a[0][1] * b[1][0],
            a[0][0] * b[0][1] + a[0][1] * b[1][1],
        ),
        (
            a[1][0] * b[0][0] + a[1][1] * b[1][0],
            a[1][0] * b[0][1] + a[1][1] * b[1][1],
        ),
    )


def mat_scale(c: Fraction, a: Mat2) -> Mat2:
    return (
        (c * a[0][0], c * a[0][1]),
        (c * a[1][0], c * a[1][1]),
    )


def mat_inv(a: Mat2) -> Mat2:
    det = a[0][0] * a[1][1] - a[0][1] * a[1][0]
    if det == 0:
        raise ValueError("singular matrix")
    return (
        (a[1][1] / det, -a[0][1] / det),
        (-a[1][0] / det, a[0][0] / det),
    )


def mat_int(a: Mat2) -> bool:
    return all(is_local_int(a[i][j]) for i in range(2) for j in range(2))


def min_entry_val(a: Mat2) -> int:
    vals = [val_p(a[i][j]) for i in range(2) for j in range(2) if a[i][j] != 0]
    if not vals:
        raise ValueError("zero matrix")
    return min(vals)


def diag_mat(d0: Fraction | int, d1: Fraction | int) -> Mat2:
    return (
        (Fraction(d0), Fraction(0)),
        (Fraction(0), Fraction(d1)),
    )


def colength_in_std(m: Mat2) -> int:
    """For an integral full-rank 2x2 matrix over Z_(3), colength = v_3(det M)."""
    if not mat_int(m):
        raise ValueError("matrix not integral")
    det = m[0][0] * m[1][1] - m[0][1] * m[1][0]
    return val_p(det)


def elem_divisors_in_std(m: Mat2) -> tuple[int, int]:
    """Sorted valuation list (e_0, e_1) of Smith normal form of an integral 2x2 matrix over Z_(3)."""
    if not mat_int(m):
        raise ValueError("matrix not integral")
    e0 = min_entry_val(m)
    col = colength_in_std(m)
    return (e0, col - e0)


def test_source_inclusion(p_mat: Mat2, n_mat: Mat2, a: int, b: int) -> tuple[bool, int, int, list[int]]:
    """Test whether p^(b-a) * P <= N over Z_(3) via entries of p^(b-a) * N^-1 * P.

    Returns (passes, r_min, least_s, failing_column_indices).
    """
    n_inv_p = mat_mul(mat_inv(n_mat), p_mat)
    r_min = min_entry_val(n_inv_p)
    least_s = -r_min
    rescaled = mat_scale(Fraction(P_PRIME) ** (b - a), n_inv_p)
    failing_cols = [
        j for j in range(2) if not all(is_local_int(rescaled[i][j]) for i in range(2))
    ]
    passes = mat_int(rescaled)
    assert passes == (b - a + r_min >= 0) == (least_s <= b - a) == (len(failing_cols) == 0)
    return passes, r_min, least_s, failing_cols


def check(name: str, expected: object, observed: object) -> None:
    if observed != expected:
        raise AssertionError(f"{name}: expected {expected!r}, observed {observed!r}")
    print(f"{name}: expected {expected!s}; observed {observed!s}")


def main() -> None:
    eye = diag_mat(1, 1)

    # 1. Positive controls
    check("positive equal lattices (P=N, a=b=0)", (True, 0, 0, []),
          test_source_inclusion(eye, eye, 0, 0))

    # Unimodular basis change U in GL_2(Z_(3)), det(U) = 1
    u_unimod: Mat2 = ((Fraction(1), Fraction(2)), (Fraction(1), Fraction(3)))
    p_base = diag_mat(1, 3)
    p_unimod = mat_mul(p_base, u_unimod)
    check("positive unimodular basis change (det U = 1, a=b=-2)", (True, 0, 0, []),
          test_source_inclusion(p_unimod, p_base, -2, -2))

    # Strict pre-rescaling inclusion with s < 0
    p_strict = diag_mat(9, 3)
    n_strict = diag_mat(3, 1)
    check("positive strict inclusion at a=b=0 (s=-1)", (True, 1, -1, []),
          test_source_inclusion(p_strict, n_strict, 0, 0))
    check("positive strict inclusion pays for b-a=-1", (True, 1, -1, []),
          test_source_inclusion(p_strict, n_strict, 0, -1))
    check("strict inclusion fails when b-a=-2", (False, 1, -1, [0, 1]),
          test_source_inclusion(p_strict, n_strict, 0, -2))

    # 2. Same colength, failed inclusion
    p_swap = diag_mat(3, 1)
    n_swap = diag_mat(1, 3)
    check("same colength in ambient Z_(3)^2", (1, 1),
          (colength_in_std(p_swap), colength_in_std(n_swap)))
    check("same elementary-divisor list in ambient Z_(3)^2", ((0, 1), (0, 1)),
          (elem_divisors_in_std(p_swap), elem_divisors_in_std(n_swap)))
    check("same colength failed inclusion (second generator witness)", (False, -1, 1, [1]),
          test_source_inclusion(p_swap, n_swap, 0, 0))

    # 3. Rescaling direction
    check("rescaling direction passes at equality (a=0, b=1)", (True, -1, 1, []),
          test_source_inclusion(p_swap, n_swap, 0, 1))
    check("rescaling direction reversed fails (a=1, b=0)", (False, -1, 1, [1]),
          test_source_inclusion(p_swap, n_swap, 1, 0))

    # 4. Asymmetric split-place orientation (theta_u vs conj(theta_u)) and inactive branch
    n_active = diag_mat(1, 3)
    n_inactive = eye
    # Aligned: w1 active on both (a=b=-2), w2 inactive on both (a=b=0)
    check("split orientation aligned (w1 active)", (True, 0, 0, []),
          test_source_inclusion(n_active, n_active, -2, -2))
    check("split orientation aligned (w2 inactive)", (True, 0, 0, []),
          test_source_inclusion(n_inactive, n_inactive, 0, 0))
    # Swapped printed orientation only: w1 gets a=0, b=-2; w2 gets a=-2, b=0
    check("split orientation swapped (w1 fails)", (False, 0, 0, [0, 1]),
          test_source_inclusion(n_active, n_active, 0, -2))
    check("split orientation swapped (w2 passes)", (True, 0, 0, []),
          test_source_inclusion(n_inactive, n_inactive, -2, 0))
    # Inactive branch negative controls
    check("inactive branch with positive printed floor fails (a=1, b=0)", (False, 0, 0, [0, 1]),
          test_source_inclusion(eye, eye, 1, 0))
    check("inactive branch with larger printed lattice fails", (False, -1, 1, [0]),
          test_source_inclusion(diag_mat(Fraction(1, 3), 1), eye, 0, 0))

    # 5. Noncommuting operator-order fixture
    op_a: Mat2 = ((Fraction(1), Fraction(1)), (Fraction(0), Fraction(3)))
    op_b: Mat2 = ((Fraction(3), Fraction(0)), (Fraction(1), Fraction(1)))
    ab = mat_mul(op_a, op_b)
    ba = mat_mul(op_b, op_a)
    check("noncommuting product equality check", False, ab == ba)
    check("noncommuting AB <= BA fails at a=b=0", (False, -2, 2, [0, 1]),
          test_source_inclusion(ab, ba, 0, 0))
    check("noncommuting BA <= AB fails at a=b=0", (False, -2, 2, [0, 1]),
          test_source_inclusion(ba, ab, 0, 0))

    # 6. Floor normalization with ramification index e_w = 2 (fractional real exponent)
    # e_w * z = 2 * (-3/4) = -3/2 -> floor(-3/2) = -2 (not truncation -1)
    ew = 2
    z_real = Fraction(-3, 4)
    check("ramified floor floor(2 * (-3/4)) = -2", -2, floor(ew * z_real))


if __name__ == "__main__":
    main()
