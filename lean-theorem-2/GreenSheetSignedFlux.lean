import GreenSheetNormalizedIndex
import SignedCircleContourFlux
open scoped Polynomial BigOperators
namespace Lemniscate22
open Set Complex Real Polynomial Function
noncomputable section

/-- The outward flux through an actual regular contour equals the signed
mass of the enclosed charge centers, as all rims miss the contour. -/
theorem green_sheet_signed_charge_flux {P : ℂ[X]} (hd : 0<P.natDegree)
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
    {x : ℂ} (hx : ‖P.eval x‖ < Real.exp (n*t.val))
    (i : ι) (hU : frontier (connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x)
      = range (fun θ => F i (t,θ)))
    {κ : Type*} (J : Finset κ) (w : κ → ℂ) (q : κ → ℝ) {r : ℝ} (h₀ : 0 ≤ r)
    (hsep : ∀ j ∈ J, ∀ θ : ℝ, r < ‖F i (t,θ)-w j‖) :
    let U := connectedComponentIn {w : ℂ | ‖P.eval w‖ < Real.exp (n*t.val)} x
    letI : DecidablePred (· ∈ U) := Classical.decPred _
    let γ : ℝ → ℂ := fun θ => F i (t,θ)
    let D := greenSheetAngleDerivative (P := P) (F i) t
    let R : ℝ := (minimalPeriod σ i:ℝ)*(2*π)
    (∫ θ in 0..R, chargeDot (signedCircleField J w q r (γ θ)) (-Complex.I*D θ)) =
      (2*π) * ∑ j ∈ J, if w j ∈ U then q j else 0 := by
  classical
  intro U γ D R
  have hR : 0 ≤ R := by dsimp [R]; positivity
  have hc : Continuous γ := (F i).continuous.comp (continuous_const.prodMk continuous_id)
  have hD : Continuous D := by
    unfold D greenSheetAngleDerivative
    exact continuous_const.mul ((P.continuous.comp hc).div
      (P.derivative.continuous.comp hc) (fun θ => hr i (t,θ)))
  rw [signedCircle_contour_flux J w q γ D hR hc.continuousOn hD.continuousOn h₀
    (fun j hj θ _ => hsep j hj θ),Finset.mul_sum]
  refine Finset.sum_congr rfl fun j hj => ?_
  have hjw : w j ∉ range γ := by
    rintro ⟨θ,hθ⟩
    have H := hsep j hj θ
    rw [show F i (t,θ) = w j from hθ,sub_self,norm_zero] at H
    exact H.not_ge h₀
  have H := green_sheet_normalized_index hd hn F he hi hf hr σ hσ s t hst hs ht hx i hU (w j) hjw
  change contourKernelIntegral γ D 0 R (w j) =
    (if w j ∈ U then ((2*π : ℝ):ℂ)*Complex.I else 0) at H
  rw [H]
  split_ifs <;> simp [Complex.mul_im,mul_comm]

end
end Lemniscate22
#print axioms Lemniscate22.green_sheet_signed_charge_flux
