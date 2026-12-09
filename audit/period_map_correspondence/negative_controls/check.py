"""Exact rank-one checks for the paper transport and normalization criteria."""

from dataclasses import dataclass, replace
from fractions import Fraction
from math import floor


P = 3


def power(exponent: int) -> Fraction:
    return Fraction(P) ** exponent


def valuation(value: Fraction) -> int:
    if value == 0:
        raise ValueError("the zero case is handled by membership")
    num, den = abs(value.numerator), value.denominator
    result = 0
    while num % P == 0:
        num //= P
        result += 1
    while den % P == 0:
        den //= P
        result -= 1
    return result


def integral(value: Fraction) -> bool:
    return value == 0 or valuation(value) >= 0


def check(name: str, expected: object, observed: object) -> None:
    if observed != expected:
        raise AssertionError(f"{name}: expected {expected!r}, observed {observed!r}")
    print(f"{name}: expected {expected!s}; observed {observed!s}")


@dataclass(frozen=True)
class LocalComparison:
    """Rank-one Z_(3) exponents for the lattices used in equation (1)."""

    source_print: int = 0
    source_native: int = 0
    row_print: int = 0
    row_native: int = 0
    a: int = 0
    b: int = 0
    s: int = 0
    t: int = 0
    coefficient: Fraction = Fraction(1)

    def obligations(self) -> tuple[bool, bool, bool, bool]:
        return (
            self.source_print + self.s >= self.source_native,
            self.row_print + self.t >= self.row_native,
            self.a + self.s + self.t <= self.b,
            integral(self.coefficient * power(self.source_native - self.b + self.row_native)),
        )

    def printed_value(self) -> Fraction:
        return self.coefficient * power(self.source_print - self.a + self.row_print)


def local_control(
    name: str,
    datum: LocalComparison,
    tests: tuple[bool, bool, bool, bool],
    value: Fraction,
    *,
    expected_integral: bool,
) -> None:
    obligations = datum.obligations()
    observed_value = datum.printed_value()
    observed_integral = integral(observed_value)
    check(name + " (source, row, exponent, native image)", tests, obligations)
    check(name + " (printed evaluation at generators)", value, observed_value)
    check(name + " (printed integral)", expected_integral, observed_integral)
    check(name + " (certificate implies integrality)", True, not all(obligations) or observed_integral)


def type_exponent(gain: int, fock_half: Fraction, v_den: int, allowance: Fraction, row_degree: int) -> Fraction:
    correction = -fock_half
    return gain + correction - (v_den + correction + allowance + row_degree)


def embed_average(places: tuple[tuple[int, int], ...]) -> Fraction:
    """The local height is log(4) times the integer in each pair."""
    return Fraction(
        sum(multiplicity * exponent for multiplicity, exponent in places),
        sum(multiplicity for multiplicity, _ in places),
    )


def guarded_bound(word: int, scales: tuple[Fraction, ...], squared_bounds: tuple[int, ...]) -> bool:
    scale = scales[word]
    return not scale or abs(scale) ** 2 <= squared_bounds[word]


