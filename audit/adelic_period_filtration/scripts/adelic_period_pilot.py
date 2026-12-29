"""Exact finite regression models for the JustRH doubled-slope convention."""
from fractions import Fraction as Q
from itertools import product
from math import gcd


def require(ok, label):
    if not ok:
        raise AssertionError(label)


def corrected_height(arch, content):
    return arch / content**2


def diagonal_grid():
    # Norms of e_i are 2^s_i in N and 2^t_i in C.
    # Work with exp(height), so all comparisons are exact.
    size = arch_fail = 0
    for a, b in product(range(-4, 5), repeat=2):
        g = gcd(a, b)
        if g == 0:
            continue
        for s1, s2, t1, t2 in product(range(-2, 3), repeat=4):
            x, y = Q(2)**(t1-s1), Q(2)**(t2-s2)
            threshold = max(x*x if a else 0, y*y if b else 0)
            primitive = max((x*(a//g))**2, (y*(b//g))**2)
            for q in range(1, 6):
                arch = max((x*a/q)**2, (y*b/q)**2)
                adelic = corrected_height(arch, Q(g, q))
                require(adelic == primitive, 'content correction')
                require(adelic >= threshold, 'filtered rows')
                arch_fail += arch < threshold
                size += 1
    require((size, arch_fail) == (250000, 120960), 'grid counts')
    print(f'diagonal={size} corrected_failures=0 arch_only_underestimates={arch_fail}')


def rank_one_height(b, source=Q(1), target=Q(1)):
    # Ambient coefficient, unit ambient norms, fractional lattice generators.
    if not b:
        return None
    content = abs(b*source/target)
    return corrected_height(b**2, content)


def controls():
    r = Q(2, 3)
    require(rank_one_height(r) == 1, 'signed correction')
    require(r*r * 3**2 == 4, 'loss-only upper bound is looser')
    require(rank_one_height(Q(0)) is None, 'zero guard')
    for scale in (Q(-9, 4), Q(3, 2), Q(1, 7), Q(4)):
        require(rank_one_height(scale*r) == 1, 'fractional scaling')
    source = Q(1, 3)
    need = 1/source**2
    require(rank_one_height(Q(1), source) == need == 9, 'source shift')
    # A shift smaller than the gap fails at the source jump.
    for name, mutant, gap in [('finite_sign', r*r * r**2, 1),
                              ('single_factor', r*r / r, 1),
                              ('reversed_twist', source**2, need)]:
        require(mutant < gap, name + ' escaped')
        print(f'{name}: rejected {mutant} < {gap}')

    # Columns (2,0), (1,1) of the parity lattice. Norm obstruction
    # for all integers is proved in the note, not by enumeration.
    # Close the two generators under multiplication by omega.
    cols = ((2, 0), (1, 1), (0, 2), (-5, 1))
    require(gcd(*(x*v-y*u for (x, y), (u, v) in product(cols, repeat=2))) == 2,
            'index from maximal minors')
    require({(x+y) % 2 for x, y in product(range(2), repeat=2)} == {0, 1},
            'reduction onto F2')
    for x, y in product(range(-3, 4), repeat=2):
        if (x-y) % 2 == 0:
            require((-5*y-x) % 2 == 0, 'ideal stability')
    arch = Q(2**2 + 1**2 + 5)
    # d = 2 makes exp(2 log Norm(I) / d) equal to Norm(I).
    generic = arch/2
    require(generic == 5 and generic < arch == generic*2, 'quadratic endpoint')
    print('zero, scaling, signed loss, norm-two endpoint: PASS')


def basis_change():
    # Coordinates old = S * new. Transport both Gram matrices.
    def transpose(a):
        return tuple(zip(*a))

    def mul(a, b):
        return tuple(tuple(sum(x*y for x, y in zip(row, col))
                           for col in transpose(b)) for row in a)

    def inverse(a):
        (x, y), (z, w) = a
        d = Q(x*w-y*z)
        return ((w/d, -y/d), (-z/d, x/d))

    def gram(s, g):
        return mul(transpose(s), mul(g, s))

    def square(v, g):
        return mul(mul((v,), g), transpose((v,)))[0][0]

    unit = ((1, 0), (0, 1))
    shear = ((1, 2), (0, 1))
    swap = ((0, 1), (1, 0))
    gn, gc = ((1, 0), (0, 4)), ((9, 0), (0, 1))
    for s, t in product((unit, shear, swap), repeat=2):
        col = transpose(mul(inverse(t), ((2,), (-4,))))[0]
        row = mul(((3, 6),), s)[0]
        norm = square(col, gram(t, gc))*square(row, inverse(gram(s, gn)))/25
        g = gcd(*(int(x*y) for x in col for y in row))
        require(g == 6 and norm == Q(52*18, 25), 'transported outer product')
        require(norm/Q(g, 5)**2 == 26, 'basis invariance')
    print('unimodular_pairs=9 corrected_failures=0')


def rank_one_grid():
    # b = u v^t/q. Squared operator norm factors exactly in weighted bases.
    vectors = list(product((-2, -1, 1, 2), repeat=2))
    n = 0
    for s, t in product(product((Q(1, 2), Q(1), Q(2)), repeat=2), repeat=2):
        need = max((x/y)**2 for x in t for y in s)
        for u, v in product(vectors, repeat=2):
            col = sum((x*y)**2 for x, y in zip(u, t))
            row = sum((x/y)**2 for x, y in zip(v, s))
            g = gcd(*(a*b for a in u for b in v))
            for q in (1, 3):
                corrected = corrected_height(col*row/q**2, Q(g, q))
                require(corrected >= need, 'outer product filtration')
                require(corrected == col*row/(gcd(*u)*gcd(*v))**2, 'content')
                n += 1
    require(n == 41472, 'outer product count')
    print(f'non_diagonal_rank_one={n} corrected_failures=0')


def span_test():
    # Vectorization order 11,12,21,22. Complex span of rational vectors:
    # membership for Q(i) entries iff both components lie in the Q-span.
    def rank(rows):
        pivots = {}
        for row in rows:
            x = list(map(Q, row))
            for j in range(len(x)):
                if not x[j]:
                    continue
                if j not in pivots:
                    pivots[j] = [a/x[j] for a in x]
                    break
                x = [a-x[j]*b for a, b in zip(x, pivots[j])]
        return len(pivots)

    e11, e22, e21 = (1, 0, 0, 0), (0, 0, 0, 1), (0, 0, 1, 0)
    basis = [e11, e22]
    zero = (0,)*4

    def contains(columns, real, imag):
        return rank(columns + [real, imag]) == rank(columns)

    require(contains([], zero, zero) and not contains([], e11, zero), 'empty')
    require(contains(basis, e11, e22), 'diag(1,i)')
    require(rank([e11, e22]) == 2, 'no common rational line')
    for real, imag in ((e21, e22), (e11, e21)):
        require(not contains(basis, real, imag), 'off-diagonal obstruction')
        require(any(v[2] for v in (real, imag)) and all(v[2] == 0 for v in basis),
                'separating coordinate')

    # exp(slope) of each basis direction. Check inclusion at all source jumps.
    def filtered(matrix, slopes, cost):
        return all(not entry or slopes[k//2]*cost >= slopes[k%2]
                   for k, entry in enumerate(matrix))

    slopes = (Q(1), Q(1, 4))
    require(all(filtered(x, slopes, 1) for x in basis + [zero]), 'diagonal')
    require(not filtered(e21, slopes, 1), 'misplaced high direction')
    require(filtered(e21, slopes, 4) and filtered(e21, (1, 1), 1), 'ties')
    print('exact_span, empty, separation, jump equality: PASS')


if __name__ == '__main__':
    controls()
    basis_change()
    diagonal_grid()
    rank_one_grid()
    span_test()
