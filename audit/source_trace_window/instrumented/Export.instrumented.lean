import NativeFamily.LiveProducer
#eval IO.eprintln "RUNPOD_IMPORTS_LOADED NativeFamily.Export"

/-!
Private companion candidate for archive 40e56bab026552e089d7afcfeff08d2defb9c005.
This file connects actual `AllRowsAlt` producers to a single retained native
family, rather than postulating an inhabitant of a family/selector record.
It also makes the seven displayed raw point/period Closed estimates simultaneous
with the Link proofs. Compilation status is recorded separately.
-/

set_option synthInstance.maxHeartbeats 200000

noncomputable section

namespace JustRH.NativeFamily

open Formalism.BasicNotions Formalism.MainNotions Formalism.MainNotions.Pk
  Formalism.MainNotions.Lnk Formalism.MainNotions.GlobalTheoryTheory
  Formalism.L2.GlobalTheoryTheory Formalism.MainNotions.RT
  GlobalTheory.EX GlobalTheory.EX.OB GlobalTheory.Mem GlobalTheory.Mem.Top
  GlobalTheory.Fc UpperTheory.Top GlobalTheory.Cp

/-- The raw estimates retained from the actual `HypsAlt` producer. -/
def RawConditions {eps : ℝ} (Fm : FamP eps) (_CH : ℝ) : Prop :=
  (∃ x0 : ℝ, ∀ x, x0 ≤ x → ∀ (_ : Fm.x1 < x) (i : Fm.Ix x), ∀ u, Formalism.MainNotions.product_first_zeroth_parts.Conclusion6 (Fm.D x i) u) ∧
  (∃ x0 : ℝ, ∀ x, x0 ≤ x → ∀ (hx : Fm.x1 < x) (i : Fm.Ix x),
      Formalism.L2.G.Adm2InU.TwistedPointIntegral (Fm.D x i) (Fm.ex x hx i).tw) ∧
  (∃ x0 : ℝ, ∀ x, x0 ≤ x → ∀ (_ : Fm.x1 < x) (i : Fm.Ix x), Formalism.MainNotions.WeightDegreeSizes.PeriodClassSumWeyl (Fm.D x i)) ∧
  (∃ x0 : ℝ, ∀ x, x0 ≤ x → ∀ (hx : Fm.x1 < x) (i : Fm.Ix x),
      Formalism.L2.G.Adm2InU.TwistedPeriodAdmissible (Fm.D x i) (Fm.X x i) (Fm.ex x hx i).tw) ∧
  (∃ x0 : ℝ, ∀ x, x0 ≤ x → ∀ (hx : Fm.x1 < x) (i : Fm.Ix x),
      ∀ u, Formalism.MainNotions.product_first_zeroth_parts.Conclusion5Sharp (Fm.D x i) u ∧ Formalism.L2.G.Adm2InU.TwistedColumnBoundAtT (Fm.X x i) (Fm.ex x hx i).tw u) ∧
  (∃ C1 : ℝ, (∃ x0 : ℝ, ∀ x (hx : Fm.x1 < x), x0 ≤ x → ∀ i : Fm.Ix x,
      Formalism.L2.G.Adm2InU.UsedTuplesBoundByConstant (Fm.D x i) (Fm.L x i) (Fm.ex x hx i).errX C1) ∧ Formalism.MainNotions.WeightDegreeSizes.familySizeBoundAtTypePrime Fm C1) ∧
  (Formalism.MainNotions.WeightDegreeSizes.FamilySecondComplementInputs Fm)

theorem rawConditions_closed
    (h : _root_.GlobalTheory.Fc.HypsAlt NativeLinkN _root_.GlobalTheory.Fc.DefiniteSideCondition) :
    Closed (D3 3 h.𝒜) RawConditions :=
  h.aPt0.and (h.aPtTw.and (h.aPer0.and (h.aPerTw.and (h.aP10.and (h.aAtG.and h.aC2)))))

def RetainedSelectedTop (Q : V4.Slot)
    (Lk : LkT _root_.GlobalTheory.Fc.BundleCondition)
    (h : _root_.GlobalTheory.Fc.HypsAlt NativeLinkN _root_.GlobalTheory.Fc.DefiniteSideCondition) : Prop :=
  ∀ (la : ℝ) (G : FReq), 1 < la → GlobalTheory.EX.HostExW la G.req →
    (∀ {eps : ℝ} (Fm : FamP eps), G.cls la Fm → HypV Fm.toFamCore) →
    ∃ ε1 : ℝ, 0 < ε1 ∧ ∀ eps : ℝ, 0 < eps → eps < ε1 →
      ∃ (Fm : FamP eps) (CH : ℝ),
        Evidence (WithChN fun Fm => h.𝒜 Fm ∧ G.cls la Fm) (G.cls la) 2 3 2 0 Fm CH ∧
        RawConditions Fm CH ∧
        ConstructedOn _root_.GlobalTheory.Fc.BundleCondition Q Lk
          (fun _ _ _ _ _ => True) h.𝒜 h.σ Fm

set_option maxHeartbeats 4000000 in
theorem exists_retained_family_of_allRows : GlobalTheory.GLq.Green → StandardLattice.SiegelMassRatioCM → LitThin → Formalism.L2.SG.Pf.WuDecayOfGap → Formalism.L2.SG.RowsDef.RowsFinDim → Formalism.L2.SG.RowsPos.TypeP → Formalism.L2.SG.RowsPos.RowNGP → Formalism.L2.SG.RowsPos.RowMainEqP → (∀ D, MassRatioUnderVolume D) → (∀ D, Formalism.L2.GlobalTheoryTheory.GenusMassVolumes.GenusMassAt D 2) → ∀ (KP : ∀ B : GlobalTheory.Mem.Base, Fr B.toPre → Prop) (Q Q' : V4.Slot) (Lk : LkT _root_.GlobalTheory.Fc.BundleCondition), (DC.MinkDiv → GroupRetwisting.BaseCond KP ∧ GroupRetwisting.FirstG KP Q ∧ GroupRetwisting.ExportF KP Q ∧ GroupRetwisting.SecondG KP Q Q') → ExBL KP Q Q' Lk → _root_.GlobalTheory.Fc.AllRowsAlt KP Q Q' Lk NativeLinkN _root_.GlobalTheory.Fc.DefiniteSideCondition → ∃ h : _root_.GlobalTheory.Fc.HypsAlt NativeLinkN _root_.GlobalTheory.Fc.DefiniteSideCondition, IsSel Q' Lk (fun _ _ _ _ _ => True) h.𝒜 h.σ ∧ RetainedSelectedTop Q' Lk h := by
  intro hGreen hP hLit hWu hRF hTy hNG hM hU hG KP Q Q' Lk hc hx hA
  obtain ⟨h, hSel⟩ := exists_hyps_of_allRows_with_selection
    hP hLit hWu hRF hTy hNG hM hU hG KP Q Q' Lk
    NativeLinkN _root_.GlobalTheory.Fc.DefiniteSideCondition hc hx hA
  refine ⟨h, hSel, ?_⟩
  intro la G hla hHost hV
  exact retained_of_selected_hyps Q' Lk h hSel hGreen
    la G hla hHost hV RawConditions (rawConditions_closed h)

end JustRH.NativeFamily

end

#print axioms JustRH.NativeFamily.rawConditions_closed
#print axioms JustRH.NativeFamily.exists_retained_family_of_allRows
