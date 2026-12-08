# Normalization ledger

## Field, valuations and duals

Use $\alpha:F\simeq K=D.what₂.LL$ as in the [finite-place proof](README.md#finite-place-transport). Its composition with `embLL` specifies the comparison at the distinguished embedding. All finite-place computations use the integer-valued valuation $v_w(\pi_w)=1$ and $e_w=v_w(p)$; a $p$-normalized real correction is multiplied by $e_w$ **before** flooring. The ideal has power $-\lfloor e_w z\rfloor$, so a larger floor opens the source lattice. Localize the rational line lattice before taking its integral dual using the finite-generation argument in the proof. The pairing takes values in the ordinary integer ring of the identified field. The dual for the metric comparison is the **linear** dual, even though its norm is Hermitian.

## Use of the archive averaging theorem

After the basis transports, for a word $u$ write $M_v$ for the matrix of $B^n_u=D.div.Bk\,u$ under $v.\mathrm{embedding}$, using the rational source basis $(D.div.Nu\,u).b$ and the dual of the rational line basis $D.div.RR.b$. Put $X_{N,v}=(D.div.Nu\,u).X(v)$, $X_{R,v}=D.div.RR.X(v)$ and $X_{C,v}=(X_{R,v}^{\,T})^{-1}$. The archive defines
$$
 q_v=\mathrm{opNormAt}_v(B^n_u)=\|X_{C,v}^{-1} M_v X_{N,v}\|_{2\to2},
 \qquad
 \mathrm{htMap}(B^n_u)=\frac{1}{n_{\rm Pl}}\sum_v\log(q_v^2).
$$
Here $n_{\rm Pl}=\#\mathrm{InfinitePlace}(K)$. The frames are invertible by the datum's `div_good` and the dual-frame definition. For $B^n_u\ne0$, some rational matrix entry is nonzero and remains nonzero under each embedding. Thus every $q_v>0$. The source's `opNormAt_pos_of` gives this same positivity with the coordinate frame hypotheses. The guard comes from clause 6 of `LinkDIV_at`, rather than a use of the unguarded predicate `HBound`. [Height definitions][hn] · [Dual frame][dual] · [Frame ties and positivity][tie] · [Guard][link]

At an embedding $\sigma:F\hookrightarrow\mathbb C$, use $v=\mathrm{InfinitePlace.mk}(\sigma\circ\alpha^{-1})$. For the nonchosen embedding over $v$, use the conjugates of the native frames and of the embedded matrix. The matrix of a rational map at the other embedding is the conjugate because its entries belong to $K$. Conjugation of the framing matrices preserves the Euclidean norms and takes every unit vector to a unit vector, so the framed matrix and its conjugate have the same norm. This supplies a native extension of the metrics to both embeddings. For the printed metrics it suffices to check equality of the source and row Gram matrices with these frames after transport. Checking at one member of a pair suffices if the other member's printed Gram matrices are the corresponding conjugates in the transported rational bases. That last relation is a premise about the printed metrics.

The existing archive theorem `Formalism.L2.DIV.meanEmb_eq_meanLog` applies with
$$
 \kappa(v)=q_v^2,\qquad g(\tau)=\log(q_{\mathrm{mk}(\tau)}^2).
$$
This choice of $\kappa$ is the argument of the averaging lemma. It is distinct from the scalar multiplying the §15 row form. Substitution gives $[K:\mathbb Q]^{-1}\sum_\tau g(\tau)=\mathrm{HN.htMap}(B^n_u)$ by the definitions of `meanLog` and `htMap`. The source instance `tcLL` supplies total complexity: `card_filter_mk_eq` gives two embeddings in each fiber and the identity $[K:\mathbb Q]=2n_{\rm Pl}$ used in that theorem. The isomorphism $\alpha$ induces a bijection on embeddings and preserves the degree, taking the identity to $F$. Under the isometries just specified, the printed summand is $g(\sigma\circ\alpha^{-1})$. This gives equality of the printed height with `HN.htMap` for this word. It instantiates the archive lemma at the datum and gives a Gram-matrix test for the conjugate embedding. The conditional averaging identity itself already appears in #38. [Archive averaging lemma][mean] · [Pinned Mathlib multiplicity][mathlib] · [Prior comparison][i38]

## One-sided comparison and the uniform budget

Keep the same rational map and bases. Let $\widehat X_{N,\sigma},\widehat X_{C,\sigma}$ be the printed frames expressed in those bases. Write $X_{N,\sigma}^n,X_{C,\sigma}^n$ for the chosen or conjugated native frames above. The printed framed matrix is the native framed matrix multiplied on the left by $\widehat X_{C,\sigma}^{-1}X_{C,\sigma}^n$ and on the right by $(X_{N,\sigma}^n)^{-1}\widehat X_{N,\sigma}$. Therefore it has norm at most $c_{u,\sigma}q_v$, for the product of the two comparison norms as $c_{u,\sigma}>0$, or for any sharper positive bound on this ratio. These frames encode the induced source form and the inverse of the true form on lines. In particular on an orthogonal nonzero type $z$, multiplying the row squared norm relative to the reference form by $\kappa^p_\sigma\prod_j\lambda^p_{jz\sigma}$ divides the dual squared norm by that factor. Even if the types and reference forms match, compare the ratios of these factors on the nonzero blocks. Identifying the type norms individually with native factors requires entries 31 and 33–34a. [JustRH types and dual norm][printheight]

At the same point set
$$
 \delta_u=2\,\mathbb E_\sigma\log c_{u,\sigma},\qquad
 U_u=D.div.h(u)+\delta_u .
$$
Under the comparison, $\operatorname{ht}^p(B_u)\le U_u$ for $B_u\ne0$, using the native guarded bound. The factor 2 comes from the squared operator norm and the average uses all embeddings, including both members of each pair. The comparison can be used without the printed factor-by-factor estimates if the printed budget below is proved directly. For proportional changes in both metrics, multiplying source and target *norms* by $a,b>0$ gives the exact difference $2\log(b/a)$ at that embedding.

The common scalar in §15 has an exact cancellation. Suppose the only metric change from native to print is multiplying the true row **squared** norm by $q_\sigma>0$ on every type, and keep the same target lattice. Then on the dual the norm changes by $q_\sigma^{-1/2}$, so the height decreases by $d=\mathbb E_\sigma\log q_\sigma$. The dual determinant norm in rank $D$ changes by $q_\sigma^{-D/2}$. In the doubled normalized slope this increases $\mu(C)$ by $d$, by minus the logarithm of the determinant norm, divided by rank and multiplied by two. Thus $\mu(C)+\operatorname{ht}(B_u)$ is invariant under this change, and the same cancellation holds for $\mu(C)+U_u$ using $\delta_u=-d$. This removes the need to identify the common scalar in this particular comparison of `eq:acct-height`, provided the target lattice and all other budget data match. If the transported target lattice also differs, its normalized determinant index must be included in the slope comparison. For example enlarging a rank-$D$ target lattice by finite index $I$ increases its doubled slope by $2\log I/(D[F:\mathbb Q])$ at unchanged metrics.

For the printed data with a fixed admissible error $e_4$, put $H_{\rm cap}=\mathcal L+H_\Omega-\mu(C)+e_4$. For any candidate $h_*$ and $h_u=h_*-A\log T_u$, `eq:acct-height` is exactly $h_*\le H_{\rm cap}$. If there is a nonzero word, let
$$
 M=\max_{\{u:B_u\ne0\}}\bigl(U_u+A\log T_u\bigr).
$$
Then $h_*=M$ is the smallest common offset certifying the entire guarded family from these envelopes. Indeed domination of $U_u$ is equivalent to $h_*\ge U_u+A\log T_u$ for each nonzero word. The least nonnegative error $e_4$ for this choice is $(\mu(C)+M-\mathcal L-H_\Omega)_+$. If all words are zero, there is no lower restriction on the offset from 13.1. Any common offset satisfying the upper inequality works for these two clauses; assumptions elsewhere in the manuscript can still require nonzero maps. Section 15 uses the maximum over **all** words of $t_u+A\log T_u$, with its specified bounds and allowances. For domination by that exact choice, check $M\le \max_v(t_v+A\log T_v)$. This is separate from checking $M\le H_{\rm cap}$ for the existence of an admissible offset. These are inequalities on the envelopes, so failure alone does not disprove the true height bound.

The native budget from clause 7 of `LinkDIV_at` is $\mu^n(C)+D.div.h(u)-L.Fo\le L.MAIN(u)+E^n(u)$ with the explicit family error in that clause. One direct sufficient comparison is, for each nonzero word,
$$
 L.MAIN(u)+E^n(u)+A\log T_u-H_\Omega
  +(\mu^p(C)-\mu^n(C))+(L.Fo-\mathcal L)+\delta_u\le e_4 .
$$
Adding the native inequality proves $M\le H_{\rm cap}$. The same $C$, $A$, $T_u$, $H_\Omega$ and signed correction must be used. The recorded native word-to-word spread only bounds differences. The printed spread estimate added by PR #40 is about $\log T_u$; it alone supplies neither this headroom nor uniform control of $\delta_u$. The actual printed allowance must still satisfy the window bound and the aggregate inequality with $e_1+e_2+e_3+e_4+e_5+A e_6+e_7$. The adjustment of $h_u$ also changes $\langle\mu(N)-h\rangle$ in the $e_3$ inequality unless its other terms are correspondingly adjusted. If one uses the printed proof of `thm:height-account` instead, `hyp:height-norms` supplies the kernel bounds, endpoint bound, nonzero type minimum and the signed target-slope estimate, with the displayed allowances. None of those inputs is discharged by averaging. [Accounting][account] · [Printed envelope and allowances][printheight] · [Native bounds][link]

The test for entry 35 is therefore a test at a fixed word, followed by one maximum on the same family. All computations in this ledger are paper arguments using the pinned source definitions. A zero operator has no printed logarithmic height.

[hn]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/HarderNarasimhan/StatementPl.lean#L19-L62
[dual]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/HarderNarasimhan/QuotRealize.lean#L15-L29
[tie]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/Divisibility/RecBridge.lean#L204-L225
[link]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/SharpRestriction/GlobalTheoremInputs.lean#L77-L95
[mean]: https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/Divisibility/RecBridge.lean#L101-L119
[mathlib]: https://github.com/leanprover-community/mathlib4/blob/0df444a360eaa60ab8c11dca51a86af692955474/Mathlib/NumberTheory/NumberField/InfinitePlace/Basic.lean
[i38]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/38
[printheight]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/1b8c1504c1a45a59e0f07b8a87a106ef532ab820/JustRH/sec15_heights.tex#L39-L140
[account]: https://github.com/jimjamzola/RH-Alpoge-Reconstruction/blob/1b8c1504c1a45a59e0f07b8a87a106ef532ab820/JustRH/sec3_accounting.tex#L36-L64
