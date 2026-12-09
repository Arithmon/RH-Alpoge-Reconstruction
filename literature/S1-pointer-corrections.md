# Citation and pointer corrections for S1 rows

This note records corrected citations and page-level pointers for S1 rows of the ledger. It changes no status.

The pointers come from the AI page reads reported in [issue #41](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/41). Every theorem number, page number and statement given below was read again from the printed page (a page image, or the text layer of the same file) when this note was written. No person has checked them. The comparisons between the printed statements and the archive's statements are not made here. They are listed for each row as open.

## `PUB:BesselUniquenessReal`

The row cited Jiang, Sun and Zhu in Ann. of Math. 172 (2010). The paper is D. Jiang, B. Sun and C.-B. Zhu, *Uniqueness of Bessel models: the archimedean case*, Geom. Funct. Anal. 20 (2010) 690–709 ([journal](https://doi.org/10.1007/s00039-010-0077-4), [arXiv:0908.1728](https://arxiv.org/abs/0908.1728), whose pagination differs). Row `PCVB-C-16#2` already cites it this way.

- **Theorem A, p. 690.** Let $G$ be one of $`\mathrm{GL}_n(\mathbb R)`$, $`\mathrm{GL}_n(\mathbb C)`$, $`\mathrm U(p,q)`$, $`\mathrm O(p,q)`$, $`\mathrm O_n(\mathbb C)`$, let $`r\ge0`$ with $`n\ge2r+1`$, $`p\ge r`$, $`q\ge r+1`$, let $`S_r=N_{S_r}\rtimes G_0`$ be the $r$-th Bessel subgroup and $`\chi_{S_r}`$ a generic character of $`S_r`$. For irreducible representations $\pi$ of $G$ and $`\pi_0`$ of $`G_0`$, both in the class $\mathcal{FH}$, the space $`\operatorname{Hom}_{S_r}(\pi\widehat\otimes\pi_0,\chi_{S_r})`$ has dimension at most one.
- **The class $\mathcal{FH}$** (Fréchet, smooth, of moderate growth, admissible and $Z(\mathfrak g_{\mathbb C})$-finite) is recalled on p. 691. **Bessel subgroups:** §2.1, p. 692. **Generic characters:** §2.2, p. 693.

The row's second source is B. Sun and C.-B. Zhu, *Multiplicity one theorems: the Archimedean case*, Ann. of Math. 175 (2012) 23–44 ([journal](https://doi.org/10.4007/annals.2012.175.1.2)).

- **Theorem B, p. 24.** For $G$ one of the classical groups listed there and $G'$ the standard subgroup, with $V$ and $V'$ irreducible Casselman–Wallach representations of $G$ and $G'$, the space of $G'$-invariant continuous bilinear functionals on $V\times V'$ is at most one-dimensional.
- Jiang–Sun–Zhu, p. 691, say that for $r=0$ their Theorem A is this theorem. So the row's two sources are one theorem and its case $r=0$.

**Comparisons left open in this row.** The archive statement ([`BesselUniquenessReal`][bessel]) is about an irreducible unitary representation $\sigma$ of $\mathrm U(J)$, forms on its smooth vectors, and a finite-dimensional irreducible $\pi_0$. The source is about representations in the class $\mathcal{FH}$. Matching the two needs the comparison of these classes of representations, the identification of the archive's frame data with the Bessel subgroup and its generic character, and the sign of the hermitian form. None of these is settled by this note.

**Statuses to reconcile.** The Bessel bundle and its parts currently disagree:

| Row | Audit | Status | Source cell |
|---|---|---|---|
| `PCVB-C-16` | S1+S2 | `SOURCE_NOT_LOCATED` | see member PUB rows |
| `PCVB-C-16#1` | S1 | `SOURCE_NOT_LOCATED` | see member PUB rows |
| `PCVB-C-16#2` | S2 | `VERIFIED_DERIVED` | Jiang–Sun–Zhu, GAFA 20, Theorem A |
| `PUB:BesselUniquenessReal` | S1 | `SOURCE_NOT_LOCATED` | Jiang–Sun–Zhu; Sun–Zhu |

Section 2.8 of the [S2 verification report](audits/S2_Verification_Report.md) gives the comparison behind `PCVB-C-16#2`: it matches `IsFrame` with the $r$-th Bessel subgroup and uses three bridges (smooth vectors of an irreducible unitary representation lie in $\mathcal{FH}$; the finite-dimensional $\pi_0$ lies in $\mathcal{FH}$; $J\mapsto-J$ for the sign of the form). It records that the genericity definitions were matched at the level of the summary, with medium confidence. So all four rows point to the same theorem, and they differ in whether the comparison has been made: S2 made it with the bridges above, and the S1 rows had not opened the source. This note leaves all four statuses as they are.

## `PUB:DiscreteSeriesUpqUnique`

The source is Harish-Chandra, *Discrete series for semisimple Lie groups. II. Explicit determination of the characters*, Acta Math. 116 (1966) 1–111 ([open access, p. 96](https://projecteuclid.org/journals/acta-mathematica/volume-116/issue-none/Discrete-series-for-semisimple-Lie-groups-II--Explicit-determination/10.1007/BF02392813.pdf#page=96); the PDF page number equals the printed page number).

- **Theorem 16, §41, p. 96.** For any $\lambda\in L'$ there is a unique $\omega(\lambda)\in\mathcal E_d$ with $\Theta_{\omega(\lambda)}=(-1)^q\varepsilon(\lambda)\Theta_\lambda$. The map $\lambda\mapsto\omega(\lambda)$ of $L'$ into $\mathcal E_d$ is surjective, the formal degree is $d(\omega(\lambda))=c^{-1}[W_G]\,|\varpi(\lambda)|$, and $\omega(\lambda_1)=\omega(\lambda_2)$ if and only if $\lambda_1$ and $\lambda_2$ are conjugate under $W_G$.
- **Theorem 15, p. 94**, fixes the notation that Theorem 16 uses: for fixed $\lambda\in L'$ the characters $\Theta_\omega$, $\omega\in\mathcal E_d(\lambda)$, form a base of the space of tempered invariant distributions $\Theta$ with $z\Theta=\chi_\lambda(z)\Theta$, and the number of discrete classes with infinitesimal character $\chi_\lambda$ is $[\mathcal E_d(\lambda)]=[W(\lambda)][W_G]^{-1}$. The constant $c$ is defined on the same page. The discrete series $\mathcal E_d$ and the formal degree are defined in §37, p. 88.

The archive's condition `IsDS ε lam` identifies the representation by a $K$-type of highest weight $\lambda+\rho_n-\rho_c$ (see the row's normalization notes), not by its character. The printed characterization of $\pi_\lambda$ by its $K$-types is W. Schmid, *Some properties of square-integrable representations of semisimple Lie groups*, Ann. of Math. 102 (1975) 535–564 ([JSTOR](https://www.jstor.org/stable/1971043)).

- **Theorem (1.3), pp. 536–537.** Up to infinitesimal equivalence, $\pi_\lambda$ is the one and only irreducible representation of $G$ whose restriction to $K$ contains the irreducible $K$-module of highest weight $\lambda-\rho_c+\rho_n$ and contains no irreducible $K$-module with a highest weight of the form $\lambda-\rho_c+\rho_n-A$, with $A$ a non-empty sum of roots in $\Psi$.

**Comparisons left open in this row.** The archive statement ([`DiscreteSeriesUpqUnique`][upq]) says that two representations satisfying `IsDS ε lam` are unitarily equivalent. Matching it with the printed theorems needs the passage from `IsDS` to Harish-Chandra's parameter $\lambda$ (or to Schmid's two conditions), and from the semisimple groups of the sources to $\mathrm U(p,q)$. The row's normalization notes on the parameter, the lowest $K$-type and the Haar measure are unchanged.

## `PUB:DiscreteSeriesHermitianUnique`

The row cited "Harish-Chandra 1966 + transport between forms" with no location. Its published input is the same Theorem 16, p. 96. No separate printed statement for a general hermitian form was located.

**The dependence on the previous row is exact in the archive.** The statement ([`DiscreteSeriesHermitianUnique`][herm]) concerns a hermitian matrix $J$ written as $P^{\ast}J_\varepsilon P=P'^{\ast}J_\varepsilon P'$ with two invertible matrices, and two representations $\sigma$, $\sigma'$ of $\mathrm U(J_\varepsilon)$ satisfying `IsDS ε lam`. It asserts a unitary $U$ with $U\,\sigma'(P'gP'^{-1})=\sigma(PgP^{-1})\,U$ for all $g\in\mathrm U(J)$. The archive proves

`discreteSeriesHermitianUnique_iff : DiscreteSeriesHermitianUnique ↔ DiscreteSeriesUpqUnique`

at [line 59 of the same file][iff]. So this row needs no published theorem beyond the one for `PUB:DiscreteSeriesUpqUnique`, and it can follow that row once that comparison is settled.

**The transport between forms, written out.** By the ground rule of the S1 report a Lean proof does not discharge a citation, and the report names the archive's proofs as the place to extract a written proof. The following is the archive's argument in words. It was written by a model from the Lean proof and has not been reviewed by a person.

*Claim.* `DiscreteSeriesUpqUnique` implies `DiscreteSeriesHermitianUnique`. The converse is the case $J=J_\varepsilon$, $P=P'=1$.

*Proof.* Write $\mathrm U(J)=\{g: g^{\ast}Jg=J\}$.

1. If $g\in\mathrm U(J)$ then $PgP^{-1}\in\mathrm U(J_\varepsilon)$, because $(PgP^{-1})^{\ast}J_\varepsilon(PgP^{-1})=P^{-\ast}g^{\ast}(P^{\ast}J_\varepsilon P)gP^{-1}=P^{-\ast}g^{\ast}JgP^{-1}=P^{-\ast}JP^{-1}=J_\varepsilon$. The same holds for $P'$.
2. Put $k=PP'^{-1}$. Then $k\in\mathrm U(J_\varepsilon)$, because $k^{\ast}J_\varepsilon k=P'^{-\ast}(P^{\ast}J_\varepsilon P)P'^{-1}=P'^{-\ast}JP'^{-1}=J_\varepsilon$. Also $k\,(P'gP'^{-1})=PgP'^{-1}=(PgP^{-1})\,k$. (In the archive, `frame_mem`, line 28, and the identity `k3`.)
3. By `DiscreteSeriesUpqUnique` there is a unitary $U_0$ from the space of $\sigma'$ to the space of $\sigma$ with $U_0\,\sigma'(h)=\sigma(h)\,U_0$ for all $h\in\mathrm U(J_\varepsilon)$.
4. `IsDS` includes that $\sigma$ is multiplicative on $\mathrm U(J_\varepsilon)$, with $\sigma(1)=1$, and acts by isometries. So $\sigma(k)$ is a unitary operator, with inverse $\sigma(k^{-1})$.
5. Put $U=\sigma(k)\,U_0$. For $g\in\mathrm U(J)$, using steps 1 to 4,
   $U\,\sigma'(P'gP'^{-1})=\sigma(k)\,\sigma(P'gP'^{-1})\,U_0=\sigma(k\,P'gP'^{-1})\,U_0=\sigma(PgP^{-1}\,k)\,U_0=\sigma(PgP^{-1})\,U.$ ∎

The row's source cell still reads "transport between forms" and is left as it is.

[bessel]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/BesselFormsTrivialNeBot.lean#L136
[upq]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/PublishedTheorems/AutomorphicForms₂/DiscreteSeriesUpqUniqueOfClassification.lean#L10
[herm]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesHermitianUniqueOfClassification.lean#L13
[iff]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Development/AbelianVarietyTheory/PublishedTheorems/TwistedTraceFormula/DiscreteSeriesHermitianUniqueOfClassification.lean#L59
