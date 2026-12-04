# The source-trace window bound as a Lean-checked companion corollary

Prepared with AI models; the mathematics has not been checked by a mathematician.

## What the remark says, and what this note adds

Remark `rem:source-trace` of JustRH Section 2 records that the released formal source contains a
window comparison which, at the character of conductor one, bounds the function `G` of
`eq:prime-sum`, and that the source statements give, for every `δ > 0` and every `Y_* > 1`, a
number `Y ≥ Y_*` with `G(x) ≤ x^{1/2+δ}` for `Y ≤ x ≤ Y^{3/2}`. The source does not state this
bound as a separate declaration. This note documents a companion corollary that derives it from
the source's declarations, and what was and was not checked.

Source revision: `leanprover-community/riemann-hypothesis` at
`40e56bab026552e089d7afcfeff08d2defb9c005`. Manuscript revision: `166a346`.

## The companion statement

As compiled (`JustRH.SourceTrace.source_trace_window_bound_all`):

```lean
theorem source_trace_window_bound_all :
    ∀ δ : ℝ, 0 < δ → ∀ Ystar : ℝ, 1 < Ystar →
      ∃ Y : ℝ, Ystar ≤ Y ∧
        ∀ x : ℝ, Y ≤ x → x ≤ Y ^ ((3 : ℝ) / 2) →
          Formalism.Gz x ≤ x ^ ((1 : ℝ) / 2 + δ)
```

It is derived in the same file from a first corollary, which carries the content:

```lean
theorem source_trace_window_bound :
    ∃ δ1 : ℝ, 0 < δ1 ∧ ∀ δ : ℝ, 0 < δ → δ < δ1 →
      ∀ Ystar : ℝ, ∃ Y : ℝ, Ystar ≤ Y ∧
        ∀ x : ℝ, Y ≤ x → x ≤ Y ^ ((3 : ℝ) / 2) →
          Formalism.Gz x ≤ x ^ ((1 : ℝ) / 2 + δ)
```

`Formalism.Gz` is the `G` of `eq:prime-sum` by definition: in the source,
`Sz x = Σ_{1 ≤ n ≤ ⌊x⌋} Λ(n)·(x/n − 1)` and `Gz x = Sz x − x·log x + (1 + γ)·x`
(`src/Formalism/StatementOC.lean`, lines 11–13).

In words: for every `δ > 0` and every `Y_* > 1` there is `Y ≥ Y_*` with `G(x) ≤ x^{1/2+δ}` for
`Y ≤ x ≤ Y^{3/2}`, which is the remark's display. The first corollary gives this for every `δ`
below a threshold `δ_1 > 0`; the second reaches larger `δ` because `x > 1` on the windows and
`x^s` increases with `s`.

## What it is composed from

1. **`JustRH.NativeFamily.exists_native_character_families_with_nine`** (companion; compiled, no
   hypotheses, standard axioms). It states that there are a slot, a link record and a hypothesis
   record with a selector such that, for every primitive Dirichlet character `ψ`, there is
   `ε_1 > 0` such that for every `0 < ε < ε_1` there are a family `Fm` built by the source's
   construction from the selected record and a threshold `x_1` with
   `(Level.cyc ψ).Gm x ≤ x ^ (1/2 + 9·ε)` for every `x ≥ x_1` in the family's window set
   `Fm.Win`. The family carries the source's nineteen-clause evidence record and its raw
   conditions. The corollary uses it at the character of conductor one.
2. **`JustRH.NativeFamily.window_nine_of_evidence`** (companion; compiled). From the evidence
   record of one family it gives the bound in item 1, by the source theorem
   `UpperTheory.Comparison₂.level_gm_le_on_family_scales`
   (`src/Development/AutomorphicArithmetic/PrimitiveCosets/LevelGmLeOnFamilyScales.lean`, from
   line 28) applied with the constants 2 and 0;
   the exponent is `2 + 0 + 7 = 9`.
3. **`window_points`** (companion; compiled). Membership of the family in the source's
   character-window class gives, for every `y`, some `Y ≥ y` with the whole window
   `[Y, Y^{3/2}]` inside `Fm.Win`.
4. **`gm_cyc_one`** (companion; compiled): at the character of conductor one,
   `(Level.cyc PChar.one).Gm x = Formalism.Gz x`. It rests on `kept_cyc_one`, that the level of
   the trivial character keeps only that character.
5. The family threshold is absorbed by taking `Y ≥ max(Y_*, x_1)`. Inside the proof `ε` is taken
   to be `δ/9` and `δ_1 = 9·ε_1`; the statement itself has exponent `1/2 + δ`.

A dependency graph extracted from the same environment contains a chain of references from the
source's `riemannHypothesis` to `level_gm_le_on_family_scales`, the comparison used in item 2; the
extraction did not finish, so the graph was not shown to be complete.

## Receipts

