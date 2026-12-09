# Exact controls

Run from the reconstruction checkout with Python 3.10 or later.

```sh
python3 -B audit/period_map_correspondence/negative_controls/check.py
```

The tests use rational generators in the rank-one localization $\mathbb Z_{(3)}$. For archimedean checks the numbers are exact ratios of squared norms or coefficients of $\log 4$. The receipt [result.txt](result.txt) records expected and observed values for Python 3.14.4, exit 0. `LocalComparison` specializes the actual four premises of the local theorem (source, row, exponent, native image) to rank one, with outputs checked by recomputing the pairing on its printed generators. Each fixture supplies its own expected integrality value. A separate check verifies that a satisfied certificate implies integrality. Assertions in these fixtures concern the model data.

| Premise | Positive witness | Isolated mutation | Expected and observed |
| --- | --- | --- | --- |
| Composite normalization | Identity tested on the nonzero pair $(1,1)$. | Multiply the identity by $1/p$, or by $-1$. | $1/p$ has valuation $-1$ and fails integrality although rank and rational image agree. The sign passes the squared-norm test and changes the evaluation from $1$ to $-1$. |
| Source floor | $a=b=0$ with equal base lattices. | Raise $a$ to $1$. | The combined bound fails and the printed generator evaluates to $1/3$. Unequal exponents $1/6,5/6$ give the same floor. The floor of $-1/3$ is $-1$. |
| Sufficiency of the certificate | With $B(x)=3x$ and all lattice and certificate exponents zero, the printed generator has image $3$. | Raise only $a$ to $1$, so $a+s+t\le b$ fails. | The printed generator $1/3$ has image $1$. The certificate fails and integrality still holds. |
| Target dual | The line lattice and its dual both have exponent $0$. | Enlarge the line lattice by $3^{-1}$. | Its dual becomes $3A$ and the pairing fails on the new line generator. A separate witness with shrunk source and enlarged row passes their joint test. Raising its source floor by one gives $1/3$. |
| Type branch allowance | $e_w=2$, native half Fock degree $9/2$, printed $3/2$, common stabilizer valuation $1$ and degree $4$, native allowance $1/2$, printed $3/4$. | Lower only the printed allowance to $0$. | The native floor is $-11$ and the printed witness floor is $-12$; the pairing is $3$. The mutation gives printed floor $-10$ and pairing $1/3$. This checks the signed type formula with unequal cancelling degrees. |
| Auxiliary orientation | Native and print both count correction 2 on the active half. | Move only the printed generator to the opposite half. | Active-place floor changes from $-2$ to $0$, so valuation of the same evaluation drops from $0$ to $-2$. |
| Metrics and dual | Both norms scale by $2$. For a row-squared-norm factor $4$, the slope and height compensate. | Change only the target norm by $2$, or reverse the dual factor. | The squared-norm ratio changes from $1$ to $4$. The compensation changes from $1$ to $16$ with the wrong dual factor. |
| Normalization and conjugation | For $x\mapsto2x$, squared norm $4$. Two conjugate frames give the same $4$. | Use norm $2$ unsquared, or alter one conjugate value to $16$. | Unsquared would give $\log 2$. The conjugate pair's squared geometric mean changes from $16$ to $64$. Mixed signature gives coefficient $2/3$ of $\log 4$, versus $1/2$ with equal place weights. That fixture lies outside `tcLL`. |
| Same word and common budget | $B_0=1,B_1=2$, $h_0=0,h_1=\log4$, with same indices. | Cross the maps while keeping the bounds indexed, or cap the example envelope at the smaller word. | Word 0 fails on the crossed map. Compensated examples $1,3$ in units of $\log4$ require maximum $3$, so cap $1$ fails. |
| Zero case | The zero map is integral and the guard applies. | Evaluate the logarithm's positive-input test before the guard. | Zero is outside the logarithm's domain. |
| Native producer | Identity makes the separate native-image obligation true. | Keep the three lattice/exponent checks true and suppress the native-image test for coefficient $1/3$. | The missing fourth obligation is false and the printed evaluation is $1/3$. The fixture models the use of `OneMapIntoCC` as a premise of the new paper theorem. |

No Lean declaration or cache is required to run these controls.
