import NativeFamily.RetainedCore
import NativeFamily.SelectedHyps
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.TopShape
import Development.AutomorphicArithmetic.ThetaCorrespondence.ThetaPairLifts.ThirdPlaceSeries.ShapeOf
#eval IO.eprintln "RUNPOD_IMPORTS_LOADED NativeFamily.LiveProducer"

/-!
Private uncompiled companion candidate for archive 40e56bab026552e089d7afcfeff08d2defb9c005.
`ShapeWithEvidence` is the native `TopShapeAlt` interface with a conclusion
depending on its actual class. The producer proof is copied from the live
`ThirdPlaceSeries/TopShape.lean`, replacing ONLY its final `topDesWin` call with
the witness-preserving companion. The adapter copies `ShapeOf.lean`.
The final theorem joins the retained construction selector to that same family.
-/

set_option synthInstance.maxHeartbeats 200000

noncomputable section

namespace JustRH.NativeFamily

open Formalism.BasicNotions Formalism.MainNotions Formalism.MainNotions.Pk
  Formalism.MainNotions.Lnk Formalism.MainNotions.GlobalTheoryTheory
  Formalism.L2.GlobalTheoryTheory Formalism.MainNotions.RT
  Formalism.L2.Top3 Formalism.L2.Top4 GlobalTheory.Fc UpperTheory.Top
  GlobalTheory.EX GlobalTheory.EX.OB GlobalTheory.Mem GlobalTheory.Mem.Top GlobalTheory.Cp

abbrev NativeLinkN : FamClass → Prop := fun 𝒞 => Closed 𝒞 fun Fm _ => LinkN Fm

def RetainedTop (𝒜 : FamClass) : Prop :=
  ∀ (la : ℝ) (G : FReq), 1 < la → GlobalTheory.EX.HostExW la G.req →
    (∀ {eps : ℝ} (Fm : FamP eps), G.cls la Fm → HypV Fm.toFamCore) →
    ∀ extra : ∀ {eps : ℝ}, FamP eps → ℝ → Prop,
      Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) extra →
      ∃ ε1 : ℝ, 0 < ε1 ∧ ∀ eps : ℝ, 0 < eps → eps < ε1 →
        ∃ (Fm : FamP eps) (CH : ℝ),
          Evidence (_root_.GlobalTheory.Cp.WithChN fun Fm => 𝒜 Fm ∧ G.cls la Fm) (G.cls la) 2 3 2 0 Fm CH ∧
          extra Fm CH

