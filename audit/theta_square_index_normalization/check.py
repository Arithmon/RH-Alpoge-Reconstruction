"""Exact synthetic checks for the long manuscript, section 7. Python 3.9+."""
from collections import Counter
from fractions import Fraction
from itertools import permutations, product
from math import isqrt


def require(ok, label):
    if not ok:
        raise AssertionError(label)


def length(a, b):
    # L2 = pi^a L1, L2' = pi^b L1'. Index is measured in Hom_2.
    return sum(max(x-y, 0) for x in a for y in b)


def neg(a):
    return tuple(-x for x in a)


def split(a, b):
    return length(a, b) + length(neg(a), neg(b))


def overlap(a, b):
    return sum(min(abs(x), abs(y)) for x in a for y in b if x*y > 0)


def split_grid():
    total = strict = 0
    for r, s in ((2, 2), (2, 4), (2, 6)):
        for t in product(range(-2, 3), repeat=r+s):
            a, b = t[:r], t[r:]
            direct = split(a, b)
            require(direct == sum(abs(x-y) for x in a for y in b), "split")
            require(direct % 2 == 0, "odd index valuation")
            route = s*sum(map(abs, a)) + r*sum(map(abs, b))
            gap = overlap(a, b)
            require(route - direct == 2*gap, "corner defect")
            total += 1
            strict += gap > 0
    require((total, strict) == (406875, 377472), "grid regression")
    print(f"PASS split={total} strict={strict} equal={total-strict}")


