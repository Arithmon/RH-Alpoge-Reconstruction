import Development.AutomorphicArithmetic.CharacterBoxes.DesWin
import Development.AbelianVarietyTheory.Proofs.GlobalInterpolation.RealTiedSetDiv
#eval IO.eprintln "RUNPOD_IMPORTS_LOADED NativeFamily.RetainedCore"

/-!
Private companion candidate for archive 40e56bab026552e089d7afcfeff08d2defb9c005.
This file does not modify the archive. Compilation status is recorded separately.

The existence proof below repeats the witness selection in `topDesWin`, retaining
its original class, normalizer and Link proofs. `extra` is joined BEFORE that
selection. An arbitrary family of the weaker exported existential is not used.
-/

noncomputable section

namespace JustRH.NativeFamily

open Formalism.BasicNotions Formalism.MainNotions UpperTheory.Top

/-- The evidence constructed on one and the same family by the native route. -/
def Evidence (𝒞' ℰ : FamClass) (Cabs C0 eD eL : ℝ)
    {eps : ℝ} (Fm : FamP eps) (CH : ℝ) : Prop :=
  WithTw (WithSm 𝒞') Fm ∧ ℰ Fm ∧ 0 ≤ CH ∧
  ChosenE Fm C0 CH ∧ TuSize Fm ∧ DGamSize Fm ∧
  LinkN Fm ∧ LinkEta Fm ∧ LinkIRR Fm ∧ SmallLevelRankEq Fm ∧
  LinkDIVt Fm Cabs CH ∧ (NuFullF Fm ∧ J.MuRank Fm) ∧ DIVinN Fm ∧
  LinkG Fm ∧ LinkS Fm C0 ∧ LinkGLOBAL Fm Cabs CH C0 eD eL ∧
  LinkDIV Fm Cabs CH ∧ LinkMu Fm ∧
  ∃ K cHH eK CL x0 : ℝ, ∀ x ≥ x0, x ∈ Fm.Win →
    ChainTied Fm eD eL K cHH eK CL x

/-- Witness-preserving version of `UpperTheory.Top.topDesWin`.

All analytical hypotheses are exactly the native interface hypotheses. This
theorem proves a stronger existential; it does not assume an `Evidence` record.
The additional closed predicate is made simultaneous by the same maximum/minimum
construction as the native proof.
-/
theorem topDesWin_retained
    (𝒞 𝒞' ℰ : FamClass) (Cabs C0 eD eL : ℝ)
    (extra : ∀ {eps : ℝ}, FamP eps → ℝ → Prop)
    (hEx : DesignExists (WithTw (WithSm 𝒞')) C0)
    (h1 : ∀ {eps : ℝ} (Fm : FamP eps), 𝒞' Fm → 𝒞 Fm)
    (h2 : ∀ {eps : ℝ} (Fm : FamP eps), 𝒞' Fm → ℰ Fm)
    (hV : ∀ {eps : ℝ} (Fm : FamP eps), ℰ Fm → HypV Fm.toFamCore)
    (hN : Closed (Des 𝒞 C0) fun Fm _ => LinkN Fm)
    (hEta : Closed (Des 𝒞 C0) fun Fm _ => LinkEta Fm)
    (hIRR : Closed (Des 𝒞 C0) fun Fm _ => LinkIRR Fm)
    (hZ : Closed (Des 𝒞 C0) fun Fm _ => SmallLevelRankEq Fm)
    (hDIV : Closed (Des 𝒞 C0) fun Fm CH => TuSize Fm → DGamSize Fm → LinkDIVt Fm Cabs CH)
    (hRk : Closed (Des 𝒞 C0) fun Fm CH => ChosenE Fm C0 CH → NuFullF Fm ∧ J.MuRank Fm)
    (hG : Closed (Des 𝒞 C0) fun Fm _ => LinkG Fm)
    (hS : Closed (Des 𝒞 C0) fun Fm _ => TuSize Fm → LinkS Fm C0)
    (hGL : Closed (Des 𝒞 C0) fun Fm CH => TuSize Fm → DGamSize Fm → LinkGLOBAL Fm Cabs CH C0 eD eL)
    (hExtra : Closed (Des 𝒞 C0) extra) :
    ∃ ε1 : ℝ, 0 < ε1 ∧ ∀ eps : ℝ, 0 < eps → eps < ε1 →
      ∃ (Fm : FamP eps) (CH : ℝ), Evidence 𝒞' ℰ Cabs C0 eD eL Fm CH ∧ extra Fm CH := by
  obtain ⟨ε1, hε1, hA⟩ :=
    (hN.and (hDIV.and (hEta.and (hIRR.and (hZ.and (hRk.and (hG.and (hS.and hGL)))))))).and hExtra
  obtain ⟨ε3, hε3, hExists⟩ := hEx
  refine ⟨min ε1 ε3, lt_min hε1 hε3, fun eps h0 hlt => ?_⟩
  obtain ⟨K, hK⟩ := hA eps h0 (le_of_lt (lt_of_lt_of_le hlt (min_le_left _ _)))
  obtain ⟨Fm, CH, hc, hCH, hL, hCh, hT, hDG⟩ :=
    hExists eps h0 (le_of_lt (lt_of_lt_of_le hlt (min_le_right _ _))) K
  have hcDes : Des 𝒞 C0 Fm :=
    ⟨⟨⟨h1 Fm hc.1.1, hc.1.2⟩, hc.2⟩, ⟨CH, hCh⟩, hT, hDG⟩
  obtain ⟨⟨aN, aD, aE, aI, aZ, aR, aG, aS, aGL⟩, aExtra⟩ := hK Fm CH hcDes hL
  have aDN : DIVinN Fm := divinN_of_hypV Fm h0 (hV Fm (h2 Fm hc.1.1)) aN aZ
  have aDIV : LinkDIV Fm Cabs CH := aD hT hDG aE aDN
  have aMu : LinkMu Fm :=
    J.linkMu_of_linkDIV Fm aDIV (aR hCh).1 (aR hCh).2
      (muTu_of_tuSize Fm h0 hT) (J.muDGam_of_fact Fm hDG)
  have aInputs : GlobalTheoremInputs Fm Cabs CH C0 := ⟨aG, aS hT, aI, aDIV, aMu⟩
  exact ⟨Fm, CH,
    ⟨hc, h2 Fm hc.1.1, hCH, hCh, hT, hDG, aN, aE, aI, aZ,
      aD hT hDG, aR hCh, aDN, aG, aS hT, aGL hT hDG,
      aDIV, aMu, aGL hT hDG hCh aInputs⟩,
    aExtra⟩

open Formalism.MainNotions.Inhab GlobalTheory.EX GlobalTheory.EX.OB
  GlobalTheory.Mem GlobalTheory.Mem.Top GlobalTheory.Fc

/-- Retained construction identity and the exact value record at every point.
The same `κ` precedes all `x`, dependent inequalities and shift indices.
-/
def ConstructedOn (Bd : BdT) (Q : V4.Slot) (Lk : LkT Bd)
    (E : Par → BdP Bd) (𝒜 : FamClass) (σ : RawSel Bd 𝒜)
    {eps : ℝ} (Fm : FamP eps) : Prop :=
  ∃ hc : 𝒜 Fm, ∃ κ : Par, Link κ Fm ∧ DQ.cls7 (fun _ _ => True) Fm ∧
    ∀ (x : ℝ) (hx : Fm.x1 < x) (i : Fm.Ix x),
      Built Q Lk κ _ _ _ (σ Fm hc x hx i) ∧
      E κ _ _ _ (σ Fm hc x hx i) ∧ Val κ.C κ.cD κ.ch (Fm.L x i)

theorem constructedOn_of_isSel
    (Bd : BdT) (Q : V4.Slot) (Lk : LkT Bd) (E : Par → BdP Bd)
    (𝒜 : FamClass) (σ : RawSel Bd 𝒜) (hSel : IsSel Q Lk E 𝒜 σ)
    {eps : ℝ} (Fm : FamP eps) (hc : 𝒜 Fm) : ConstructedOn Bd Q Lk E 𝒜 σ Fm := by
  obtain ⟨κ, hκ, hDuty, hBuilt⟩ := hSel Fm hc
  refine ⟨hc, κ, hκ, hDuty, fun x hx i => ?_⟩
  have hb := hBuilt x hx i
  exact ⟨hb.1, hb.2,
    (built_val Bd Q Lk κ (Fm.D x i) (objAt Fm x hx i) Fm.Csz
      (σ Fm hc x hx i) hb.1).1⟩

end JustRH.NativeFamily

end

#print axioms JustRH.NativeFamily.topDesWin_retained
#print axioms JustRH.NativeFamily.constructedOn_of_isSel