set_option linter.unusedVariables false in
def ShapeWithEvidence (V NR : Prop) (N : FamClass → Prop) (Goal : FamClass → Prop) : Prop :=
  ∀     (𝒜 : FamClass)
    (cT : ℝ → ℝ → ℝ)
    (hEx : MinkDiv → UpperTheory.Top.ExS 𝒜 cT)
    (sel : _root_.Formalism.L2.TwistSelection 𝒜)
    (hduty : ∀ {eps : ℝ} (Fm : FamP eps), 𝒜 Fm → _root_.GlobalTheory.Cp.Duty Fm)
    (selS : _root_.Formalism.L2.Top4.SelectionSpectralCondition 𝒜 sel)
    (selP : _root_.Formalism.L2.Top4.BaseLevelTiedChoiceAlt 𝒜 sel)
    (selDH : _root_.Formalism.L2.Top3.SelectionDefiniteHeightCondition 𝒜 sel)
    (selC : _root_.Formalism.L2.Top4.ColumnChoiceCompatibleSelection 𝒜 sel selP)
    (selB : _root_.Formalism.L2.Top4.SelectionBundle 𝒜 sel selS selP selDH selC)
    (hRB : ∀ {eps : ℝ} (Fm : FamP eps) (hc : 𝒜 Fm) (x : ℝ) (hx : Fm.x1 < x) (h : (sel Fm hc).1 ≤ x) (i : Fm.Ix x),
      _root_.Formalism.IndefR.IndefiniteRealisationBoundedRows (selB Fm hc x hx h i))
    (hTw : ∀ {eps : ℝ} (Fm : FamP eps) (hc : 𝒜 Fm) (x : ℝ) (hx : Fm.x1 < x) (h : (sel Fm hc).1 ≤ x) (i : Fm.Ix x),
      Formalism.L2.DIV.TieTwRec (Fm.L x i) (selP Fm hc x hx h i).1.S0.Tw)
    (hPA : _root_.Formalism.L2.Top4.AllRealisationsPrimitive sel (_root_.Formalism.L2.Top4.indefiniteRealisationChoiceOfSelection selB))
    (hLamP : ∀ {eps : ℝ} (Fm : FamP eps) (hc : 𝒜 Fm) (x : ℝ) (hx : Fm.x1 < x) (h : (sel Fm hc).1 ≤ x) (i : Fm.Ix x),
      Formalism.L2.Rows.RowsHoldLam3 (selP Fm hc x hx h i).1)
    (hDivG : ∀ {eps : ℝ} (Fm : FamP eps) (hc : 𝒜 Fm) (x : ℝ) (hx : Fm.x1 < x) (h : (sel Fm hc).1 ≤ x) (i : Fm.Ix x),
      Formalism.L2.DIV.DivRows3G (selP Fm hc x hx h i).1)
    (hDcPtG : ∀ {eps : ℝ} (Fm : FamP eps) (hc : 𝒜 Fm) (x : ℝ) (hx : Fm.x1 < x) (h : (sel Fm hc).1 ≤ x) (i : Fm.Ix x),
      Formalism.L2.DIV.DcPtG (selP Fm hc x hx h i).1)
    (hTu : Closed (WithTw (WithSm (_root_.GlobalTheory.Cp.WithChN 𝒜))) fun {eps} Fm _ => cT eps Fm.CYL ≤ Fm.CTu → TuSize Fm)
    (hn4 : Closed (WithTw (WithSm (_root_.GlobalTheory.Cp.WithChN 𝒜))) fun Fm _ => ∀ x (hx : Fm.x1 < x) (i : Fm.Ix x),
      StandardLattice.ClassNumberFormula₂ (Fm.D x i) (Fm.ex x hx i).lev)
    (hLit : LitThin)
    (hVC : V)
    (hWu : Formalism.L2.SG.Pf.WuDecayOfGap)
    (hRF : Formalism.L2.SG.RowsDef.RowsFinDim)
    (hTF : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => Formalism.MainNotions.PX.TFrame Fm (Fm.CYL + 1) (1 / 4) 3 (1 / 2) Fm.CTu 3)
    (c30 : List ℝ → Formalism.MainNotions.S.CountingConstants)
    (hc30 : ∀ {eps : ℝ} (Fm : FamP eps), 0 ≤ (c30 Fm.cOut).C ∧ 2 * (Fm.CYL + 1) ≤ (c30 Fm.cOut).A)
    (sTy : Formalism.L2.SG.RowsPos.TypeP)
    (sNG : Formalism.L2.SG.RowsPos.RowNGP)
    (sM : Formalism.L2.SG.RowsPos.RowMainEqP)
    (sLp : Formalism.L2.SG.ThmSOwn.LoopRowS 3 (_root_.GlobalTheory.Cp.D3 3 𝒜) (fun Fm hc => ⟨(sel Fm (_root_.GlobalTheory.Cp.d3_a hc)).1, fun x hx h i => (selS Fm (_root_.GlobalTheory.Cp.d3_a hc) x hx h i).toSTies⟩))
    (sO : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∀ hc : _root_.GlobalTheory.Cp.D3 3 𝒜 Fm, Formalism.L2.SG.ThmSOwn.TheoremSSelected Fm 3
      ⟨(sel Fm (_root_.GlobalTheory.Cp.d3_a hc)).1, fun x hx h i => (selS Fm (_root_.GlobalTheory.Cp.d3_a hc) x hx h i).toSTies⟩)
    (h30 : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => Formalism.MainNotions.S.CountE.CountAllPointsClass Formalism.L2.SG.ThmSOwn.PLevT' Fm (c30 Fm.cOut).n0 (c30 Fm.cOut).A
      (c30 Fm.cOut).C (c30 Fm.cOut).c (c30 Fm.cOut).cb)
    (hInstR : ∀ {eps : ℝ} (Fm : FamP eps) (hc : 𝒜 Fm) (x : ℝ) (hx : Fm.x1 < x) (h : (sel Fm hc).1 ≤ x) (i : Fm.Ix x),
      Formalism.L2.GlobalTheoryTheory.GenusMassVolumes.VolSigIndep (Fm.D x i) ∧ Formalism.L2.GlobalTheoryTheory.GenusMassVolumes.ClassItemsAt (Fm.D x i) ((Fm.D x i).sp.Y 0).rank)
    (selJ : _root_.Formalism.L2.SG.JoinSISel.IndefiniteRealisationSelection 𝒜 sel selS selP selDH selC (_root_.Formalism.L2.Top4.kernelChoiceOfSelection selB) (_root_.Formalism.L2.Top4.indefiniteRealisationChoiceOfSelection selB))
    (jOn : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∃ x0 : ℝ, ∀ x ≥ x0, ∀ i : Fm.Ix x, Formalism.L2.SG.JoinSISel.BaseVectorImageFull (Fm.D x i))
    (hMt : ∀ {eps : ℝ} (Fm : FamP eps), 𝒜 Fm → ∃ x0 : ℝ, ∀ x ≥ x0, ∀ (i : Fm.Ix x) (μ : (Fm.D x i).what₂.Tup) (a : NumberField.RingOfIntegers (Fm.D x i).what₂.LL),
      ∀ y ∈ ((Fm.D x i).what₂.Mtilde μ).carrier, (Fm.D x i).what₂.embLL (a : (Fm.D x i).what₂.LL) • y ∈ ((Fm.D x i).what₂.Mtilde μ).carrier)
    (rRows : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm CH => ∀ hc : _root_.GlobalTheory.Cp.D3 3 𝒜 Fm, _root_.Formalism.L2.Top4.RowsAtSelAlt sel (_root_.Formalism.L2.Top4.indefiniteRealisationChoiceOfSelection selB) (fun Fm hc x hx h i C CH => _root_.Formalism.L2.Top4Wire2.DefRowsFAlt (_root_.Formalism.L2.Top4.indefiniteRealisationChoiceOfSelection selB) Fm hc x hx h i C CH) (_root_.Formalism.L2.Top4.SingleMapCondition selB)
        Fm (_root_.GlobalTheory.Cp.d3_a hc) CH)
    (aPt0 : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∃ x0 : ℝ, ∀ x, x0 ≤ x → ∀ (_ : Fm.x1 < x) (i : Fm.Ix x), ∀ u, Formalism.MainNotions.product_first_zeroth_parts.Conclusion6 (Fm.D x i) u)
    (aPtTw : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∃ x0 : ℝ, ∀ x, x0 ≤ x → ∀ (hx : Fm.x1 < x) (i : Fm.Ix x),
      Formalism.L2.G.Adm2InU.TwistedPointIntegral (Fm.D x i) (Fm.ex x hx i).tw)
    (aPer0 : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∃ x0 : ℝ, ∀ x, x0 ≤ x → ∀ (_ : Fm.x1 < x) (i : Fm.Ix x), Formalism.MainNotions.WeightDegreeSizes.PeriodClassSumWeyl (Fm.D x i))
    (aPerTw : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∃ x0 : ℝ, ∀ x, x0 ≤ x → ∀ (hx : Fm.x1 < x) (i : Fm.Ix x),
      Formalism.L2.G.Adm2InU.TwistedPeriodAdmissible (Fm.D x i) (Fm.X x i) (Fm.ex x hx i).tw)
    (aP10 : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∃ x0 : ℝ, ∀ x, x0 ≤ x → ∀ (hx : Fm.x1 < x) (i : Fm.Ix x),
      ∀ u, Formalism.MainNotions.product_first_zeroth_parts.Conclusion5Sharp (Fm.D x i) u ∧ Formalism.L2.G.Adm2InU.TwistedColumnBoundAtT (Fm.X x i) (Fm.ex x hx i).tw u)
    (aAtG : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∃ C1 : ℝ, (∃ x0 : ℝ, ∀ x (hx : Fm.x1 < x), x0 ≤ x → ∀ i : Fm.Ix x,
      Formalism.L2.G.Adm2InU.UsedTuplesBoundByConstant (Fm.D x i) (Fm.L x i) (Fm.ex x hx i).errX C1) ∧ Formalism.MainNotions.WeightDegreeSizes.familySizeBoundAtTypePrime Fm C1)
    (aC2 : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => Formalism.MainNotions.WeightDegreeSizes.FamilySecondComplementInputs Fm)
    (hServ : _root_.Formalism.L2.G.ServT.SelectionServed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm hc => sel Fm (_root_.GlobalTheory.Cp.d3_a hc))
    (nR : NR)
    (nRest : N (_root_.GlobalTheory.Cp.D3 3 𝒜))
    (cIc : ℝ)
    (hcI : 0 < cIc)
    (irrC : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∃ x0 : ℝ, ∀ x ≥ x0, ∀ i : Fm.Ix x, ∃ A : Formalism.MainNotions.ArithmeticCylinders.AllRows (Fm.D x i),
      Formalism.MainNotions.ArithmeticCylinders.LabelCountGoodInjective A ∧ Formalism.L2.GlobalTheoryTheory.AllJoin.AllJoinA A ∧
        Formalism.L2.GlobalTheoryTheory.ConcN.CountAllRows A (Formalism.L2.GlobalTheoryTheory.ConcN.epsC cIc (Fm.D x i).R.r (Fm.D x i).R.f))
    (zL : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∀ hc : _root_.GlobalTheory.Cp.D3 3 𝒜 Fm, ∃ xr : ℝ, ∀ x (hx : Fm.x1 < x) (h : (sel Fm (_root_.GlobalTheory.Cp.d3_a hc)).1 ≤ x), xr ≤ x →
      ∀ (i : Fm.Ix x) (k : Fin (Fm.D x i).R.m),
        Function.Surjective (Formalism.L2.DIV.lPrj (Fm.D x i) (selP Fm (_root_.GlobalTheory.Cp.d3_a hc) x hx h i).1.A3.A (selP Fm (_root_.GlobalTheory.Cp.d3_a hc) x hx h i).1.P0
          (selP Fm (_root_.GlobalTheory.Cp.d3_a hc) x hx h i).1.ψ0 ((selP Fm (_root_.GlobalTheory.Cp.d3_a hc) x hx h i).1.A3.fam3.toSub2 (selP Fm (_root_.GlobalTheory.Cp.d3_a hc) x hx h i).1.Zs) k
          (selP Fm (_root_.GlobalTheory.Cp.d3_a hc) x hx h i).1.A3.A.μ0).mulVec)
    (tie : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => RealPlaceSecondLayerConditions Fm)
    (hU : ∀ D, MassRatioUnderVolume D)
    (hG : ∀ D, GenusMassVolumes.GenusMassAt D 2) ,
    Goal 𝒜

