import NativeFamily.NativeWindowNine
#eval IO.eprintln "EXTRA_IMPORTS_LOADED"

/- Private model companion. Statements checked against the community cache,
not an independent rebuild. Danny Kind did not check the mathematics. -/
noncomputable section
namespace JustRH.SourceTrace
open Formalism.BasicNotions Formalism.MainNotions Formalism.HC
  GlobalTheory.EX GlobalTheory.EX.OB GlobalTheory.Mem GlobalTheory.Mem.Top
  GlobalTheory.Fc UpperTheory.Top

theorem kept_cyc_one : (Level.cyc PChar.one).KEPT = {PChar.one} := by
  classical
  ext ψ
  constructor
  · intro hψ
    obtain ⟨χ, hχ, hEq⟩ := (Level.mem_ofSub (Subgroup.zpowers PChar.one.χ) ψ).1 hψ
    have hχ1 : χ = 1 := by
      obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp hχ
      change (1 : DirichletCharacter ℂ 1) ^ n = χ at hn
      exact hn.symm.trans (one_zpow n)
    subst χ
    exact Finset.mem_singleton.2 (hEq.symm.trans (PChar.of_one 1))
  · intro hψ
    rw [Finset.mem_singleton] at hψ
    subst ψ
    exact Level.mem_cyc PChar.one

theorem gm_cyc_one (x : ℝ) : (Level.cyc PChar.one).Gm x = Formalism.Gz x := by
  classical
  simp [Level.Gm, Level.Nt, kept_cyc_one]

theorem window_points {ψ : PChar} {la eps : ℝ} (Fm : FamP eps)
    (h : (GChi ψ).cls la Fm) :
    ∀ y : ℝ, ∃ Y : ℝ, y ≤ Y ∧ ∀ x : ℝ, Y ≤ x → x ≤ Y ^ la → x ∈ Fm.Win := h.1

theorem source_trace_window_bound :
    ∃ δ1 : ℝ, 0 < δ1 ∧ ∀ δ : ℝ, 0 < δ → δ < δ1 →
      ∀ Ystar : ℝ, ∃ Y : ℝ, Ystar ≤ Y ∧
        ∀ x : ℝ, Y ≤ x → x ≤ Y ^ ((3 : ℝ) / 2) →
          Formalism.Gz x ≤ x ^ ((1 : ℝ) / 2 + δ) := by
  obtain ⟨Q, Lk, h, hSel, hFamilies⟩ :=
    JustRH.NativeFamily.exists_native_character_families_with_nine
  obtain ⟨ε1, hε1, hFam⟩ := hFamilies PChar.one
  refine ⟨9 * ε1, by positivity, fun δ hδ hδ1 Ystar => ?_⟩
  have he : 0 < δ / 9 := by positivity
  have he1 : δ / 9 < ε1 := by linarith
  obtain ⟨Fm, CH, hEv, hRaw, hBuilt, x1, hBound⟩ := hFam (δ / 9) he he1
  obtain ⟨Y, hY, hWin⟩ := window_points Fm hEv.2.1 (max Ystar x1)
  refine ⟨Y, (le_max_left _ _).trans hY, fun x hYx hxY => ?_⟩
  have hx1 : x1 ≤ x := (le_max_right _ _).trans (hY.trans hYx)
  have hb := hBound x hx1 (hWin x hYx hxY)
  rw [gm_cyc_one] at hb
  convert hb using 1 <;> ring

theorem source_trace_window_bound_all :
    ∀ δ : ℝ, 0 < δ → ∀ Ystar : ℝ, 1 < Ystar →
      ∃ Y : ℝ, Ystar ≤ Y ∧
        ∀ x : ℝ, Y ≤ x → x ≤ Y ^ ((3 : ℝ) / 2) →
          Formalism.Gz x ≤ x ^ ((1 : ℝ) / 2 + δ) := by
  intro δ hδ Ystar hYstar
  obtain ⟨δ1, hδ1, hSmall⟩ := source_trace_window_bound
  let d : ℝ := min δ (δ1 / 2)
  have hd : 0 < d := lt_min hδ (by positivity)
  have hd1 : d < δ1 := (min_le_right _ _).trans_lt (by linarith)
  have hdδ : d ≤ δ := min_le_left _ _
  obtain ⟨Y, hY, hBound⟩ := hSmall d hd hd1 Ystar
  refine ⟨Y, hY, fun x hx hxY => (hBound x hx hxY).trans ?_⟩
  apply Real.rpow_le_rpow_of_exponent_le
  · exact hYstar.le.trans (hY.trans hx)
  · exact add_le_add le_rfl hdδ

end JustRH.SourceTrace
end
#print axioms JustRH.SourceTrace.kept_cyc_one
#print axioms JustRH.SourceTrace.gm_cyc_one
#print axioms JustRH.SourceTrace.window_points
#print axioms JustRH.SourceTrace.source_trace_window_bound
#print axioms JustRH.SourceTrace.source_trace_window_bound_all