def inverse_valuation(exponent, e):
    require(exponent % 2 == 0, "odd valuation")
    return -e * (exponent // 2)


def inert_distance(start, end, f):
    # Compute in the second Hom lattice by intersecting entry ideals.
    def entries(pair):
        a, b = pair
        return [y-x for x in a for y in b]

    return f * sum(max(u, v) - v for u, v in zip(entries(start), entries(end)))


def inert_grid():
    count = 0
    for r, s in ((2, 2), (2, 4), (4, 4)):
        for t in product(range(4), repeat=(r+s)//2):
            a = t[:r//2] + neg(t[:r//2])
            b = t[r//2:] + neg(t[r//2:])
            for f in (1, 2, 3):
                exponent = 2*f*length(a, b)
                require(exponent == f*sum(abs(x-y) for x in a for y in b),
                        "inert paired divisors")
                require(exponent % 2 == 0, "inert parity")
                z, w = (0,)*r, (0,)*s
                for start, end in (((z, w), (a, b)), ((a, b), (z, w))):
                    direct = inert_distance(start, end, f)
                    require(2 * direct == exponent, "inert distance")
                    for corner in ((a, w), (z, b)):
                        route = inert_distance(start, corner, f) + inert_distance(corner, end, f)
                        require(route - direct == f * overlap(a, b), "inert corner defect")
                    # p = unit * pi^2 in the coefficient field.
                    require(inverse_valuation(exponent, 2) == -2 * direct, "ramified valuation")
                count += 1
    require(count == 1008, "inert regression")
    print(f"PASS inert={count} forward and reverse, coefficient e=2")


def arbitrary_triples():
    # 35 planes of F_2^4. These model the index identity only.
    planes = {frozenset((0, x, y, x ^ y)) for x, y in permutations(range(1, 16), 2)}
    require(len(planes) == 35, "plane enumeration")
    total = nonsquare = 0
    for a, b, c in product(planes, repeat=3):
        ab, bc, ac = a & b, b & c, a & c
        t = ab & c
        sm = {x ^ y for x in ab for y in bc}
        factor = (len(b)//len(sm))*(len(ac)//len(t))
        nab, nbc, nac = (4//len(z) for z in (ab, bc, ac))
        require(nab*nbc == nac*factor, "three-index identity")
        require((factor == 1) == (sm == b and ac == t), "equality criterion")
        nonsquare += isqrt(factor)**2 != factor
        if all(isqrt(k)**2 == k for k in (nab, nbc, nac)):
            require(isqrt(factor)**2 == factor and
                    isqrt(nab)*isqrt(nbc) == isqrt(nac)*isqrt(factor),
                    "integer raw multiplier")
        total += 1
    require((total, nonsquare) == (42875, 20790), "plane regression")
    print(f"PASS arbitrary planes={total} nonsquare quotients={nonsquare}")
    lagrangian_triples(planes)


def lagrangian_triples(planes):
    # Index arithmetic only. Pair the low two bits with the high two bits.
    def orthogonal(x, y):
        return ((x & (y >> 2)) ^ (y & (x >> 2))) in (0, 3)

    def add(a, b):
        return {x ^ y for x in a for y in b}

    def coset(x, sub):
        return frozenset(x ^ y for y in sub)

    lag = [a for a in planes if all(orthogonal(x, y) for x in a for y in a)]
    require(len(lag) == 15, "Lagrangian enumeration")
    counts = Counter()
    for a, b, c in product(lag, repeat=3):
        ab, bc, ac = a & b, b & c, a & c
        nc, nb = c & add(a, b), b & add(a, c)
        dc, db = add(ac, bc), add(ab, bc)
        q = len(nc) // len(dc)
        graph = {(coset(z, dc), coset(y, db)) for z in nc for y in nb if z ^ y in a}
        require(len({x for x, _ in graph}) == q == len(graph) ==
                len({y for _, y in graph}) == len(nb) // len(db), "cyclic quotient bijection")
        u, v = len(b) // len(db), len(ac) // len(ac & b)
        require(len(b) == v * len(nb), "dual index")
        require(u == v * q, "reduced order")
        ij, jk, ik = (4 // len(x) for x in (ab, bc, ac))
        require(ij * jk == ik * v**2 * q, "reduced multiplier")
        square = all(isqrt(k)**2 == k for k in (ij, jk, ik))
        counts[square, q] += 1
        if square:
            m = Fraction(isqrt(ij) * isqrt(jk), isqrt(ik))
            require(isqrt(q)**2 == q and m == v * isqrt(q), "integral reduced root")
    require(counts == {(True, 1): 375, (True, 4): 480, (False, 1): 1350, (False, 2): 1170},
            "Lagrangian orders including nonsquare controls")
    square_count = counts[True, 1] + counts[True, 4]
    print(f"PASS Lagrangian triples={sum(counts.values())} square indices={square_count}"
          f" Q=1:{counts[True, 1]} Q=4:{counts[True, 4]} outside Q=2:{counts[False, 2]}")


def mixed_corner():
    vertices = tuple(product(range(3), repeat=2))

    def allowed(x, y, z):
        return any(len({x[i], y[i], z[i]}) <= 2 for i in (0, 1))

    count = 0
    for a, b, c in product(vertices, repeat=3):
        d = (a[0], b[1])
        require(allowed(a, b, d) and allowed(b, d, c) and allowed(a, d, c),
                "mixed corner")
        count += not allowed(a, b, c)
    require(count == 36, "unrestricted triples")
    print(f"PASS mixed corner triples={len(vertices)**3} beyond initial condition={count}")


def local_root(p, a, b):
    n = p ** split(a, b)
    h = isqrt(n)
    require(h*h == n, "split square")
    return h


def controls():
    a, b = (1, 0), (0, 0)
    require(length(a, a) == 1 and split(a, a) == 2, "missing conjugate")
    require(split((1, 0), (0,)) == 1, "odd target rank")
    require(split((0,), (1, 0)) == 1, "odd source rank")
    # At w the columns are (pi*e1, e2), at its conjugate (e1*/pi, e2*).
    # In the standard dual bases, products on the diagonal must be units.
    p = 3
    dual = (Fraction(1, p), 1)
    require(tuple(u*v for u, v in zip((p, 1), dual)) == (1, 1), "dual bases")
    require((length(a, b), length(neg(a), neg(b))) == (2, 0), "orientation")
    h = local_root(p, a, b)
    require(h*h == p**2 and Fraction(1, h) == Fraction(1, p), "denominator")
    require(inverse_valuation(split(a, b), 2) == -2, "ramified split cost")
    require(split((1, 1), (1, 1)) == 0, "common homothety")
    require(split((2, 0), (0,)) == 2, "odd rank can still give a square")
    print("PASS odd ranks, orientation, denominator, missing conjugate, homothety")

    def multiplier(ab, bc, ac):
        return Fraction(local_root(p, *ab) * local_root(p, *bc), local_root(p, *ac))

    require(multiplier((a, b), (neg(a), b), (b, b)) == p**2, "return")
    require(multiplier((a, b), (b, a), (a, a)) == p, "strict")
    require(multiplier((a, b), (b, neg(a)), (a, neg(a))) == 1, "distinct equality")
    print("PASS split p=3 n=9 inverse=1/3 return=9 strict=3 distinct equality=1")


if __name__ == "__main__":
    controls()
    mixed_corner()
    arbitrary_triples()
    inert_grid()
    split_grid()
