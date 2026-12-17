import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Finite step-function form of the full-interval comparison in JustRH §13.
The filtration and centered projector inequalities are inputs. -/

namespace FullInterval

open Real

private theorem solve {Z B d : ℝ} (hz : 0 ≤ Z) (hd : 0 ≤ d)
    (h : Z ≤ B + √(d * Z)) :
    Z ≤ ((√d + √(d + 4 * B)) / 2) ^ 2 := by
  rw [Real.sqrt_mul hd] at h
  have hs : (2 * √Z - √d) ^ 2 ≤ d + 4 * B := by
    nlinarith [Real.sq_sqrt hz, Real.sq_sqrt hd]
  have hroot := Real.le_sqrt_of_sq_le hs
  exact (Real.sqrt_le_iff.mp (show √Z ≤ (√d + √(d + 4 * B)) / 2 by linarith)).2

/-- Full-interval allowance as a function of interval length, integrated source
cap, Gram errors, retained fraction and upper spread. -/
noncomputable def allowance (L M v η a U : ℝ) : ℝ :=
  let B := (M + v * √(L * M)) / (1 - v)
  ((√(η * L) + √(η * L + 4 * B)) / 2) ^ 2 / a - U

/-- Partition the interval at the slope jumps. On cell i, w is its width,
p and z are the width times the source and frame deficit fractions.
The target input is the comparison after capping its slopes at s + U. -/
theorem meanBound {ι : Type*} [Fintype ι] (w p z : ι → ℝ)
    {M v η a U loss : ℝ} (hv : 0 ≤ v) (hv' : v < 1) (hη : 0 ≤ η) (ha : 0 < a)
    (hp : ∀ i, 0 ≤ p i) (hz : ∀ i, 0 ≤ z i) (hzw : ∀ i, z i ≤ w i)
    (hsource : ∑ i, p i ≤ M)
    (hframe : ∀ i, z i ≤ (p i + v * (√(w i) * √(p i))) / (1 - v) +
      √η * (√(z i) * √(w i - z i)))
    (htarget : a * (loss + U) ≤ ∑ i, z i) :
    loss ≤ allowance (∑ i, w i) M v η a U := by
  let L := ∑ i, w i
  unfold allowance
  let B := (M + v * √(L * M)) / (1 - v)
  have hw : ∀ i, 0 ≤ w i := fun i => (hz i).trans (hzw i)
  have hl : 0 ≤ L := Finset.sum_nonneg fun i _ => hw i
  have hd := sub_pos.mpr hv'
  let Z := ∑ i, z i
  have hZ : 0 ≤ Z := Finset.sum_nonneg fun i _ => hz i
  have h₁ : ∑ i, √(w i) * √(p i) ≤ √(L * M) := by
    rw [Real.sqrt_mul hl]
    exact (Real.sum_sqrt_mul_sqrt_le Finset.univ hw hp).trans
      (mul_le_mul_of_nonneg_left (sqrt_le_sqrt hsource) (sqrt_nonneg _))
  have h₂ : ∑ i, √(z i) * √(w i - z i) ≤ √Z * √L := by
    refine (Real.sum_sqrt_mul_sqrt_le Finset.univ hz
      (fun i => sub_nonneg.mpr (hzw i))).trans ?_
    exact mul_le_mul_of_nonneg_left (sqrt_le_sqrt
      (Finset.sum_le_sum fun i _ => sub_le_self _ (hz i))) (sqrt_nonneg _)
  have hsum : Z ≤ B + √(η * L * Z) := by
    refine (Finset.sum_le_sum (s := Finset.univ) (fun i _ => hframe i)).trans ?_
    simp only [div_eq_mul_inv, Finset.sum_add_distrib, ← Finset.sum_mul,
      ← Finset.mul_sum]
    rw [← div_eq_mul_inv,
      Real.sqrt_mul (mul_nonneg hη hl),
      Real.sqrt_mul hη]
    refine add_le_add (div_le_div_of_nonneg_right
      (add_le_add hsource (mul_le_mul_of_nonneg_left h₁ hv)) hd.le) ?_
    exact (mul_le_mul_of_nonneg_left h₂ (sqrt_nonneg _)).trans_eq (by ring)
  apply le_sub_iff_add_le.mpr
  apply (le_div_iff₀ ha).mpr
  rw [mul_comm]
  exact htarget.trans (solve hZ (mul_nonneg hη hl) hsum)

/-- Cumulative width below a threshold x and above a slope r. -/
def width (x r : ℝ) := max (x - r) 0

variable {ι : Type*} [Fintype ι]

/-- The contribution on one cell, averaged over slopes with masses m. -/
def cell (m r : ι → ℝ) (l h : ℝ) :=
  ∑ j, m j * (width h (r j) - width l (r j))

private theorem cellSum (m r : ι → ℝ) (x : ℕ → ℝ) (n : ℕ) :
    ∑ i : Fin n, cell m r (x i) (x (i.val + 1)) =
      ∑ j, m j * (width (x n) (r j) - width (x 0) (r j)) := by
  unfold cell
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  rw [← Finset.mul_sum]
  congr 1
  exact (Fin.sum_univ_eq_sum_range
    (fun k => width (x (k + 1)) (r j) - width (x k) (r j)) n).trans
      (Finset.sum_range_sub (fun k => width (x k) (r j)) n)

private theorem sourceCap (m r : ι → ℝ) (hm : ∀ j, 0 ≤ m j)
    (hone : ∑ j, m j = 1) {s U ℓ : ℝ} (hmean : ∑ j, m j * r j = s - ℓ)
    (hu : ∀ j, r j ≤ s + U) (x : ℕ → ℝ) (n : ℕ) (he : x n = s + U) :
    ∑ i : Fin n, cell m r (x i) (x (i.val + 1)) ≤ min (x n - x 0) (U + ℓ) := by
  rw [cellSum, he]
  apply le_min
  · calc
      _ ≤ ∑ j, m j * (s + U - x 0) := by
        apply Finset.sum_le_sum
        intro j _
        apply mul_le_mul_of_nonneg_left _ (hm j)
        unfold width
        rw [max_eq_left (sub_nonneg.mpr (hu j))]
        linarith [le_max_left (x 0 - r j) 0]
      _ = _ := by rw [← Finset.sum_mul, hone, one_mul]
  · calc
      _ ≤ ∑ j, m j * (s + U - r j) := by
        apply Finset.sum_le_sum
        intro j _
        apply mul_le_mul_of_nonneg_left _ (hm j)
        unfold width
        rw [max_eq_left (sub_nonneg.mpr (hu j))]
        exact sub_le_self _ (le_max_right _ _)
      _ = _ := by
        simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hone, hmean]
        ring

