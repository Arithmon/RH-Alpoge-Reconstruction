import Mathlib.LinearAlgebra.Dual.Lemmas

/-! Linear algebra only. Use the tensor product of columns and rows for T,
and the two complexified filtration steps for S and U. -/
namespace PeriodSpan

variable {K T X Y : Type*} [Field K] [AddCommGroup T] [Module K T]
    [AddCommGroup X] [Module K X] [AddCommGroup Y] [Module K Y]

theorem commonRelations [FiniteDimensional K T] (G : Set (Module.Dual K T))
    (M : Module.Dual K T) :
    M ∈ Submodule.span K G ↔ ∀ z, (∀ g ∈ G, g z = 0) → M z = 0 := by
  rw [← Subspace.dualCoannihilator_dualAnnihilator_eq (W := Submodule.span K G),
    Submodule.mem_dualAnnihilator]
  have h : ∀ z, z ∈ (Submodule.span K G).dualCoannihilator ↔ ∀ g ∈ G, g z = 0 := by
    intro z
    change z ∈ ((Submodule.span K G).dualCoannihilator : Set T) ↔ _
    rw [Submodule.coe_dualCoannihilator_span]
    rfl
  simp only [h]

theorem filteredSpan (G : Set (X →ₗ[K] Y)) (M : X →ₗ[K] Y)
    (S : Submodule K X) (U : Submodule K Y)
    (hG : ∀ g ∈ G, ∀ x ∈ S, g x ∈ U) (hM : M ∈ Submodule.span K G) :
    ∀ x ∈ S, M x ∈ U := by
  intro x hx
  induction hM using Submodule.span_induction with
  | mem g hg => exact hG g hg x hx
  | zero => exact U.zero_mem
  | add _ _ _ _ h₁ h₂ => exact U.add_mem h₁ h₂
  | smul a _ _ h => exact U.smul_mem a h

#print axioms commonRelations
#print axioms filteredSpan

end PeriodSpan