set_option maxHeartbeats 2000000 in
theorem shape_retained_of_green : GlobalTheory.GLq.Green →
    ShapeWithEvidence True True NativeLinkN RetainedTop := by
  intro hGreen 𝒜 cT hEx sel hduty selS selP selDH selC selB hRB hTw hPA hLamP hDivG hDcPtG hTu hn4 hLit hVC hWu hRF hTF c30 hc30 sTy sNG sM sLp sO h30 hInstR selJ jOn hMt rRows aPt0 aPtTw aPer0 aPerTw aP10 aAtG aC2 hServ nR nRest cIc hcI irrC zL tie hU hG la G hla hH hV extra hExtra
  have hgl := GlobalTheory.Top.link_gl 𝒜 hduty tie hU hG
  have bRest := _root_.GlobalTheory.Top.link_brest_alt 𝒜 sel selS selP selDH selC selB hRB hPA hDivG hDcPtG rRows tie
  have hCsz : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => 0 ≤ Fm.Csz := Formalism.MainNotions.DIV.closed_Csz_ge_fn (_root_.GlobalTheory.Cp.D3 3 𝒜) fun _ => 0
  have oneMap : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm _ => ∀ hc : _root_.GlobalTheory.Cp.D3 3 𝒜 Fm, _root_.Formalism.L2.Top4.EventuallyAlongSelection sel Fm (_root_.GlobalTheory.Cp.d3_a hc) ((_root_.Formalism.L2.Top4.SingleMapCondition selB) Fm (_root_.GlobalTheory.Cp.d3_a hc)) :=
    Closed.of_class fun Fm _ _ hc => ⟨0, fun x hx h _ i j => (hRB Fm (_root_.GlobalTheory.Cp.d3_a hc) x hx h i).oneMap j⟩
  have hA2 := _root_.GlobalTheory.Top.closed_family_admissible_twist_link_alt 𝒜 sel aPt0 aPtTw aPer0 aPerTw aP10 aAtG hServ
  have hC5 := _root_.GlobalTheory.Top.selection_closed_of_wu_decay_alt 𝒜 sel selS selP selDH selC selB hWu hRF selJ jOn rRows
  have hBR : Closed (_root_.GlobalTheory.Cp.D3 3 𝒜) fun Fm CH => ∀ hc : _root_.GlobalTheory.Cp.D3 3 𝒜 Fm, TuSize Fm → DGamSize Fm →
      _root_.Formalism.L2.DIV.DivisionKernelConstantBounds Fm (_root_.Formalism.L2.Top4.RankOfDivisionKernel sel selS selP selDH selC (_root_.Formalism.L2.Top4.kernelChoiceOfSelection selB) (_root_.Formalism.L2.Top4.indefiniteRealisationChoiceOfSelection selB) hPA Fm hc) 2 CH :=
    (bRest.and ((Closed.of_class fun Fm _ hc => cut_of_stable (hMt Fm (_root_.GlobalTheory.Cp.d3_a hc))).and (rRows.and (oneMap.and (hCsz.and (hA2.and (aC2.and hC5))))))).imp
      fun Fm CH _ ⟨r, o, rr, om, cz, a, c, c5⟩ hc hT hD =>
        (r hc hT hD).toRows_alt (fun hN => _root_.GlobalTheory.Top.wire_sel_alt 𝒜 sel selS selP selDH selC selB hTw hPA hDivG hDcPtG Fm hc CH cz hD (rr hc) (om hc) (r hc hT hD).bu hN) o a (complement_two_of_items c) c5
  have hDIV := _root_.Formalism.L2.DIV.closed_linkDIVt_of_closed_bridge_kernel (_root_.GlobalTheory.Cp.D3 3 𝒜) 2 (_root_.Formalism.L2.Top4.RankOfDivisionKernel sel selS selP selDH selC (_root_.Formalism.L2.Top4.kernelChoiceOfSelection selB) (_root_.Formalism.L2.Top4.indefiniteRealisationChoiceOfSelection selB) hPA) hBR
  have hsub : ∀ {eps : ℝ} (Fm : FamP eps), WithTw (WithSm (_root_.GlobalTheory.Cp.WithChN fun Fm => 𝒜 Fm ∧ G.cls la Fm)) Fm →
      WithTw (WithSm (_root_.GlobalTheory.Cp.WithChN 𝒜)) Fm := fun _ hc => ⟨⟨⟨hc.1.1.1.1, hc.1.1.2⟩, hc.1.2⟩, hc.2⟩
  have hE := _root_.GlobalTheory.Top.designExists_of_tuSize_aux4n_litThin (fun Fm => 𝒜 Fm ∧ G.cls la Fm) cT (fun hM => hEx hM la G hla hH) (fun Fm hc => sel Fm hc.1)
    (fun Fm hc => hduty Fm hc.1) (Pk.Closed.sub hTu hsub) (Pk.Closed.sub hn4 hsub) hLit
  exact topDesWin_retained (_root_.GlobalTheory.Cp.WithChN 𝒜) (_root_.GlobalTheory.Cp.WithChN fun Fm => 𝒜 Fm ∧ G.cls la Fm) (G.cls la) 2 3 2 0 extra hE
    (fun _ hc => ⟨hc.1.1, hc.2⟩) (fun _ hc => hc.1.2) hV nRest (_root_.GlobalTheory.Top.closed_linkEta_of_duty 𝒜 sel hduty)
    (_root_.GlobalTheory.Top.Irr.closed_linkIRR_of_join_count hGreen 𝒜 sel cIc hcI irrC) (_root_.GlobalTheory.Top.link_alt_alt_alt 𝒜 sel selS selP selDH selC selB hPA hLamP hDivG zL) hDIV hgl.1 (_root_.GlobalTheory.Top.closed_linkG_of_duty 𝒜 sel hduty)
    (_root_.GlobalTheory.Top.link_alt_alt_bis 𝒜 sel selS hWu hRF hTF c30 hc30 sTy sNG sM sLp sO h30 hInstR) hgl.2 hExtra

