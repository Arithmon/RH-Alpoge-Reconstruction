# Effective lattice indices in the twisted discriminant estimate

This note develops the signed splitting in [Lemma P](../../JustRH/docs/notes/Lemma_P_Twisted_Term_on_a_Matched_Frame.tex) in the normalization of JustRH §17. It uses the two sign and support examples from the [referee report](../../JustRH/docs/notes/Referee_Lemma_P.tex) and the local Smith and place-weight conventions of [PR #28](../period_integrality_cost/README.md). The proofs below use classical lattice identities. Their application concerns the twisted part of the target allowance $e_R$ on the prescribed family.

## Baseline and referee comments

Both remotes were fetched. Their main branches agreed at
`edc73c52be3c3a7a96307bb6075cfbc21ea97c8b`. This includes the merges
of [PR #22](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/22)
(`0458c26`), [PR #28](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/28)
(`a7f4b85`) and [PR #31](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/31)
(`adc292c`), plus the PDF rebuild in PR #32. The GitHub records at review time showed
[#16](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/16)
(source integrality), [#29](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/29)
(a rank-two ray class test in §17), [#30](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/30)
(mesh gaps), [#34](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/34)
(full-interval mean-slope budget), and [PR #33](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/33)
(introduction) open. These contributions concern other inputs. The closest existing estimate is the signed splitting in the proof of `prop:twisted-disc`. The additions here give its determinant formula, its conjugate-place relation and an allowance based on the actual local indices.

| Major comment | Already in JustRH §17 | Remaining comparison |
| --- | --- | --- |
| 1. Defect alone | The scalar allowance and the referee's rank-one example appear after `prop:twisted-disc`. | Bound the additional allowance uniformly on the same selected family. |
| 2. Sign | §17 defines $[A:A^\#]_w$ and records its sign for integral lattices. | The positive coefficient of the signed discriminant in the long manuscript agrees with this convention. Applying it still requires identifying the form and lattices. |
| 3. Global data | Each place has a global hermitian datum over $F$ and the datum may depend on the prescribed type. | Match the two conjugate localizations of each chosen datum with the corresponding type in the determinant inequality. |
| 4. Support | `hyp:twisted-base-side` puts theta-image indices and all finite terms outside the twisted support into $e_{\rm geo}$ and includes the referee's swap example. | Establish the non-twisted bounds for the selected realization. |
| 5. Rank | $D_0$ is the actual number of base rows and $\dim W_{j,w}=D_0$. The corollary assumes $d_j^0\le D_0$. | Identify these rows with the rank used in the determinant comparison. Under the dimension bound of `hyp:twisted-lattices`, the corollary's comparison gives $d_j^0=D_0$. |

The baseline also states nondegeneracy and adjoint stability separately, and proves that the orthogonal projection preserves the eigenspaces.

## The local pairing

Fix one global datum $(V,h,M,W)$ over a number field $F$, with hermitian form $h$ linear in its second argument and $h|_W$ nondegenerate. Let $\pi$ be the orthogonal projection to $W$. Write $P=\pi(M)$, $\Lambda=M\cap W$ and $c_w=\operatorname{length}_w(P/\Lambda)$. Both lattices span $W$. For $\Lambda$ this follows by clearing denominators of an $F$-basis of $W$ in $M$. Both are finitely generated torsion-free modules over the Dedekind ring $\mathcal O_F$, hence projective. Orthogonality gives $h(y,x)=h(\pi y,x)$ for $x\in W$. Thus $P^\#=M^\#\cap W$, by hermitian symmetry and stability of $\mathcal O_F$ under conjugation. Since $\pi$ fixes $W$, $\Lambda\subseteq P$ and signed-index additivity gives
$$
\operatorname{disc}_w(P)=c_w+[\Lambda:P^\#]_w.
$$

Put $W_w=W\otimes_F F_w$ and let $\bar w$ be the place conjugate to $w$. The involution transports $F_{\bar w}$ to $F_w$ and $\mathcal O_{\bar w}$ to $\mathcal O_w$. After this transport in the first factor, $h$ gives a perfect bilinear pairing between the transported $W_{\bar w}$ and $W_w$. At a fixed place the transport uses the induced local involution. At a split place it is an isomorphism between the two completions. Perfection follows by extending a nonsingular rational Gram matrix. The global dual, written with the variable in the second argument, is the ordinary module dual of the conjugate lattice under this pairing. Taking a dual of a finite projective module commutes with localization and completion. Consequently $(P^\#)_w$ is the inverse image of the integral dual of the transported $P_{\bar w}$.

Choose local bases $(x_j)$ of $\Lambda_w$ and $(y_i)$ of $P_{\bar w}$, and put $G_w=(h(y_i,x_j))_{i,j}$ in $F_w$. Then $G_w$ is square and nonsingular, and a column $z$ in the $x_j$ coordinates belongs to $(P^\#)_w$ exactly when $G_wz\in\mathcal O_w^r$, where $r=\dim W$. Let $a_{w,i}$ be the Smith valuations of $G_w$, obtained by multiplying by a sufficiently large power of a uniformizer, taking Smith form and subtracting the same clearing valuation from each entry's valuation in that form. Integral changes of either basis act by invertible matrices over $\mathcal O_w$ on the appropriate side, using conjugate transpose on the first side. The successive minimum valuations of minors give the partial sums of the Smith valuations, so the resulting integers are independent of these changes and of the clearing power. Rank zero uses the empty matrix with determinant one.

In Smith coordinates the local dual has coordinate ideals $\pi_w^{-a_{w,i}}\mathcal O_w$ and $\Lambda_w$ has coordinate ideals $\mathcal O_w$. Taking intersections coordinate by coordinate gives
$$
\begin{aligned}
\operatorname{length}_w(\Lambda/(\Lambda\cap P^\#))
 &=\sum_i(-a_{w,i})_+,\\
\operatorname{length}_w(P^\#/(\Lambda\cap P^\#))
 &=\sum_i(a_{w,i})_+,\\
\operatorname{disc}_w(P)
 &=c_w-v_w(\det G_w)
 =c_w-\sum_i a_{w,i}
 \le c_w+\sum_i(-a_{w,i})_+ .
\end{aligned}
$$
Here $u_+=\max(u,0)$. The signed index is $-v_w(\det G_w)$. Its positive part can be strictly smaller than $\sum_i(-a_{w,i})_+$.

There is also a rectangular pairing matrix. Use an $\mathcal O_{\bar w}$-basis of $M_{\bar w}$ for its rows and the same $x_j$ for its columns. Its map on $\Lambda_w$ takes values in $\operatorname{Hom}_{\mathcal O_w}(\overline{M_{\bar w}},F_w/\mathcal O_w)$, where the bar denotes transport to $w$. The kernel is $\Lambda_w\cap(P^\#)_w$ by orthogonality. The projection $M_{\bar w}\to P_{\bar w}$ is a surjection of free modules with free target and thus admits an integral section. In a basis of a section and a basis of its kernel, the matrix consists of $G_w$ and zero rows. It has full column rank, and its negative Smith valuations give the same image length. The square pairing supplies the ordinary determinant formula.

## Conjugate places

If $A\subseteq B$ are full lattices in $W$, take elementary divisors $\pi_{\bar w}^{b_i}$ of $A_{\bar w}\subseteq B_{\bar w}$. In the dual basis to the transported $B_{\bar w}$, $(A^\#)_w$ has coordinate ideals $\pi_w^{-b_i}\mathcal O_w$ and $(B^\#)_w$ has coordinate ideals $\mathcal O_w$. The two quotient lengths therefore satisfy
$$
\operatorname{length}_w(A^\#/B^\#)=\operatorname{length}_{\bar w}(B/A).
$$
Applying this to $\Lambda\subseteq P$ and inserting $\Lambda^\#$ in the signed index gives
$$
[\Lambda:P^\#]_w=\operatorname{disc}_w(\Lambda)+c_{\bar w},
\qquad
\operatorname{disc}_w(P)=\operatorname{disc}_w(\Lambda)+c_w+c_{\bar w}.
$$
For a single global lattice $A$, the pairing matrices of $A_{\bar w}$ with $A_w$ and of $A_w$ with $A_{\bar w}$ are transported conjugate transposes. Their determinant valuations agree, so $\operatorname{disc}_w(A)=\operatorname{disc}_{\bar w}(A)$. This allows asymmetric $c_w$. In a conjugation-stable sum for one global datum, $\ell_w=\ell_{\bar w}$ makes the two congruence sums equal by reindexing. On any other support the second sum reindexes to the conjugate support. With place-dependent data, $c_{\bar w}$ on the right is computed in the datum chosen at $w$. The identity with $\operatorname{disc}_w(\Lambda)$ rewrites the same remainder and contributes no additional charge.

## Normalized target allowance

In `hyp:twisted-frame`, $F$ is the coefficient field with complex conjugation and each $W_{j,w}$ has rank $D_0>0$. Use $\Lambda_{j,w}=\Pi^\circ_{j,w}$ and $P_{j,w}=\Pi_{j,w}$ from that hypothesis. For the Hecke comparison the two complementary spaces must be the spectral summands. Adjoint stability preserves $W^\perp$ once $W$ is stable. The orthogonal projection then commutes with the Hecke action and kills the complementary eigenspaces, as in `lem:twisted-adjoint`. Flatness preserves images and the kernel of $M\to V/W$ over the complete splitting DVR. The Hecke idempotents give the direct sum used in `lem:twisted-eigen`. If the splitting DVR has relative ramification index $e$, extension multiplies lengths by $e$ and $v(l)=ee_w$. This gives $c_{j,w}=e_w\eta_j(w)$ with the original component lattices and $H_j=\sum_{w\in S}\ell_we_w\eta_j(w)$.

Set
$$
\mathcal R_{\rm signed}=D_0^{-1}\sum_{j,w\in S}\ell_w[\Lambda_{j,w}:P^\#_{j,w}]_w,
\qquad
\mathcal R_{\rm eff}=D_0^{-1}\sum_{j,w\in S}\ell_w\sum_i(-a_{j,w,i})_+,
$$
where $1\le j\le m$. The normalized twisted sum is exactly $D_0^{-1}\sum_jH_j+\mathcal R_{\rm signed}$ and is at most $D_0^{-1}\sum_jH_j+\mathcal R_{\rm eff}$. If the scalar inclusion $a_\# M_{j,w}\subseteq M_{j,w}^\#$ holds, then $a_\#\Lambda_{j,w}\subseteq\Lambda_{j,w}\cap P^\#_{j,w}$, so the effective local length is at most $D_0v_w(a_\#)$. Since $\ell_w=f_w\log l/[F:\mathbb Q]$ and $\sum_{w\mid l}e_w f_w=[F:\mathbb Q]$, one has $\sum_{w\mid l}\ell_we_w=\log l$. The sum on the actual support is at most the sum over all places for the nonnegative $v_w(a_\#)$, giving $\mathcal R_{\rm eff}\le m\log a_\#$.

Keep the selected family and every other hypothesis of `cor:twisted-target`. By `thm:twisted-defect`, $H_j\le C''_\varepsilon d_j^0 yB_0$. Since $f=2n$ (§4), $mB_0=fm^2by$ is the second summand of $\mathcal B$ (§6), and the first is nonnegative. Now $d_j^0\le D_0$ and $mB_0\le\mathcal B$ give $D_0^{-1}\sum_j H_j\le C''_\varepsilon y\mathcal B$. Either $\mathcal R_{\rm eff}\le C_\varepsilon y\mathcal B$ or the weaker $\mathcal R_{\rm signed}\le C_\varepsilon y\mathcal B$ suffices (the latter is equivalent to the same bound on its positive part for $C_\varepsilon\ge0$). Apply the positive part to the whole twisted sum and add $e_{\rm geo}$ to obtain $0\le e_R\le e_{\rm geo}+(C_\varepsilon+C''_\varepsilon)y\mathcal B$. The scalar input $\log a_\#\le C_\varepsilon yB_0$ implies both alternatives. Clearing denominators is possible for any finite collection of these global lattices, but a uniform size bound is an arithmetic condition.

The factor $1/D_0$ is the one in `hyp:twisted-base-side`, which uses the signed discriminant in its determinant inequality. The conversion of an ordinary additive lattice index to a doubled mean-slope loss in PR #28 concerns $e_3$ and plays no role here. Section 15 uses the resulting $e_R$ once in the target inequality and requires its total allowance with the period height, frame, kernel and other errors. Section 18 still needs those bounds and its fixed budget margin on the same choices at the selected mesh points in arbitrarily large windows. For each fixed $\varepsilon$, the constants here are uniform in the mesh point and window. The covolume and height hypotheses, the finite correction $E_u$, the shift and the asymptotic exponent follow the existing statements. The uniform arithmetic allowance and the base-side comparison on the chosen family remain open.

## Exact examples

* For $M=\mathbb Z$ and $h(x,y)=xy/2$ with $W=V$, $P=\Lambda=M$ and $P^\#=2\mathbb Z$. The single Smith valuation at $2$ is $-1$, so $c_2=0$ and the signed remainder is $1$. For the referee's swap example, put $u=(1,1)$, $M=\mathbb Z^2$ with its standard form and $W=\mathbb Q u$. Projection gives $P=\tfrac12\mathbb Z u$, $\Lambda=P^\#=\mathbb Z u$ and $G_2=(1)$. The Gram entry on $\Lambda$ is $2$, giving $\operatorname{disc}_2(\Lambda)=-1$. Thus $\operatorname{disc}_2(P)=1$ by either identity. The two congruence terms in the second identity give $-1+1+1=1$. The lattice $\Lambda$ is saturated in $M$ and has index two in $P$.
* For $W=V$ and $M=\mathbb Z^r$, a diagonal form with entries $p^{-k},1,\ldots,1$ has least local scalar exponent $k$ and effective length $k$, compared with scalar length $rk$. For $p^{-k}I_r$, both lengths are $rk$. The identity matrix gives zero. The diagonal form $p^{-k},p^k,1,\ldots,1$ gives signed index zero and effective length $k$. Its dual is incomparable with $\Lambda$. The positive definite integral form with diagonal $p^k,1,\ldots,1$ has signed index $-k$ and effective length zero.
* Over $\mathbb Q(i)$ use $h(x,y)=\bar x y$, $W=V$, $p=5$ and $\mathfrak p_\pm=(2\pm i)$. For $M=\mathfrak p_+^a\mathfrak p_-^b$, the dual is $\bar M^{-1}=\mathfrak p_+^{-b}\mathfrak p_-^{-a}$. The signed index is $-a-b$ at both places. For $(a,b)=(2,-3)$ it is $1$, while a fictitious conjugation within the $+$ completion would give $-2a=-4$.
* For the standard form on $\mathbb Q(i)^2$, take $W=F(1,1)$ and $M=\mathcal O_F\oplus I$ with $I=\mathfrak p_+\mathfrak p_-^2$. Writing $u=(1,1)$, one has $P=\tfrac12\mathcal O_F u$, $\Lambda=Iu$, and $P^\#=\mathcal O_F u$. At the split pair, $c_+=1$, $c_-=2$, $\operatorname{disc}_{\pm}(\Lambda)=-3$ and $\operatorname{disc}_{\pm}(P)=0$. On $S=\{+\}$ the two congruence contributions in units of $\ell_+=\tfrac12\log 5$ are $1$ and $2$. Doubling the first would give $-1$ for the discriminant. If the chosen datum at $-$ uses $M=\mathcal O_F^2$ instead, its local congruence length at $-$ is zero, while the datum at $+$ still requires its conjugate length $2$.
* At the ramified prime of $\mathbb Q(i)$ above $2$, $v_w(1+i)=1$, $v_w(2)=2$, and the residue field has size $2$. For $W=V$ and the form $\operatorname{diag}(1/2,1)$ on $\mathcal O_F^2$, the Smith valuations are $(-2,0)$. The quotient has cardinality $2^2$. The rational-prime valuation of $1/2$ is $-1$, the normalized weight is $\tfrac12\log 2$, and the normalized effective allowance is $\tfrac12\log 2$ for $D_0=2$, compared with the scalar $\log 2$.
* Unimodular row and column changes of $\operatorname{diag}(1/4,4)$ preserve the two signed Smith valuations by the determinantal ideals argument. The image of the corresponding pairing modulo integrality has order four, also after appending a dependent row with integral coefficients. In dimension zero the determinant is one and both lengths vanish. In contrast, the line $\mathbb Q(1,1)$ for the form $\operatorname{diag}(1,-1)$ is isotropic. Its restriction is zero, there is no orthogonal projection along its orthogonal complement, and its dual with the restricted form is the entire line.
* For a synthetic auxiliary-lattice comparison over $\mathbb Q$, let $P=\Lambda=\mathbb Z$ and $D=2\mathbb Z$. The forms $h(x,y)=xy$ and $h(x,y)=xy/4$ give $P^\#=\mathbb Z$ and $P^\#=4\mathbb Z$, respectively. Both have $D\subseteq\Lambda\subseteq P$, but $[D:P^\#]_2$ is respectively $-1$ and $1$. These examples test the inference from the lattice chain alone.

## The original block

The comparison uses the [original archive](https://github.com/leanprover-community/riemann-hypothesis/tree/40e56bab026552e089d7afcfeff08d2defb9c005) at `40e56bab026552e089d7afcfeff08d2defb9c005`. Eighteen files used in the trace were checked byte for byte against the pinned Git objects. This is source inspection and conventional derivation. No Lean compilation or axiom audit was performed.

Under `BlockHyp`, `conj` is `IsConjAt v0`, `irr` is absolute irreducibility for the specified characters, and `ok` is `B.Ok s`. The latter supplies the good class data, compatible group action and positive forms used below. In `QuotientMetricDivisors/Statement.lean`, `IsConjAt` identifies the field star with complex conjugation at the distinguished embedding. The induced ring automorphism `cO` acts on ideals via `conjPl`, and `lw_conjPl` proves equality of the weights. This action may exchange finite places.

| Manuscript quantity | Pinned definition, hypotheses and supplier | Identification |
| --- | --- | --- |
| Local length, signed index and hermitian dual | [`StatementLat.lean`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/HermitianLattices/StatementLat.lean) defines `locLen` via `localization₂` at the ordinary prime complement, `lidx` by subtracting the two intersection lengths, and `jIdx` against the global `dual`. `dualBasic_mem_dual` gives the integral pairing condition in the second variable. `idx` and `jw` in `QuotientMetricDivisors/Statement.lean` specialize these definitions, the latter with `hform H`. | The signs and lengths agree for the same lattice and pairing. `dualAt` uses `locR` and `hcompl`, whose denominators avoid both conjugate primes. The theorem `locDual` compares the global dual with `dualAt` at that conjugation-stable localization. The ordinary length at one place uses `localization₂`. |
| $P$, $\Lambda$ and the induced form | [`RowLat.lean`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/Divisibility/RowLat.lean) defines `Tl = matLat lPr lvlNab`, `cutZ = cutLat fE nabLat`, and `HZ = zEᴴ HV zE`. Here `matLat` is image and `cutLat` is inverse image. The relations collected in `LvlCoords` are supplied individually by `lf_lvlE_lE`, `lf_l_proj`, `lf_lE_form`, `lf_cut_nab` and `lf_cut_del` in `LiftLatLemmas.lean` under `BlockHyp`. | The internal block realizes $P$ and $\Lambda$ for ambient `lvlNab` with form `lvlH` and embedding `lE`. Transport to the selected JustRH form and Hecke lattice is open. |
| $c_w=e_w\eta_j(w)$ | [`LiftLat.lean`](https://github.com/leanprover-community/riemann-hypothesis/blob/40e56bab026552e089d7afcfeff08d2defb9c005/src/Formalism/LocalToGlobal/Divisibility/LiftLat.lean) defines `etaW` as `locLen w Tl cutZ`. The class lattices are full and `cutZ ≤ Tl` by `lift_lattices`. `etaU = Col.lenUW w Tl cutZ` divides by `Col.eW`, the ramification index. `eta_units` and `etaJ_units` give the conversion, and `lf_eW_eq_ramw` identifies it with `ramw`. | The quotient and valuation units agree internally. The equality with particular Hecke congruence modules in the independent frame requires identifying the lattices and spectral projection. |
| $[\Lambda:P^\#]_w$ | `delZ = cutLat fE delLat` pulls back the auxiliary lattice, and `lf_cut_del` rewrites it as `cutLat lE lvlDel`. `JidxW = idx w cutZ delZ`. `JexpW = expW w cutZ delZ` is the least local ideal-power exponent, supplied by `exponent_weight_spectral`. The rational-prime exponent `JexpU` divides it by `Col.eW`. | `JidxLeExp` states the rank bound on `JidxW`. Its estimate also follows from `lf_exp_incl` and `exponent_index_local` with a valuation-one uniformizer. The quotient is $\mathrm{cutZ}/\mathrm{delZ}$ and the index is nonnegative by `lift_lattices`. The signed index to the actual dual is a different expression. |
| $\operatorname{disc}_w(P)$ | `jT = jw HZ w Tl` by definition. `local_bounds_from_exponent` applies `boundsIVAt_of` to `exponent_weight_spectral`. The proof uses `level_class_sum`, `bounds_fourth_class_fixed`, `bounds_fourth` and `ValuationLatticeDual`. | Internally this is the signed discriminant of the actual projected lattice. The theorem uses both $v_w(\mathrm{DG})$ and $v_w(s)$ in addition to the auxiliary exponent. |
| Base-side twisted term | `DefFam.side` exports `HT = HZ`, `XT = XQ` on the lifted block, and `Tl` at level `lvlA` with character $\psi^{-1}$. `DefFam.jw_le` applies the bound on that block. `biv_def` in `LinkDef.lean` uses `rankZ` to replace $d_Z$ by the actual base rank $D$ and keeps the $\mathrm{DG}$ and $s$ valuations in `etaYOf`. | The internal type and rank transports are explicit. Matching the JustRH shift, type, Hecke labels, projected lattice and normalized metric at both places of each conjugate pair remains open. |

The class and level normalizations yield more than the chain
$\mathrm{delZ}\subseteq\mathrm{cutZ}\subseteq\mathrm{Tl}$.
Put $A=\mathrm{lvlNab}$, $B=\mathrm{lvlDel}$, and write $E$ and $\mathrm{Pr}$ for
`lE` and `lPr`. The level Gram form `lvlH` is the restriction of `S.H`
divided by $|\ell.P|$. The class-sum formula in `level_class_sum` therefore has
weights $g_c=|\ell.P|\,\mathrm{wt}(c)$ in the denominators. The integer
$\mathrm{DG}=|\ell.P|\,\mathrm{DGam}$ is a multiple of all $g_c$, since
$\mathrm{DGam}$ is the least common multiple of the class weights.
`CSD.Good.del_dual` pairs $s\mathrm{Del}(c)$ integrally against
$\mathrm{Nab}(c)$. The proof `class_sum_dual_ge_fixed` multiplies each
level pairing term by $\mathrm{DG}\,s$, obtaining
$(\mathrm{DG}\,s) B\subseteq A^\#$ in the level form.
In the reverse direction, `level_dual_lattice_le` (via `lvlDualLe_of`)
supplies $s A^\#\subseteq B$ using the class hypotheses
`dual_le` and `del_stable`, the stable action, and the level projector.
Its proof uses the $|\ell.P|^{-1}$ in `lvlH` and the integral
$|\ell.P|$-multiple of that projector.

The archived theorem `projection_dual_lattice` gives
$\mathrm{Tl}^\#=\operatorname{cutLat}(E,A^\#)$ with form `HZ`.
Taking inverse images under $E$ in the two scaled inclusions gives
$$
(\mathrm{DG}\,s)\mathrm{delZ}\subseteq\mathrm{Tl}^\#,
\qquad s\mathrm{Tl}^\#\subseteq\mathrm{delZ}.
$$
By additivity the exact conventional identity is
$$
\mathrm{jT}=\mathrm{etaW}+\mathrm{JidxW}
            +[\mathrm{delZ}:\mathrm{Tl}^\#]_w.
$$
The last summand is bounded below by $-d_Zv_w(s)$ and above by
$d_Z(v_w(\mathrm{DG})+v_w(s))$. Indeed, each scaled containment bounds the
length in its direction by the rank times the corresponding valuation.
Also $(\mathrm{DG}\,s)\mathrm{delZ}\subseteq\mathrm{cutZ}\cap\mathrm{Tl}^\#$,
so the effective length for the block is at most
$\mathrm{JidxW}+d_Z(v_w(\mathrm{DG})+v_w(s))$.
Using the rank bound on `JidxW` recovers the original `BoundsIVAt` estimate
$$
\mathrm{jT}\le\mathrm{etaW}+d_Z\bigl(\mathrm{JexpW}+v_w(\mathrm{DG})+v_w(s)\bigr).
$$
Its proof uses the local containment after scaling
`cutZ` by an element of valuation `JexpW` and then by $\mathrm{DG}\,s$.

At a place where $s$ is a unit the actual dual is locally contained in
`delZ` and thus in `cutZ`. There the signed remainder equals the
effective length, and the auxiliary lattice equals the dual if
$\mathrm{DG}$ is a unit there as well. At places dividing $s$, the
reverse inclusion bounds the length of
$\mathrm{Tl}^\#/(\mathrm{cutZ}\cap\mathrm{Tl}^\#)$ by $d_Zv_w(s)$.
The trace gives these bounds and does not establish mixed signs or
cancellation on the selected theta family. The mixed-sign example above
concerns the abstract hermitian statement.

### The base-side determinant inequality

In [the long manuscript](../../manuscript/sec15_heights.tex), the proof
at `w3:W3:base` compares the archimedean determinant ratios for the row
and lift maps, uses the product formula and the finite-unit condition on
the twisted scalar, and obtains a finite term with a **positive**
coefficient. With $t=\mu(w)$ the summand before division by the base
rank $D$ is
$$
\ell_w\left(v_w(G_{t,w})+\sum_j\left(
 [M_j:\theta_{j,t}T_{j,t}]_w+
 [M_j:\theta_{j,t}T_{j,t}]_{\bar w}+
 \operatorname{disc}_w(T_{j,t})\right)\right).
$$
The second theta-image index uses the **same type** $t$ at $\bar w$.
The signed conventions follow from `IndefData.Iw` and `Aw`.
The inequality is an upper bound for $\operatorname{lcv}(R)$, and
$\mu(R^\vee)=\operatorname{lcv}(R)/D$ in this convention.
The two theta-image indices are separately accounted for. The coefficient
on the discriminant is $\ell_w/D$.

In the pin, `IndefRows.stepB` uses `StepBW`, supplied by `weak_form_b`.
The slope consumer `IndefSide.boundsMu` invokes `BoundsMu`;
`boundsMu` is supplied by `slope_bounds`, which uses
`divisor_bounds_chain_weak` and converts covolume to dual slope.
`IndefData.H0` requires $\mu(\bar w)=\mu(w)$ and identifies twisted
places with the non-base type. The formal support hypotheses concern
two sets $\mathrm{Tw}\subseteq\mathrm{Sy}$. Inside $\mathrm{Sy}\setminus\mathrm{Tw}$
the combined theta-image indices and discriminant vanish by
`IndefData.Untwisted`. Outside $\mathrm{Sy}\), `IndefSide.boundsMu`
combines that hypothesis with the Gram valuation hypothesis `hG0`.
On $\mathrm{Sy}$ the Gram term is bounded in $LG$ via
`LinkDef.bi_def` and `bLG_def`. The separate theta-image estimate and
the local bound for `jT` feed into the terms $E_{1,j}$, $E_{2,j}$ and
$E_3$, with the leading local term entering $\mathcal L$ in the long
manuscript's assembly. In JustRH the base-side hypothesis leaves
everything beyond the displayed twisted discriminants in the stated
target comparison, including the Gram and remaining finite terms.
The formal support conditions apply to the archived record. The
corresponding bounds on the selected JustRH realization are still needed. The [review guide](../../review/README.md) records the remaining row, form and index comparisons.

The [frameforms passage](../../manuscript/sec15_frameforms.tex) uses
the specified rational preimage of the adjoint range and a lift matrix
in the chosen bases. It records the Petersson, lowest-$K$-type and
finite-level adjoint normalizations, and the off-base sharp quotient
normalization $s^{-1}$ in both quadratic forms, with $s^{-1/2}$ in the
realization vectors. In the formal determinant statement `IsHermAt`
relates the rational Gram matrix to the Gram matrix of the **inverse**
complex frame at $v_0$. An identification of JustRH's frame therefore
requires the pairing in the specified coordinates, including the level
scalars. Equality of two projections as rational matrices would still
leave this metric check. The first missing interface is an isometry
with the correct type-specific lattices at $w$ and $\bar w$, for the
same rows, shift and theta maps used by the target metric.

A common rational space, form and subspace with compatible prescribed
local lattices, equal to a reference lattice outside finitely many
places, would allow global gluing by intersecting the local conditions.
One must prescribe both local lattices in a conjugate pair for the dual
comparison. The type-indexed formula already permits distinct global
frames for distinct types. No common global lattice across those types
is needed for the identity or for applying that formula.

## Verification

The exact controls run with `python3 audit/twisted_discriminant/check_examples.py`
and passed under Python 3.14.4. They compute Smith valuations from
minors, enumerate the rational pairing images modulo integrality, and
use integer division in \(\mathbb Z[i]\) at the split and ramified
primes. They illustrate strict improvement, equality and cancellation
for explicit lattices. A uniform estimate or numerical saving on the
selected theta family has yet to be established.

JustRH was built in separate clean scratch copies of the baseline
and revision. With `latexmk` unavailable, the manual sequence in
the [prior index audit](../period_integrality_cost/README.md) was used
in each copy.

```sh
pdflatex -halt-on-error -interaction=nonstopmode main.tex
bibtex main
pdflatex -halt-on-error -interaction=nonstopmode main.tex
pdflatex -halt-on-error -interaction=nonstopmode main.tex
pdfinfo main.pdf
```

The tools were pdfTeX 1.40.28 and BibTeX 0.99d (TeX Live
2025/Debian). The baseline produced 75 pages and the revision 76.
The 189 labels retained their numbers and anchors. Three page
fields changed (`sec:assembly`, `lem:assembly-spread` and
`thm:assembly-rh`). The 132 citation records agreed and the
`.bbl` files were byte-identical. Both builds had transient
reference, citation and rerun warnings, which cleared by the
third pass. The baseline also had a first-pass overfull box of
19.51974 pt. Both final pdfLaTeX and both BibTeX runs were warning-free.
Pages 69–71 of the revision were checked with `pdftotext -layout`.
The patch passed `git diff --check`.

Prepared with OpenAI Codex assistance. The verification consists of
conventional proofs, exact computations, source inspection and
manuscript builds. Independent model review and human specialist
review of this contribution remain pending.
