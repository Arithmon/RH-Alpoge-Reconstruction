import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.Algebra.BigOperators.Field

/-! The finite part of the level comparison. X models K/K' as a G-set,
where G is the coarse stabilizer. No group law on X is required. -/

namespace TerminalPeriod

open MulAction
open scoped Classical

variable (G X : Type*) [Group G] [MulAction G X] [Fintype G] [Fintype X]
variable {k : Type*} [Field k] [CharZero k]

/-- Fine class values may vary from orbit to orbit in the same fibre. -/
theorem weightedFiber (f : orbitRel.Quotient G X → k) :
    ∑ o : orbitRel.Quotient G X, f o / (Fintype.card (stabilizer G o.out) : k) =
      (∑ x : X, f (Quotient.mk (orbitRel G X) x)) / (Fintype.card G : k) := by
  let e := selfEquivSigmaOrbits G X
  have hs : (∑ x : X, f (Quotient.mk (orbitRel G X) x)) =
      ∑ o : orbitRel.Quotient G X, ∑ _ : orbit G o.out, f o :=
    (e.sum_comp (fun p => f p.1)).trans (Fintype.sum_sigma _)
  rw [hs, Finset.sum_div]
  refine Finset.sum_congr rfl fun o _ => ?_
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    ← card_orbit_mul_card_stabilizer_eq_card_group G o.out, Nat.cast_mul]
  have ho : Nonempty (orbit G o.out) := ⟨o.out, mem_orbit_self _⟩
  have hn : (Fintype.card (orbit G o.out) : k) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  rw [mul_div_mul_left _ _ hn]

/-- With the fine volume v / |X|, a constant integrand has unchanged mass. -/
theorem haarMass [Nonempty X] (v : k) :
    ∑ o : orbitRel.Quotient G X,
        (v / Fintype.card X) / (Fintype.card (stabilizer G o.out) : k) =
      v / Fintype.card G := by
  rw [weightedFiber G X (fun _ => v / Fintype.card X), Finset.sum_const,
    Finset.card_univ, nsmul_eq_mul, mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)]

#print axioms weightedFiber
#print axioms haarMass

end TerminalPeriod
