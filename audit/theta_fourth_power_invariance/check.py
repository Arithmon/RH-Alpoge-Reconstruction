"""Finite exact controls in Z[i]. Python 3, standard library only."""
from itertools import product
from math import prod as intprod

ONE, I, ZERO = (1, 0), (0, 1), (0, 0)


def mul(x, y):
    a, b = x
    c, d = y
    return (a*c-b*d, a*d+b*c)


def times(xs):
    out = ONE
    for x in xs:
        out = mul(out, x)
    return out


def power(x, n):
    return times([x]*n)


def require(ok, label):
    if not ok:
        raise AssertionError(label)


def run():
    roots = [ONE, I, (-1, 0), (0, -1)]
    for j, x in enumerate(roots):
        require(power(I, j) == x, "unit powers")
        for k, y in enumerate(roots):
            require(mul(x, y) == roots[(j+k) % 4], "unit table")
    require(mul((1, 1), (1, 1)) == (0, 2), "Gaussian square")
    values = [ZERO, ONE, I, (-1, 0), (0, -1), (1, 1)]
    functions = list(product(values, repeat=2))
    quartets = list(product(range(2), repeat=4))

    def tensor(f, xs):
        return times(f[j] for j in xs)

    # Exhaustively discover the fourth-tensor fibres on a two-point domain.
    tables = {f: tuple(tensor(f, q) for q in quartets) for f in functions}
    equal = 0
    for f, g in product(functions, repeat=2):
        same = tables[f] == tables[g]
        orbit = any(g == tuple(mul(z, x) for x in f) for z in roots)
        require(same == orbit, "fourth tensor fibre")
        equal += int(same)

    f = (ONE, (1, 1))
    checked = 0
    for b in roots + [(1, 1), ZERO]:
        g = tuple(mul(b, x) for x in f)
        a = power(b, 4)
        require(all(tensor(g, q) == mul(a, tensor(f, q)) for q in quartets),
                "premise")
        for shape in [(0, 2), (2, 2), (1, 4), (2, 4), (4, 3)]:
            n = intprod(shape)
            for xs in product(range(2), repeat=n):
                # Compare the direct product with two independent partitions.
                expected = mul(power(a, n//4), tensor(f, xs))
                actual = tensor(g, xs)
                require(actual == expected,
                        f"scalar exponent {shape=} {a=} {actual=} {expected=}")
                for ys in (xs, xs[::2]+xs[1::2]):
                    grouped = times(mul(a, tensor(f, ys[k:k+4]))
                                    for k in range(0, n, 4))
                    require(grouped == expected, "partition")
                checked += 1

    for n in range(17):
        require((power(I, n) == ONE) == (n % 4 == 0), "sharpness")
    flat, h = (ONE, ONE), (ONE, I)
    mixed = (0, 0, 0, 1)
    require(tables[flat] != tables[h] and tensor(flat, mixed) == ONE
            and tensor(h, mixed) == I, "reject mixed premise")
    require(all(power(h[j], 4) == ONE for j in range(2))
            and tensor(h, (0, 0, 0, 1)) == I, "diagonal trap")
    require(times([I, ONE, ONE, ONE]) != ONE, "independent phases")
    require(power((1, 1), 8) == (16, 0) and power((1, 1), 4) == (-4, 0),
            "wrong exponent")
    null = (ZERO, ZERO)
    require(all(v == ZERO for v in tables[null])
            and tensor(null, mixed * 2) == ZERO, "nonempty zero tensor")

    # The second shape fails the universal criterion. The last is empty.
    for shape, expected in [((2, 2), ONE), ((2, 3), (-1, 0)),
                            ((1, 4), ONE), ((0, 2), ONE)]:
        rows, cols = shape
        require(times(times(I for _ in range(cols)) for _ in range(rows))
                == expected, "shape")
    steps = [(2, 1, 0), (4, 3, 1), (6, 5, 2), (10, 7, 3)]
    for k, t, j in steps:
        n, m = k + j*(t+1), k + (j+1)*(t+1)
        b, d = k//2, (t-1)//2
        q = (b+j*(d+1))*(b+(j+1)*(d+1))
        require(n*m == 4*q, "step quotient")
        z = tuple((i + r) % 2 for i in range(m) for r in range(n))
        g = tuple(mul((1, 1), x) for x in f)
        require(tensor(g, z) == mul(power((-4, 0), q), tensor(f, z)),
                "step scaling")
    print(f"PASS pairs={len(functions)**2} equal_tensors={equal} products={checked}")
    print("PASS sharpness, diagonal trap, independent phases, wrong exponent")
    print(f"PASS unit table, Gaussian square, zero tensor, shapes=4 steps={len(steps)}")


if __name__ == "__main__":
    run()
