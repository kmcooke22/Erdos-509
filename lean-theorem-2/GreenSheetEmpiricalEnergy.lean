import GreenSheetEmpiricalFlux
import GreenContourEnergy
open scoped Polynomial ComplexConjugate BigOperators
namespace Lemniscate22
open Set Complex Real Polynomial Function
noncomputable section

theorem green_sheet_empirical_energy {P : ℂ[X]} (hm : P.Monic) (hd : 0<P.natDegree)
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
    (2*π) * ((empiricalCenterCount A U:ℝ)/Fintype.card κ -
        (rootCountIn P U 0:ℝ)/P.natDegree)^2/(minimalPeriod σ i:ℝ) ≤
      ∫ θ in Ioc (0:ℝ) R, ‖empiricalSignedCircleField A B r (γ θ)‖^2*‖D θ‖^2 := by
  classical
  intro U γ D R
  have hm₀ : 0 < minimalPeriod σ i :=
    minimalPeriod_pos_of_mem_periodicPts (σ.injective.mem_periodicPts i)
  have hc : Continuous γ := (F i).continuous.comp (continuous_const.prodMk continuous_id)
  have hD : Continuous D := by
    unfold D greenSheetAngleDerivative
    exact continuous_const.mul ((P.continuous.comp hc).div
      (P.derivative.continuous.comp hc) (fun θ => hr i (t,θ)))
  have H (j : κ ⊕ Fin (P.natDegree*k)) (θ : ℝ) :
      r < ‖γ θ - Sum.elim A B j‖ := by
    cases j with
    | inl a => exact hsepA a θ
    | inr b => exact hsepB b θ
  have hG : Continuous (fun θ => empiricalSignedCircleField A B r (γ θ)) := by
    unfold empiricalSignedCircleField signedCircleField
    apply continuous_finsetSum
    intro j hj
    have hd : Continuous (fun θ => conj (γ θ - Sum.elim A B j)) :=
      continuous_conj.comp (hc.sub continuous_const)
    have hn (θ : ℝ) : conj (γ θ - Sum.elim A B j) ≠ 0 := by
      apply norm_pos_iff.mp
      rw [norm_conj]
      exact h₀.trans_lt (H j θ)
    simp_rw [circleChargeField, if_pos (H j _)]
    exact continuous_const.mul (hd.inv₀ hn)
  exact green_contour_energy_of_flux (by exact_mod_cast hm₀)
    hG.continuousOn hD.continuousOn
    (green_sheet_empirical_flux hm hd hn F he hi hf hr σ hσ s t hst hs ht ht₀ hx i hU
      A hk B hB h₀ hsepA hsepB)
end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_empirical_energy