set_option maxHeartbeats 4000000 in
theorem result_of_shape_of_hyps (V NR : Prop) (N : FamClass → Prop) (Goal : FamClass → Prop) (t : ShapeWithEvidence V NR N Goal) (hV : V) (hR : NR) (h : _root_.GlobalTheory.Fc.HypsAlt N _root_.GlobalTheory.Fc.DefiniteSideCondition) : Goal h.𝒜 :=
  t h.𝒜 h.cT h.hEx (_root_.GlobalTheory.Fc.familySelection h.σ) h.hduty (_root_.GlobalTheory.Fc.spectralConditionOfRawSelection h.σ) (_root_.GlobalTheory.Fc.baseLevelChoiceOfRawSelection h.σ) (_root_.GlobalTheory.Fc.definiteHeightOfRawSelection h.σ) (fun Fm hc x hx k i => (_root_.GlobalTheory.Fc.columnChoiceOfRawSelection h.σ Fm hc x hx k i).toS) (_root_.GlobalTheory.Fc.selectionBundleOfRawSelection h.σ) h.hRB h.hTw h.hPA h.hLamP
    (fun Fm hc x hx k i => (GlobalTheory.Cp.divRows3G_iff _).1 (h.hDivG Fm hc x hx k i)) h.hDcPtG h.hTu h.hn4 h.hLit hV h.hWu h.hRF h.hTF h.c30 h.hc30 h.sTy h.sNG h.sM h.sLp h.sO h.h30 h.hInstR h.selJ h.jOn h.hMt
    (h.rRows.imp fun Fm CH _ r hc => let ⟨C, h0, x0, r⟩ := r hc
      ⟨C, h0, x0, fun x hx k hx0 i => let ⟨a, d⟩ := r x hx k hx0 i
        ⟨⟨a.w1, a.covol, a.onto, a.lamLow, a.seeIso, a.miStar, a.fun0, a.pass, a.kap⟩, d⟩⟩)
    h.aPt0 h.aPtTw h.aPer0 h.aPerTw h.aP10 h.aAtG h.aC2 ((_root_.GlobalTheory.Cp.serv_t_iff_formalism_serv_t _ _).1 h.hServ) hR h.nRest h.cIc h.hcI h.irrC h.zL h.tie h.hU h.hG

