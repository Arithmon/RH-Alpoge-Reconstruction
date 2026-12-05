import NativeFamily.Concrete
import Development.AutomorphicArithmetic.PrimitiveCosets.LevelGmLeOnFamilyScales
import Development.AutomorphicArithmetic.CharacterBoxes.ZeroFreeAllOfTopG
#eval IO.eprintln "RUNPOD_IMPORTS_LOADED NativeFamily.NativeWindowNine"

/-!
Private model draft, archive 40e56bab026552e089d7afcfeff08d2defb9c005.
Compilation pending. The user selected the native exponent 9, not a new
8-epsilon derivation. No archive source is modified.
The conclusion is the native Level.Gm bound, not an asserted dictionary to
JustRH's G. The family, character and constants remain the same witnesses.
-/

noncomputable section
namespace JustRH.NativeFamily
open Formalism.BasicNotions Formalism.MainNotions Formalism.HC
  GlobalTheory.EX GlobalTheory.EX.OB GlobalTheory.Mem GlobalTheory.Mem.Top
  GlobalTheory.Fc UpperTheory.Top

/-- Native window bound at the retained live constants eD=2 and eL=0.
Its one threshold may depend on this family and character, not on x.
-/
theorem window_nine_of_evidence (𝒞' : FamClass) {eps : ℝ}
    (ψ : PChar) (Fm : FamP eps) (CH : ℝ) (he : 0 < eps)
    (hEv : Evidence 𝒞' ((GChi ψ).cls (3 / 2)) 2 3 2 0 Fm CH) :
    ∃ x1 : ℝ, ∀ x ≥ x1, x ∈ Fm.toFamCore.Win →
      (Level.cyc ψ).Gm x ≤ x ^ ((1 : ℝ) / 2 + 9 * eps) := by
  obtain ⟨_, hc, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hT⟩ := hEv
  have hB := UpperTheory.Comparison₂.level_gm_le_on_family_scales
    (Level.cyc ψ) 2 0 eps he Fm (eFamC_of_cls ψ (3 / 2) Fm hc) hT
  simpa only [show (2 : ℝ) + 0 + 7 = 9 by norm_num] using hB

/-- Keep IsSel, Built/Val, all Evidence and raw conditions, adding the native
9-epsilon bound on the very same family chosen by the closed supplier.
This does not choose a second family or identify Gm with the paper's G.
-/
theorem exists_native_character_families_with_nine :
    ∃ (Q : V4.Slot) (Lk : LkT _root_.GlobalTheory.Fc.BundleCondition)
      (h : _root_.GlobalTheory.Fc.HypsAlt NativeLinkN _root_.GlobalTheory.Fc.DefiniteSideCondition),
      IsSel Q Lk (fun _ _ _ _ _ => True) h.𝒜 h.σ ∧
      ∀ ψ : PChar, ∃ ε1 : ℝ, 0 < ε1 ∧ ∀ eps : ℝ, 0 < eps → eps < ε1 →
        ∃ (Fm : FamP eps) (CH : ℝ),
          Evidence (_root_.GlobalTheory.Cp.WithChN fun Fm => h.𝒜 Fm ∧ (GChi ψ).cls (3 / 2) Fm)
            ((GChi ψ).cls (3 / 2)) 2 3 2 0 Fm CH ∧
          RawConditions Fm CH ∧
          ConstructedOn _root_.GlobalTheory.Fc.BundleCondition Q Lk
            (fun _ _ _ _ _ => True) h.𝒜 h.σ Fm ∧
          ∃ x1 : ℝ, ∀ x ≥ x1, x ∈ Fm.toFamCore.Win →
            (Level.cyc ψ).Gm x ≤ x ^ ((1 : ℝ) / 2 + 9 * eps) := by
  obtain ⟨Q, Lk, h, hSel, hFamilies⟩ := exists_native_character_families
  refine ⟨Q, Lk, h, hSel, fun ψ => ?_⟩
  obtain ⟨ε1, hε1, hFam⟩ := hFamilies ψ
  refine ⟨ε1, hε1, fun eps he hlt => ?_⟩
  obtain ⟨Fm, CH, hEv, hRaw, hBuilt⟩ := hFam eps he hlt
  exact ⟨Fm, CH, hEv, hRaw, hBuilt, window_nine_of_evidence _ ψ Fm CH he hEv⟩

end JustRH.NativeFamily
end

#print axioms JustRH.NativeFamily.window_nine_of_evidence
#print axioms JustRH.NativeFamily.exists_native_character_families_with_nine
