# Exact controls

These are synthetic Hermitian lattices. No example is claimed to occur
as a Bessel word. [Python script](scripts/adelic_period_pilot.py) and
[stdout](result.txt) use CPython 3.14.4, exit 0, from the repository root.

~~~sh
python3 -I audit/adelic_period_filtration/scripts/adelic_period_pilot.py
~~~

## Split lattices over the rationals

On an orthogonal sum of integer lines of basis lengths $s_j$ the slopes
are $-2\log s_j$. Indeed, ordering by increasing length gives successive
semistable line quotients in decreasing slope order, combining ties.
For target lengths $t_i$, the least exponential of an all-threshold
allowance for a nonzero matrix is $\max_{b_{ij}\ne0}(t_i/s_j)^2$.
Each source jump tests its column, and these columns span every step.

* For $\operatorname{diag}(a,b)/q$, dividing the squared operator norm
  by $(\gcd(a,b)/q)^2$ gives the primitive squared operator norm.
  Each active primitive coefficient has absolute value at least one.
  The $80\cdot5^4\cdot5=250000$ cases include repeated representations.
  Lengths are powers of two with independent exponents from $-2$ to $2$.
  Zero corrected failures, 120960 strict underestimates before correction.
* For $uv^t/q$, Cauchy–Schwarz with equality on the metric dual direction
  gives $\sum_i(u_i t_i)^2\sum_j(v_j/s_j)^2/q^2$.
  The gcd of all products is $\gcd(u)\gcd(v)$ by prime valuations.
  After correction each active squared gap is bounded by its summand.
  Two vectors with both entries in $\{-2,-1,1,2\}$, four lengths in
  $\{1/2,1,2\}$ and $q\in\{1,3\}$ give $16^2\cdot3^4\cdot2=41472$
  cases, zero corrected failures.
* For $u=(2,-4)$, $v=(3,6)$, $q=5$, lengths $(1,2)$ and $(3,1)$,
  the two squared factors are $52,18$, giving corrected value $26$.
  In nine independent pairs of identity, shear and swap bases the
  program recomputes both factors with Gram matrices $S^tG_NS,T^tG_CT$,
  coordinates $T^{-1}u,v^tS$ and the new entry gcd.

## Mutations and span

With unit lengths $2/3$ gives $(4/9)(3/2)^2=1$. Charging only the
denominator gives the valid loose bound $4$. Reversing the finite sign
gives $16/81$ and dropping the doubling gives $2/3$, both below one.
The identity on $(1/3)\mathbb Z\to\mathbb Z$ has ambient norm one
and requires $9$ after exponentiation. Reversing the source shift gives
$1/9$. Each bad value fails at a source jump. The script also checks
four nonzero scalar changes and the zero guard.

For both length pairs $(1,2)$, $E_{11},E_{22}$ have height zero.
After extending the real embedding of $\mathbb Q$ to complex coordinates,
$\operatorname{diag}(1,i)=E_{11}+iE_{22}$ has no rational line of
definition up to scalar, since the ratio of the two entries is $i$.
For rational generator columns, rational elimination tests the real
and imaginary parts separately for entries in $\mathbb Q(i)$.
Coordinate 21 separates either off-diagonal mutation. At threshold
zero $E_{21}$ sends the high line to the low line, requiring a factor
four. Equality at four and the equal-length tie both pass.
Only zero belongs to the empty span.

## A class obstruction

Let $\omega=\sqrt{-5}$. The squarefree radicand is $3\bmod 4$, so
$O=\mathbb Z[\omega]$. For $b=[2,1+\omega]$ on standard free lattices,
$J=(2,1+\omega)$ is the kernel of reduction to $\mathbb F_2$ sending
$\omega$ to one. Indeed every like-parity pair is
$x+y\omega=2((x-y)/2)+y(1+\omega)$. Thus $\mathrm N J=2$.
A generator would solve $x^2+5y^2=2$. Nonzero $y$ gives at least
five and $y=0$ requires a square equal to two. This excludes every
generator independently of finite tests.

Both conjugate squared norms are $4+6=10$, so $H_{\mathrm{ad}}=\log 5$.
With no slack, an integral rescaling by $\lambda\in F^\times$ would
need $\lambda J=O$, impossible. With slack $\log 2$, $\lambda=1$
meets the bound exactly. This distinguishes the generic filtration
from existence of an integral representative at the same budget.
