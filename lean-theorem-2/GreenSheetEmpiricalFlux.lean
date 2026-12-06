import GreenSheetSignedFlux
import EmpiricalChargeComponentMass
open scoped Polynomial BigOperators
namespace Lemniscate22
open Set Complex Real Polynomial Function
noncomputable section

/-- Exact contour flux for the empirical charge field used in the energy
witness. The reference term is precisely the fraction of P-roots on that
branch, independently of how many unit targets were used. -/
theorem green_sheet_empirical_flux {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
    {a b n : ℝ} (hn : 0<n) {ι : Type*} [Finite ι]
    (F : ι → C(GreenStrip a b,ℂ)) (he : ∀ i s,P.eval (F i s)=greenStripTarget n a b s)
    (hi : ∀ s,Injective (fun i => F i s))
    (hf : ∀ s z,P.eval z=greenStripTarget n a b s → ∃ i,F i s=z)
    (hr : ∀ i s,P.derivative.eval (F i s) ≠ 0)
    (σ : Equiv.Perm ι)
    (hσ : ∀ i (u : Ioo a b) θ, F i (u,θ+2*Real.pi)=F (σ i) (u,θ))
    (s t : Ioo a b) (hst : s.val<t.val)
    (hs : Real.exp (n*s.val) ∉ criticalNormValues P)
    (ht : Real.exp (n*t.val) ∉ criticalNormValues P)
    (ht₀ : 0<t.val)
    {x : ℂ} (hx : ‖P.eval x‖ < Real.exp (n*t.val))
    (i : ι) (hU : frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x)
      = range (fun θ => F i (t,θ)))
    {κ : Type*} [Fintype κ] (A : κ → ℂ) {k : ℕ} (hk : 0<k)
    (B : Fin (P.natDegree*k) → ℂ)
    (hB : polynomialUnitCharge P k = ∏ j, (X-C (B j)))
    {r : ℝ} (h₀ : 0 ≤ r)
    (hsepA : ∀ j, ∀ θ : ℝ, r < ‖F i (t,θ)-A j‖)
    (hsepB : ∀ j, ∀ θ : ℝ, r < ‖F i (t,θ)-B j‖) :
    let U := connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x
    let γ : ℝ → ℂ := fun θ => F i (t,θ)
    let D := greenSheetAngleDerivative (P := P) (F i) t
    let R : ℝ := (minimalPeriod σ i:ℝ)*(2*π)
    (∫ θ in 0..R, chargeDot (empiricalSignedCircleField A B r (γ θ)) (-Complex.I*D θ)) =
      (2*π) * ((empiricalCenterCount A U:ℝ)/Fintype.card κ -
        (rootCountIn P U 0:ℝ)/P.natDegree) := by
  classical
  intro U γ D R
  unfold empiricalSignedCircleField
  have hsep : ∀ j ∈ (Finset.univ : Finset (κ ⊕ Fin (P.natDegree*k))), ∀ θ : ℝ,
      r < ‖F i (t,θ)-Sum.elim A B j‖ := by
    intro j hj θ
    cases j with
    | inl a => exact hsepA a θ
    | inr b => exact hsepB b θ
  rw [green_sheet_signed_charge_flux hd hn F he hi hf hr σ hσ s t hst hs ht hx i hU
    Finset.univ (Sum.elim A B) (empiricalChargeWeights _ _) h₀ hsep]
  change _ = _
  rw [empirical_mass_fin A B U,Fintype.card_fin]
  have hρ : 1 < Real.exp (n*t.val) := Real.one_lt_exp_iff.mpr (mul_pos hn ht₀)
  rw [empirical_reference_mass hm hd hρ hk x B hB]

end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_empirical_flux