set_option maxHeartbeats 4000000 in
theorem retained_of_selected_hyps
    (Q : V4.Slot)
    (Lk : LkT _root_.GlobalTheory.Fc.BundleCondition)
    (h : _root_.GlobalTheory.Fc.HypsAlt NativeLinkN _root_.GlobalTheory.Fc.DefiniteSideCondition)
    (hSel : IsSel Q Lk (fun _ _ _ _ _ => True) h.𝒜 h.σ)
    (hGreen : GlobalTheory.GLq.Green) :
    ∀ (la : ℝ) (G : FReq), 1 < la → GlobalTheory.EX.HostExW la G.req →
      (∀ {eps : ℝ} (Fm : FamP eps), G.cls la Fm → HypV Fm.toFamCore) →
      ∀ extra : ∀ {eps : ℝ}, FamP eps → ℝ → Prop,
        Closed (_root_.GlobalTheory.Cp.D3 3 h.𝒜) extra →
        ∃ ε1 : ℝ, 0 < ε1 ∧ ∀ eps : ℝ, 0 < eps → eps < ε1 →
          ∃ (Fm : FamP eps) (CH : ℝ),
            Evidence (_root_.GlobalTheory.Cp.WithChN fun Fm => h.𝒜 Fm ∧ G.cls la Fm) (G.cls la) 2 3 2 0 Fm CH ∧
            extra Fm CH ∧
            ConstructedOn _root_.GlobalTheory.Fc.BundleCondition Q Lk
              (fun _ _ _ _ _ => True) h.𝒜 h.σ Fm := by
  have hTop : RetainedTop h.𝒜 :=
    result_of_shape_of_hyps True True NativeLinkN RetainedTop
      (shape_retained_of_green hGreen) trivial trivial h
  intro la G hla hHost hV extra hExtra
  obtain ⟨ε1, hε1, hFam⟩ := hTop la G hla hHost hV extra hExtra
  refine ⟨ε1, hε1, fun eps heps hlt => ?_⟩
  obtain ⟨Fm, CH, hEv, hExtraAt⟩ := hFam eps heps hlt
  have hClass : h.𝒜 Fm := hEv.1.1.1.1.1
  exact ⟨Fm, CH, hEv, hExtraAt,
    constructedOn_of_isSel _root_.GlobalTheory.Fc.BundleCondition Q Lk
      (fun _ _ _ _ _ => True) h.𝒜 h.σ hSel Fm hClass⟩

end JustRH.NativeFamily

end

#print axioms JustRH.NativeFamily.shape_retained_of_green
#print axioms JustRH.NativeFamily.result_of_shape_of_hyps
#print axioms JustRH.NativeFamily.retained_of_selected_hyps