def main() -> None:
    yes = (True, True, True, True)
    base = LocalComparison()
    local_control("identity", base, yes, Fraction(1), expected_integral=True)
    local_control("terminal scalar 1/p, same nonzero rational image", replace(base, coefficient=1 / power(1)),
                  (True, True, True, False), Fraction(1, 3), expected_integral=False)
    check("terminal normalization on (1,1)", 1, base.printed_value() / base.printed_value())
    check("terminal sign undetected by squared norm", 1, (-base.printed_value()) ** 2)
    check("terminal sign detected by evaluation", -1, -base.printed_value() / base.printed_value())

    local_control("raise source floor by one", replace(base, a=1), (True, True, False, True), Fraction(1, 3), expected_integral=False)
    divisible_map = replace(base, coefficient=power(1))
    local_control("divisible map with original source floor", divisible_map, yes, power(1), expected_integral=True)
    local_control("raise source floor with a divisible map", replace(divisible_map, a=1),
                  (True, True, False, True), Fraction(1), expected_integral=True)
    check("equal floors for unequal real exponents", (0, 0), (floor(Fraction(1, 6)), floor(Fraction(5, 6))))
    check("negative floor, not truncation", -1, floor(Fraction(-1, 3)))
    local_control("row enlargement makes dual smaller", replace(base, row_print=-1),
                  (True, False, True, True), Fraction(1, 3), expected_integral=False)
    check("row p^-1 gives dual p", 1, -valuation(power(-1)))
    compensated = replace(base, source_print=1, s=-1, row_print=-1, t=1)
    local_control("joint lattice certificate with neither equality", compensated, yes, Fraction(1), expected_integral=True)
    local_control("lose a unit of joint headroom", replace(compensated, a=1),
                  (True, True, False, True), Fraction(1, 3), expected_integral=False)

    native = type_exponent(0, Fraction(9, 2), 1, Fraction(1, 2), 4)
    printed = type_exponent(0, Fraction(3, 2), 1, Fraction(3, 4), 4)
    check("type branch cancels unequal Fock terms", (Fraction(-11, 2), Fraction(-23, 4)), (native, printed))
    check("type branch at ramification index two", (-11, -12), (floor(2 * native), floor(2 * printed)))
    local_control("type transfer with extra printed allowance",
                  replace(base, a=floor(2 * printed), b=floor(2 * native), coefficient=power(-11)),
                  yes, Fraction(3), expected_integral=True)
    reduced_allowance = type_exponent(0, Fraction(3, 2), 1, Fraction(0), 4)
    local_control("type allowance reversed",
                  replace(base, a=floor(2 * reduced_allowance), b=floor(2 * native), coefficient=power(-11)),
                  (True, True, False, True), Fraction(1, 3), expected_integral=False)

    # At the active half of a split auxiliary prime the native correction contributes two.
    # Swapping the printed generator to the other half removes that correction here.
    local_control("auxiliary generator on the active half",
                  replace(base, a=-2, b=-2, coefficient=power(-2)), yes, Fraction(1), expected_integral=True)
    local_control("auxiliary generator swapped to the other half",
                  replace(base, a=0, b=-2, coefficient=power(-2)),
                  (True, True, False, True), Fraction(1, 9), expected_integral=False)

    check("scale source and target equally, squared norm ratio", 1, (Fraction(2) / 2) ** 2)
    check("scale target only, squared norm ratio", 4, (Fraction(2) / 1) ** 2)
    # A row squared norm factor 4 gives dual height -log(4) and doubled dual slope +log(4).
    check("common row factor in height plus dual slope, ratio", 1, (1 / Fraction(4)) * 4)
    check("reverse dual metric factor, ratio", 16, 4 * 4)
    norm = abs(Fraction(2))
    check("square the operator norm of x -> 2x", 4, norm ** 2)
    check("unsquared norm changes the logarithm input", False, norm == norm ** 2)
    check("mixed signature coefficient of log(4)", Fraction(2, 3), embed_average(((1, 0), (2, 1))))
    check("wrong equal-place weights on mixed signature", Fraction(1, 2), embed_average(((1, 0), (1, 1))))
    representative_norm_sq = norm ** 2
    check("conjugate frames agree, square of geometric mean", 16, representative_norm_sq * norm ** 2)
    conjugate_norm_sq = (2 * norm) ** 2
    check("one conjugate frame altered, square of geometric mean", 64, representative_norm_sq * conjugate_norm_sq)

    maps = (Fraction(1), Fraction(2))
    bounds = (1, 4)
    check("same word height", (True, True), tuple(guarded_bound(u, maps, bounds) for u in range(len(maps))))
    check("word-0 allowance applied to word-1 map", False, guarded_bound(0, maps[::-1], bounds))
    check("zero map integral", True, integral(Fraction(0)))
    check("zero map guard bypasses log comparison", True, guarded_bound(0, (Fraction(0),), (0,)))
    check("unguarded log input at zero", False, (Fraction(0) ** 2 > 0))
    check("max over words of compensated envelopes (in log(4) units)", 3, max(0 + 1, 1 + 2))
    check("cap at the smaller word, instead of the maximum", False, 3 <= 1)

    # Removing proof of the native image enables an otherwise identical certificate
    # to be attempted on a coefficient of valuation -1. This is the fourth slot
    # of the actual rank-one interface, kept distinct from its predicate.
    bad = replace(base, coefficient=Fraction(1, 3))
    source, row, exponent, native_image = bad.obligations()
    check("producer mutation with same three comparisons", (True, True, True), (source, row, exponent))
    check("discarded native-image obligation", False, native_image)


if __name__ == "__main__":
    main()
