import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace FrameRank

-- The centered trace estimate is the input from the matrix argument.
theorem centeredBound {y eta c : ℝ} (hy : 0 ≤ y) (hy₁ : y ≤ 1) (hη : 0 ≤ eta)
    (hcenter : y - Real.sqrt (eta * y * (1 - y)) ≤ c) :
    y ≤ (eta + 2 * c) / (1 + eta) := by
  have hr : 0 ≤ eta * y * (1 - y) :=
    mul_nonneg (mul_nonneg hη hy) (sub_nonneg.mpr hy₁)
  have hs := Real.sq_sqrt hr
  have hamgm : 2 * Real.sqrt (eta * y * (1 - y)) ≤ y + eta * (1 - y) := by
    have hsum : 0 ≤ y + eta * (1 - y) := add_nonneg hy (mul_nonneg hη (sub_nonneg.mpr hy₁))
    by_contra! h
    have hprod := mul_pos (sub_pos.mpr h)
      (show 0 < 2 * Real.sqrt (eta * y * (1 - y)) + (y + eta * (1 - y)) by linarith)
    nlinarith [sq_nonneg (y - eta * (1 - y))]
  apply (le_div_iff₀ (by linarith : 0 < 1 + eta)).2
  linarith

theorem coarseComparison {p a eta : ℝ} (hp : 0 ≤ p) (hp₁ : p ≤ 1)
    (ha : 0 ≤ a) (ha₁ : a ≤ 1 / 2) (hη : 0 ≤ eta) :
    (eta + 2 * ((p + a * Real.sqrt p) / (1 - a))) / (1 + eta) ≤
      eta + 4 * a + 4 * p := by
  have hs : Real.sqrt p ≤ 1 := by simpa using Real.sqrt_le_sqrt hp₁
  have hnum : 0 ≤ p + a * Real.sqrt p := add_nonneg hp (mul_nonneg ha (Real.sqrt_nonneg _))
  have hc : (p + a * Real.sqrt p) / (1 - a) ≤ 2 * (p + a) := by
    apply (div_le_iff₀ (by linarith : 0 < 1 - a)).2
    have hprod := mul_nonneg (add_nonneg hp ha) (show 0 ≤ 1 - 2 * a by linarith)
    have hmul := mul_le_mul_of_nonneg_left hs ha
    nlinarith
  apply (div_le_iff₀ (by linarith : 0 < 1 + eta)).2
  have hprod := mul_nonneg hη (show 0 ≤ eta + 4 * a + 4 * p by positivity)
  nlinarith

theorem zeroDeficit {y eta : ℝ} (hy : 0 ≤ y) (hy₁ : y ≤ 1) (hη : 0 ≤ eta)
    (hcenter : y - Real.sqrt (eta * y * (1 - y)) ≤ 0) :
    y ≤ eta / (1 + eta) := by
  simpa using centeredBound hy hy₁ hη hcenter

theorem integratedComparison {H M a eta delta : ℝ} (hM : 0 ≤ M) (hMH : M ≤ H)
    (ha : 0 ≤ a) (ha₁ : a ≤ 1 / 2) (hη : 0 ≤ eta) (hδ : delta < 1) :
    (eta * H + 2 * (M + a * Real.sqrt (H * M)) / (1 - a)) /
        ((1 + eta) * (1 - delta)) ≤
      ((eta + 4 * a) * H + 4 * M) / (1 - delta) := by
  have hH : 0 ≤ H := hM.trans hMH
  have hs : Real.sqrt (H * M) ≤ H := by
    calc
      Real.sqrt (H * M) ≤ Real.sqrt (H * H) :=
        Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left hMH hH)
      _ = H := by rw [← pow_two, Real.sqrt_sq hH]
  have hc : (M + a * Real.sqrt (H * M)) / (1 - a) ≤ 2 * (M + a * H) := by
    apply (div_le_iff₀ (by linarith : 0 < 1 - a)).2
    have hprod := mul_nonneg (add_nonneg hM (mul_nonneg ha hH))
      (show 0 ≤ 1 - 2 * a by linarith)
    have hmul := mul_le_mul_of_nonneg_left hs ha
    linarith only [hprod, hmul, show
      (M + a * H) * (1 - 2 * a) = 2 * (M + a * H) * (1 - a) - (M + a * H) by ring]
  rw [← div_div]
  apply div_le_div_of_nonneg_right _ (sub_nonneg.mpr hδ.le)
  apply (div_le_iff₀ (by linarith : 0 < 1 + eta)).2
  have hprod := mul_nonneg hη
    (add_nonneg (mul_nonneg (add_nonneg hη (by positivity)) hH) (by positivity) :
      0 ≤ (eta + 4 * a) * H + 4 * M)
  calc
    eta * H + 2 * (M + a * Real.sqrt (H * M)) / (1 - a) ≤
        eta * H + 4 * (M + a * H) := by
      have hscaled := mul_le_mul_of_nonneg_left hc (show (0 : ℝ) ≤ 2 by norm_num)
      rw [← mul_div_assoc] at hscaled
      linarith
    _ = (eta + 4 * a) * H + 4 * M := by ring
    _ ≤ ((eta + 4 * a) * H + 4 * M) * (1 + eta) := by linarith

#print axioms centeredBound
#print axioms coarseComparison
#print axioms zeroDeficit
#print axioms integratedComparison

end FrameRank