private theorem targetCap (m r : ι → ℝ) (hm : ∀ j, 0 ≤ m j)
    (hone : ∑ j, m j = 1) (x : ℕ → ℝ) (n : ℕ) (hl : ∀ j, x 0 ≤ r j) :
    x n - ∑ j, m j * r j ≤ ∑ i : Fin n, cell m r (x i) (x (i.val + 1)) := by
  rw [cellSum]
  calc
    _ = ∑ j, m j * (x n - r j) := by
      simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hone, one_mul]
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro j _
      apply mul_le_mul_of_nonneg_left _ (hm j)
      unfold width
      rw [max_eq_right (sub_nonpos.mpr (hl j)), sub_zero]
      exact le_max_left _ _

/-- Equation (13.7) for two finite weighted slope lists. Choose a partition x
containing every jump, and let z be the missed frame fraction times cell width.
The last two hypotheses are the scaled projector and filtration comparisons. -/
theorem fullInterval {κ : Type*} [Fintype κ] {s U ℓ v η a : ℝ}
    (m r : ι → ℝ) (b t : κ → ℝ) (n : ℕ) (x : ℕ → ℝ) (z : Fin n → ℝ)
    (hm : ∀ j, 0 ≤ m j) (hm₁ : ∑ j, m j = 1)
    (hb : ∀ j, 0 ≤ b j) (hb₁ : ∑ j, b j = 1)
    (hmean : ∑ j, m j * r j = s - ℓ) (hu : ∀ j, r j ≤ s + U)
    (hl : ∀ j, x 0 ≤ t j) (he : x n = s + U)
    (hv : 0 ≤ v) (hv' : v < 1) (hη : 0 ≤ η) (ha : 0 < a)
    (hz : ∀ i, 0 ≤ z i) (hzw : ∀ i, z i ≤ x (i.val + 1) - x i)
    (hframe : ∀ i : Fin n, let w := x (i.val + 1) - x i
                           let p := cell m r (x i) (x (i.val + 1))
                           z i ≤ (p + v * (√w * √p)) / (1 - v) +
                             √η * (√(z i) * √(w - z i)))
    (hfilter : ∀ i : Fin n, a * cell b t (x i) (x (i.val + 1)) ≤ z i) :
    let L := x n - x 0
    s - ∑ j, b j * t j ≤ allowance L (min L (U + ℓ)) v η a U := by
  let w := fun i : Fin n => x (i.val + 1) - x i
  let p := fun i : Fin n => cell m r (x i) (x (i.val + 1))
  have hp : ∀ i, 0 ≤ p i := by
    intro i
    have h := sub_nonneg.mp ((hz i).trans (hzw i))
    exact Finset.sum_nonneg fun j _ => mul_nonneg (hm j)
      (sub_nonneg.mpr (max_le_max (sub_le_sub h le_rfl) le_rfl))
  have ht : a * (s - ∑ j, b j * t j + U) ≤ ∑ i, z i := by
    rw [sub_add_eq_add_sub, ← he]
    refine (mul_le_mul_of_nonneg_left (targetCap b t hb hb₁ x n hl) ha.le).trans ?_
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => hfilter i
  have hL : ∑ i, w i = x n - x 0 :=
    (Fin.sum_univ_eq_sum_range (fun k => x (k + 1) - x k) n).trans
      (Finset.sum_range_sub x n)
  have h := meanBound w p z hv hv' hη ha hp hz hzw
    (sourceCap m r hm hm₁ hmean hu x n he) hframe ht
  simpa only [hL] using h

/-- In a defect-free frame the retained rank fraction of at least one half
gives the coefficient two on the source index loss. -/
theorem zeroDefect {loss U ℓ a L : ℝ} (hu : 0 ≤ U) (he : 0 ≤ ℓ) (hl : 0 ≤ L)
    (ha : 1 / 2 ≤ a)
    (h : loss ≤ allowance L (min L (U + ℓ)) 0 0 a U) :
    loss ≤ U + 2 * ℓ := by
  have hm := le_min hl (add_nonneg hu he)
  simp only [allowance, zero_mul, zero_add, add_zero, sub_zero, div_one, Real.sqrt_zero, div_pow,
    Real.sq_sqrt (mul_nonneg (show (0 : ℝ) ≤ 4 by norm_num) hm)] at h
  refine h.trans (sub_le_iff_le_add.mpr ?_)
  apply (div_le_iff₀ (show 0 < a by linarith)).mpr
  nlinarith [min_le_right L (U + ℓ), mul_le_mul_of_nonneg_left ha (add_nonneg hu he)]

#print axioms fullInterval
#print axioms zeroDefect

end FullInterval
