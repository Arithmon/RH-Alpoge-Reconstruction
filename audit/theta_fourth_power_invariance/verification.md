# Verification record · 19 December 2026

## Scope and pins

* Reconstruction at upstream/main `5a695b7518e8c81ba9a92c0bb457d55a9b291149`.
  The cited short and long §§7–8, long §11, route notes and kernel-law
  report have no intervening changes from the attachment's `1b8c150`.
  The current short PDF still calls the integrality input Hypothesis 8.3.
  I checked the open diffs [#48](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/48),
  [#49](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/49),
  [#51](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/51) and
  [#52](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/pull/52).
* [Source manifest](../../docs/SOURCE_MANIFEST.md) and
  [original tree](https://github.com/leanprover-community/riemann-hypothesis/tree/40e56bab026552e089d7afcfeff08d2defb9c005/src)
  at `40e56bab026552e089d7afcfeff08d2defb9c005`, source subtree
  `b41b516b1f7baee4d83ced235ecc71fd43c97695`.
  Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. All nine dependency
  checkouts matched the archive's Lake manifest.
* Lean 4.33.1, x86_64-unknown-linux-gnu, commit
  `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`, Release.
  Lake 5.0.0-src+819816b. Python 3.14.4.

The [source map](source_map.tsv) uses paths relative to the reconstruction
and the following abbreviations under the original archive's `src/`.
I verified the Git blobs of all 21 archive files cited there.

| Prefix | Directory |
|---|---|
| F | Formalism |
| G | F/SharpRestriction/GlobalSchurBounds/GeneralLinearActions |
| K | F/LocalToGlobal/KernelLattices |
| Q | F/LocalToGlobal/TorsionIntegrality/QuadraticSemicharacters |
| I | F/LocalToGlobal/InertKernelTheory |
| V | Development/AbelianVarietyTheory/Proofs/DivisorProofs |

The original-source search covered definitions and references to
`tens4 pow4 kernel4 IsThM thM tensPow thZero thMoved eNat kernels_integral_inert`
and `fnPow`. I followed product reindexings, even-rank vacuum constructions,
scalar and root uniqueness proofs, base changes and translated block products.
In particular the argument in `V/ThetaVacuumEqKappaPowMulBlockKernels.lean`
already uses the mixed equality once per block. The comparison here frees
the witness and reaches the family-dependent inert premise. No priority claim
is intended.

### Issue materials

Read [#43](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/43),
[the reply](https://github.com/jimjamzola/RH-Alpoge-Reconstruction/issues/43#issuecomment-7540630251)
and the three Markdown files in the
[attachment](https://github.com/user-attachments/files/36072647/hypothesis-8.3-backup.1.zip).
SHA-256 `a0c73a11e19dee61d25ff48866f14f074c042a18738eabc57e5c69866ee289a7`.
The listing contains two directory entries and these 13 files. No attachment
code was run.

```text
README.md
reference/independent-check-findings.md
reference/proofs-and-comparisons.md
reference/scripts/kernel_law_smallest_case.output.txt
reference/scripts/kernel_law_smallest_case.py
reference/scripts/manuscript_setting_checks.output.txt
reference/scripts/manuscript_setting_checks.py
reference/scripts/smallest_case_lemma_checks.output.txt
reference/scripts/smallest_case_lemma_checks.py
reference/scripts/translate_constants.output.txt
reference/scripts/translate_constants.py
reference/scripts/two_variable_kernel_check.output.txt
reference/scripts/two_variable_kernel_check.py
```

## Replay

From the reconstruction root, with the original Lean project checked out
at the revision above and its pinned Mathlib cache available, set `RH_LEAN`
to that project's root. Only the import closure of `LateralTheory` is needed.
On a cold project the module target below prepares it. Skip that command
if the module is already available.

```bash
audit_dir="$PWD/audit/theta_fourth_power_invariance"
python3 --version
python3 "$audit_dir/check.py"
git diff --check
cd "$RH_LEAN"
lean --version
lake build +Formalism.LocalToGlobal.KernelLattices.LateralTheory:olean
```

For this run only the pinned package dependencies were prebuilt. I populated an isolated
project with the original Lake files and the 295 verified source blobs
in this import closure. I compiled
each module in dependency order under `lake env`, with three workers and
this invocation per module (`p` is the module path with slashes).

```bash
mkdir -p "$(dirname ".lake/build/lib/lean/$p.olean")"
lean -j2 --tstack=400000 -DautoImplicit=false -DrelaxedAutoImplicit=false \
  -DmaxSynthPendingDepth=3 -Dpp.unicode.fun=true -DmaxHeartbeats=4000000 \
  -R src -o ".lake/build/lib/lean/$p.olean" "src/$p.lean"
```

The two audit commands use the project's own import path. The first
writes the local module there. Neither command modifies archive sources.

```bash
lake env lean -R "$audit_dir/lean" -o .lake/build/lib/lean/FourthTensor.olean \
  "$audit_dir/lean/FourthTensor.lean"
lake env lean -R "$audit_dir/lean" "$audit_dir/lean/NativeTheta.lean"
```

## Lean results

Both files exited 0 without diagnostics other than the requested axiom
reports. Before writing the specialization I inspected `#check` and `#print`
for the native products, choice predicate, operators and `IsComb`.
The original block formula, the separate existence theorems, `StatementInt`
and `KernelsIntegralInert` were read as source. The build stops at the
actual `IsComb` predicate imported by `LateralTheory`.

### FourthTensor.lean

```text
'FourthTensor.evaluate_tensor' depends on axioms: [propext, Classical.choice, Quot.sound]
'FourthTensor.independent' depends on axioms: [propext, Classical.choice, Quot.sound]
'FourthTensor.prod_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'FourthTensor.prod_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'FourthTensor.universal_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'FourthTensor.matrix_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'FourthTensor.step_size' depends on axioms: [propext]
```

### NativeTheta.lean

```text
'NativeTheta.mixed_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.tensPow_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.tensPow_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.witnesses' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.change_coefficient' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.native_paths' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.translate_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.inter_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.paths_scale' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.chosen' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.paths_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.isComb_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'NativeTheta.isComb_witness' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Finite controls

[Actual output](result.txt) includes the original pilot counts. The
extension checks the cyclic multiplication table independently of the
power routine, the Gaussian square, zero, four shapes and four steps.
These finite tests are separate from the universal proofs.

I ran this mutation on a temporary copy. It caps the multiplier at one
quartic factor for every nonempty product.

```bash
mutant=$(mktemp --suffix=.py)
sed 's/power(a, n\/\/4)/power(a, min(n\/\/4, 1))/' "$audit_dir/check.py" > "$mutant"
python3 "$mutant"
```

Exit status 1, with the intended failure on eight entries.

```text
AssertionError: scalar exponent shape=(2, 4) a=(-4, 0) actual=(16, 0) expected=(-4, 0)
```
