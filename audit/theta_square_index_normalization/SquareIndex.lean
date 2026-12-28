import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic.Ring

/-! Generic consequences only. No theta spaces or lattice data are imported. -/
namespace ThetaSquareIndex

/-- Split contribution before weighting by the residue degree. -/
theorem splitEven {X Y : Type*} [Fintype X] [Fintype Y]
    (a : X → ℤ) (b : Y → ℤ) (hx : Even (Fintype.card X)) (hy : Even (Fintype.card Y)) :
    Even (∑ i, ∑ j, |a i - b j|) := by
  have term (x y : ℤ) : |x - y| = x - y + 2 * max (y - x) 0 := by
    rw [abs_eq_max_neg]
    omega
  obtain ⟨r, hr⟩ := hx
  obtain ⟨s, hs⟩ := hy
  refine ⟨(s : ℤ) * (∑ i, a i) - (r : ℤ) * (∑ j, b j) +
    ∑ i, ∑ j, max (b j - a i) 0, ?_⟩
  simp only [term, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Finset.mul_sum, hr, hs, Nat.cast_add]
  ring

/-- The oriented excess per matrix entry at an inert place. -/
theorem cornerExcess (a b : ℤ) :
    max a 0 + max (-b) 0 - max (a - b) 0 =
      if 0 < a * b then min |a| |b| else 0 := by
  simp only [mul_pos_iff, abs_eq_max_neg]
  split <;> omega

/-- Apply after the three-index identity and the three square identities. -/
theorem rootDvd (ab bc ac u v : ℕ) (h : ab ^ 2 * bc ^ 2 = ac ^ 2 * (u * v)) :
    ac ∣ ab * bc := by
  apply (Nat.pow_dvd_pow_iff (by decide : (2 : ℕ) ≠ 0)).mp
  rw [mul_pow, h]
  exact dvd_mul_right _ _

/-- The order of the reduced quotient is a square once the raw multiplier is integral. -/
theorem reducedSquare (m v q : ℕ) (hv : 0 < v) (h : m ^ 2 = v ^ 2 * q) :
    v ∣ m ∧ q = (m / v) ^ 2 := by
  have hd : v ∣ m := (Nat.pow_dvd_pow_iff (by decide : (2 : ℕ) ≠ 0)).mp ⟨q, h⟩
  refine ⟨hd, Nat.mul_left_cancel (pow_pos hv 2) ?_⟩
  rw [← h, ← mul_pow, Nat.mul_div_cancel' hd]

def repeats {X : Type*} (a b c : X) : Prop := a = b ∨ b = c ∨ a = c

/-- The hypothesis models the printed, restricted path law on the whole product. -/
theorem compose {X Y : Type*} (F : X × Y → Type*) (I : ∀ a b, F a → F b)
    (triangle : ∀ a b c : X × Y, repeats a.1 b.1 c.1 ∨ repeats a.2 b.2 c.2 →
      ∀ x : F a, I b c (I a b x) = I a c x)
    (a b c : X × Y) (x : F a) : I b c (I a b x) = I a c x := by
  let d := (a.1, b.2)
  calc
    _ = I d c (I b d (I a b x)) := (triangle b d c (.inr (.inl rfl)) _).symm
    _ = I d c (I a d x) := congrArg (I d c) (triangle a b d (.inl (.inr (.inr rfl))) x)
    _ = I a c x := triangle a d c (.inl (.inl rfl)) x

#print axioms splitEven
#print axioms cornerExcess
#print axioms rootDvd
#print axioms reducedSquare
#print axioms compose

end ThetaSquareIndex