- Items 1 and 2: compiled on 4 December 2026 on a rented machine, with only the axioms `propext`,
  `Classical.choice` and `Quot.sound` reported for each theorem. Lean 4.33.1; Mathlib
  `0df444a360eaa60ab8c11dca51a86af692955474`. The run recorded at its start that the cache's source tree
  is the tree of `40e56bab` plus one wrapper file, `src/Challenge.lean`, which neither the source nor
  the companion files import (its identity receipt); the corollary's own receipt records the pin and the
  module count, not a separate tree hash.
- One proof repair was needed in the companion file that builds the families: a name inside a
  proof body was written out in full. The four theorem statements of that file are byte-identical
  before and after.
- The corollary's file (five theorems: `kept_cyc_one`, `gm_cyc_one`, `window_points`,
  `source_trace_window_bound`, `source_trace_window_bound_all`) compiled the same day with the
  same three axioms for each. Two earlier attempts at the proof of `kept_cyc_one` and one at the proof of
  `source_trace_window_bound_all` failed and were repaired without changing any statement.
- A kernel replay (`leanchecker`) passed for eighteen companion modules, including `SourceTrace` (the file of both corollaries) and the six companion files it imports: `NativeWindowNine`, `Concrete`, `Export`, `LiveProducer`, `RetainedCore` and `SelectedHyps`. The replay
  re-checks the companions' own declarations against the loaded source and does not re-check the
  source's own proofs.
- The companion files are attached beside this note, byte-identical to the compiled sources;
  their SHA-256 values match the compile receipts. Header comments such as "Compilation pending"
  were written before the files compiled.

  | File | SHA-256 |
  |---|---|
  | `NativeFamily/RetainedCore.lean` | `b1e626a37b83ada4a21c68ba1e7565b439d7051563262277d2402b2471b522d4` |
  | `NativeFamily/SelectedHyps.lean` | `7b1985846757c790151ede22866fc2c011511a1519d712c71e2947a0fd94c07a` |
  | `NativeFamily/LiveProducer.lean` | `4e57c9f876df5c3425b6a8f3301fb1271bb5dea217094ee3c580a75e8cc5560d` |
  | `NativeFamily/Export.lean` | `cb967ef4fca618ac773cc19a5c02aa2d71cbb1112e1bec4a16eca587f9fe151a` |
  | `NativeFamily/Concrete.lean` | `144bb8ea13da325956837fa1389bf73ee339e97c3241b57bc56be920ba5c0c00` |
  | `NativeFamily/NativeWindowNine.lean` | `6bc672e62b8cabe2d12948054bee7f7e40f58dc69dc4670311624b4b833ee2e5` |
  | `NativeFamily/SourceTrace.lean` | `f6004c9ac67366fc52ad19f567a920cef526878d9a5704753188a2b2b0f5fdef` |

The folder `receipts/` beside this note holds the compile, axiom, source-identity and
kernel-replay receipts referred to above.

## What this does not establish

1. **Checked against a community cache of the as-published source, not rebuilt.** The companion
   modules listed under Receipts were replayed with `leanchecker` (Lean 4.33.1, ordinary
   module mode). This re-runs Lean's kernel on every declaration that a companion module itself
   adds, against the environment of its imports. It does not re-check any imported declaration:
   the source's roughly 175,000 modules, Mathlib and Batteries were loaded from the community
   cache, and their proofs were not replayed. A full replay of the source (`leanchecker --fresh`)
   is estimated at ten hours or more and was not run. The replay uses Lean's own kernel, not an
   independently implemented one.
2. **Hypothesis-free only in the Lean sense.** The source proves its own formal versions of about
   150 published theorems, and supplies its three "open literature statements" from its own
   theorems. Two of those, Caraiani's local–global compatibility and the Galois representations
   of polarized pairs, are formalised as the same proposition `UpperTheory.One.M.Row`. The
   local-Langlands-type statement `RecTExists` is proved outright, with several laws restricted
   to a predicate `Good`, and with a placeholder value on supercuspidal representations outside
   that class. Nobody here has checked that these formal statements say what the
   literature says, and the corollary is exactly as strong as they are.
   A reading of those definitions in the source (by one AI model, checked by a second; not by a
   mathematician) gives the following. `Row` is one
   proposition taking no arguments, and both statements are filled with the same proof; it gives
   Galois representations for regular algebraic polarized cuspidal representations of GL over CM
   fields with only partial local–global compatibility away from `l`. `RecTExists` asks for less
   than the local Langlands correspondence in some respects: its map is not required to be
   bijective or to match epsilon factors, and several laws are required only on a class `Good`.
   The source's proof sends supercuspidal representations outside that class to one chosen
   placeholder class for each dimension, up to an unramified twist.
3. **Existential families.** For each small `ε` the windows come from a family chosen by the
   source's selector; nothing is uniform in `ε`. Corollary 2.5 asks for no more.
4. **Coefficient.** The source's comparison gives `Gm(x) ≤ x^{1/2+9ε}` on each constructed family;
   the corollary takes `ε = δ/9`, so its statement has the remark's form with `c = 1`.
5. **Not a certification of JustRH.** The corollary concerns the source's route. It says nothing
   about the paper's own argument or its open hypotheses.
6. **Model work.** Lean checked the statements as written. The person who posted this is not a
   mathematician and did not verify the mathematics.
