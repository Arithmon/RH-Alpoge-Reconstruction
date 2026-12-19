import Mathlib

/-! Products determined by a mixed fourth tensor. -/

noncomputable section
namespace FourthTensor

variable {X I : Type*} [Fintype I] {q : ℕ}

def tensor (f : X → ℂ) (x : Fin 4 → X) : ℂ := ∏ r, f (x r)

def blocks (h : Fintype.card I = 4 * q) : I ≃ Fin q × Fin 4 :=
  Fintype.equivOfCardEq (by rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_fin, h, mul_comm])

def evaluate (T : (Fin 4 → X) → ℂ) (e : I ≃ Fin q × Fin 4) (z : I → X) : ℂ :=
  ∏ j : Fin q, T (fun r => z (e.symm (j, r)))

theorem evaluate_tensor (f : X → ℂ) (e : I ≃ Fin q × Fin 4) (z : I → X) :
    evaluate (tensor f) e z = ∏ i, f (z i) := by
  symm
  calc
    _ = ∏ p : Fin q × Fin 4, f (z (e.symm p)) :=
      Fintype.prod_equiv e _ _ fun i => by simp
    _ = _ := by rw [Fintype.prod_prod_type]; rfl

theorem independent {T : (Fin 4 → X) → ℂ} (ht : ∃ f, T = tensor f)
    (e e' : I ≃ Fin q × Fin 4) (z : I → X) :
    evaluate T e z = evaluate T e' z := by
  obtain ⟨f, rfl⟩ := ht
  rw [evaluate_tensor, evaluate_tensor]

theorem prod_scale {f g : X → ℂ} {a : ℂ} (h : tensor g = a • tensor f)
    (hc : Fintype.card I = 4 * q) (z : I → X) :
    (∏ i, g (z i)) = a ^ q * ∏ i, f (z i) := by
  rw [← evaluate_tensor g (blocks hc), ← evaluate_tensor f (blocks hc), h]
  simp only [evaluate, Pi.smul_apply, smul_eq_mul, Finset.prod_mul_distrib,
    Finset.prod_const, Finset.card_univ, Fintype.card_fin]

theorem prod_eq {f g : X → ℂ} (h : tensor g = tensor f)
    (hc : 4 ∣ Fintype.card I) (z : I → X) :
    (∏ i, g (z i)) = ∏ i, f (z i) := by
  obtain ⟨q, hq⟩ := hc
  simpa using prod_scale (a := 1) (f := f) (g := g) (by rwa [one_smul]) hq z

/-- Sharp for all domains, with necessity already witnessed on a singleton. -/
theorem universal_iff (I : Type*) [Fintype I] :
    (∀ (X : Type) (f g : X → ℂ), tensor g = tensor f →
      ∀ z : I → X, (∏ i, g (z i)) = ∏ i, f (z i)) ↔ 4 ∣ Fintype.card I := by
  constructor
  · intro h
    have ht : tensor (fun _ : Unit => Complex.I) = tensor (fun _ => 1) := by
      funext x
      simp [tensor, Complex.I_pow_four]
    apply (Complex.isPrimitiveRoot_I.pow_eq_one_iff_dvd _).mp
    simpa using h Unit _ _ ht (fun _ => ())
  · exact fun hc _ _ _ h z => prod_eq h hc z

theorem matrix_scale {f g : X → ℂ} {a : ℂ} (h : tensor g = a • tensor f)
    {N N' : ℕ} (hc : N * N' = 4 * q) (z : Fin N' → Fin N → X) :
    (∏ i, ∏ j, g (z i j)) = a ^ q * ∏ i, ∏ j, f (z i j) := by
  have he : Fintype.card (Fin N' × Fin N) = 4 * q := by
    rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_fin, mul_comm, hc]
  simpa only [Fintype.prod_prod_type] using prod_scale h he (fun p => z p.1 p.2)

theorem step_size (b d j : ℕ) :
    (2*b + j*(2*d+1+1)) * (2*b + (j+1)*(2*d+1+1)) =
      4 * ((b + j*(d+1)) * (b + (j+1)*(d+1))) := by ring

#print axioms evaluate_tensor
#print axioms independent
#print axioms prod_scale
#print axioms prod_eq
#print axioms universal_iff
#print axioms matrix_scale
#print axioms step_size

end FourthTensor
