import FourthTensor
import Formalism.LocalToGlobal.KernelLattices.LateralTheory

/-! The two transports act on the same initial product. We compare each with itself
after changing the witness, without identifying the two paths. -/

noncomputable section
namespace NativeTheta

open NumberField Formalism.BasicNotions Formalism.MainNotions
open Formalism.L2.Ker
open Formalism.L2.Th1.H (tens4)
open TaylorLogMetric
open StandardLatticesGL3 (stdL)

section Products

variable {n : Type} {f g : (n → ℂ) → ℂ} {a : ℂ} {N N' q : ℕ}

theorem mixed_iff :
    tens4 g = a • tens4 f ↔ FourthTensor.tensor g = a • FourthTensor.tensor f := by
  let e := Equiv.curry (Fin 4) n ℂ
  constructor
  · intro h
    funext x
    exact congrFun h (e.symm x)
  · intro h
    funext z
    exact congrFun h (e z)

theorem tensPow_scale (h : tens4 g = a • tens4 f) (hc : N * N' = 4 * q) :
    tensPow g N N' = a ^ q • tensPow f N N' := by
  funext z
  exact FourthTensor.matrix_scale (mixed_iff.mp h) hc (fun i j τ => z τ i j)

theorem tensPow_eq (h : tens4 g = tens4 f) (hc : 4 ∣ N * N') :
    tensPow g N N' = tensPow f N N' := by
  obtain ⟨q, hq⟩ := hc
  simpa using tensPow_scale (a := 1) (f := f) (g := g) (by rwa [one_smul]) hq

variable [Fintype n] [DecidableEq n] {P : PeriodPair} {ω κ κ' : ℂ} {c : ℝ}
  {Λ : AddSubgroup (n → ℂ)} {u : (Fin 4 × n → ℂ) ≃ₗ[ℂ] (Fin 4 × n → ℂ)}

theorem witnesses (hf : IsThM P ω c Λ u κ f) (hg : IsThM P ω c Λ u κ g)
    (hc : 4 ∣ N * N') : tensPow g N N' = tensPow f N N' :=
  tensPow_eq (hg.2.trans hf.2.symm) hc

theorem change_coefficient (hf : IsThM P ω c Λ u κ f) (hg : IsThM P ω c Λ u κ' g)
    (hk : κ' = a * κ) (hc : N * N' = 4 * q) :
    tensPow g N N' = a ^ q • tensPow f N N' := by
  apply tensPow_scale _ hc
  rw [hg.2, hf.2, hk, mul_smul]

end Products

variable {D : D7} {cc : Ideal (𝓞 D.host.K)} {δ : ℂ} (B : Base D cc δ)
  (χ : IdE D → ℂ) {N N' : ℕ}

abbrev RootFn (D : D7) := (D.what₂.Tau → ℂ) → ℂ

def direct (θ : RootFn D) : FamE D :=
  fun m m' L L' => Iop D B.tor (La D B.tor (stdL D m) (stdL D m'))
    (La D B.tor L L') (tensPow θ m m')

def half (θ : RootFn D) (m m' : ℕ) (L : Submodule (𝓞 D.host.E) (Fin m → D.host.E)) :=
  direct B θ m m' L (stdL D m')

def moved (θ : RootFn D) : FamE D :=
  fun m m' L L' => Iop D B.tor (La D B.tor L (stdL D m'))
    (La D B.tor L L') (half B θ m m' L)

def family (θ : RootFn D) : FamE D :=
  fun m m' L L' z => Base.chiFac χ m m' L L' * moved B θ m m' L L' z

variable (L : Submodule (𝓞 D.host.E) (Fin N → D.host.E))
  (L' : Submodule (𝓞 D.host.E) (Fin N' → D.host.E))

theorem native_paths :
    tensPow B.thMM N N' = B.thZero N N' ∧
    direct B B.thMM N N' L L' = B.eY N N' L L' ∧
    half B B.thMM N N' L = B.thHalf N N' L ∧
    moved B B.thMM N N' L L' = B.thMoved N N' L L' ∧
    family B χ B.thMM N N' L L' = B.eNat χ N N' L L' :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem translate_scale (T : Tor D) (x : VC D N N') (a : ℂ) (F : VC D N N' → ℂ) :
    U D T x (a • F) = a • U D T x F := by
  funext z
  exact mul_assoc a (F (z + x)) _

/-- The same homogeneity as Ker.Iop_smul, using only LateralTheory's imports. -/
theorem inter_scale (T : Tor D) (A C : AddSubgroup (VC D N N')) (a : ℂ)
    (F : VC D N N' → ℂ) : Iop D T A C (a • F) = a • Iop D T A C F := by
  funext z
  simp only [Iop, translate_scale, Pi.smul_apply, smul_eq_mul]
  rw [mul_left_comm a, ← smul_eq_mul a, smul_finsum]
  congr 1
  exact finsum_congr fun _ => mul_left_comm _ a _

variable {f g : RootFn D}

theorem paths_scale {a : ℂ} {q : ℕ} (h : tens4 g = a • tens4 f) (hc : N * N' = 4 * q) :
    direct B g N N' L L' = a ^ q • direct B f N N' L L' ∧
    family B χ g N N' L L' = a ^ q • family B χ f N N' L L' := by
  have hd : direct B g N N' = a ^ q • direct B f N N' := by
    funext M M'
    exact (congrArg (Iop D B.tor _ _) (tensPow_scale h hc)).trans (inter_scale _ _ _ _ _)
  refine ⟨congrFun (congrFun hd L) L', ?_⟩
  funext z
  simp only [family, moved, half, hd, Pi.smul_apply, inter_scale, smul_eq_mul]
  exact mul_left_comm _ _ _

/-- The supplied witness guarantees existence for the archive's epsilon. -/
theorem chosen (hf : B.IsThMM f) : B.IsThMM B.thMM :=
  Classical.epsilon_spec (p := B.IsThMM) ⟨f, hf⟩

theorem paths_eq (hf : tens4 f = tens4 B.thMM) (hc : 4 ∣ N * N') :
    direct B f N N' L L' = B.eY N N' L L' ∧
    family B χ f N N' L L' = B.eNat χ N N' L L' := by
  have he := tensPow_eq hf hc
  unfold family moved half direct
  rw [he]
  exact ⟨rfl, rfl⟩

theorem isComb_iff (hf : tens4 f = tens4 B.thMM) (ha : admitted D N N' L L')
    {p : ℕ} [Fact p.Prime] (lam : Qbar →+* ℂ_[p])
    (F : MvPowerSeries (D.what₂.Tau × Fin N' × Fin N) ℂ_[p]) :
    IsComb D B.tor (family B χ f) lam L L' F ↔ IsComb D B.tor (B.eNat χ) lam L L' F := by
  have hc : 4 ∣ N * N' := by
    obtain ⟨b, hb⟩ := ha.1
    obtain ⟨d, hd⟩ := ha.2.1
    exact ⟨b * d, by rw [hb, hd]; ring⟩
  have he : family B χ f N N' = B.eNat χ N N' :=
    funext fun M => funext fun M' => (paths_eq B χ M M' hf hc).2
  unfold IsComb
  rw [he]

theorem isComb_witness (hf : B.IsThMM f) (ha : admitted D N N' L L')
    {p : ℕ} [Fact p.Prime] (lam : Qbar →+* ℂ_[p])
    (F : MvPowerSeries (D.what₂.Tau × Fin N' × Fin N) ℂ_[p]) :
    IsComb D B.tor (family B χ f) lam L L' F ↔ IsComb D B.tor (B.eNat χ) lam L L' F :=
  isComb_iff B χ L L' (hf.2.trans (chosen B hf).2.symm) ha lam F

#print axioms mixed_iff
#print axioms tensPow_scale
#print axioms tensPow_eq
#print axioms witnesses
#print axioms change_coefficient
#print axioms native_paths
#print axioms translate_scale
#print axioms inter_scale
#print axioms paths_scale
#print axioms chosen
#print axioms paths_eq
#print axioms isComb_iff
#print axioms isComb_witness

end NativeTheta
