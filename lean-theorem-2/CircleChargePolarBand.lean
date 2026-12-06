import SignedCircleMean
import Mathlib.MeasureTheory.Integral.Prod
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Complex Real Set MeasureTheory Metric
noncomputable section

def chargeUnit (θ : ℝ) : ℂ := (Real.cos θ : ℂ) + (Real.sin θ : ℂ)*Complex.I

theorem norm_chargeUnit (θ : ℝ) : ‖chargeUnit θ‖ = 1 := by
  have H := Real.sin_sq_add_cos_sq θ
  have H' : normSq (chargeUnit θ) = 1 := by
    simp only [chargeUnit,normSq_add_mul_I]
    linarith
  rw [normSq_eq_norm_sq] at H'
  nlinarith [norm_nonneg (chargeUnit θ)]

def chargeBand (r R : ℝ) : Set ℂ := {z : ℂ | ‖z‖ ∈ Ioc r R}

theorem chargeBand_polar_integral (f : ℂ → ℝ) {r R : ℝ} (hr : 0<r)
    (hi : IntegrableOn (fun p : ℝ × ℝ => p.1 * f ((p.1 : ℂ)*chargeUnit p.2))
      (Ioc r R ×ˢ Ioo (-π) π)) :
    (∫ z in chargeBand r R, f z) =
      ∫ θ in Ioo (-π) π, ∫ t in Ioc r R, t * f ((t : ℂ)*chargeUnit θ) := by
  let F : ℝ × ℝ → ℝ := fun p => p.1 * f ((p.1 : ℂ)*chargeUnit p.2)
  let h : ℂ → ℝ := (chargeBand r R).indicator f
  have hm : MeasurableSet (chargeBand r R) := measurableSet_Ioc.preimage continuous_norm.measurable
  rw [← integral_indicator hm]
  change (∫ z, h z) = _
  rw [← Complex.integral_comp_polarCoord_symm h]
  have heq : (fun p : ℝ × ℝ => p.1 • h (Complex.polarCoord.symm p)) =ᵐ[
       volume.restrict Complex.polarCoord.target] (Ioc r R ×ˢ Ioo (-π) π).indicator F := by
    change ∀ᵐ p ∂volume.restrict Complex.polarCoord.target,
      p.1 • h (Complex.polarCoord.symm p) = (Ioc r R ×ˢ Ioo (-π) π).indicator F p
    rw [ae_restrict_iff' (Complex.polarCoord.open_target.measurableSet)]
    filter_upwards with p hp
    rcases (show p.1 ∈ Ioi (0 : ℝ) ∧ p.2 ∈ Ioo (-π) π from hp) with ⟨hρ,hθ⟩
    have hnorm : ‖Complex.polarCoord.symm p‖ = p.1 := by
      rw [Complex.norm_polarCoord_symm,abs_of_pos hρ]
    have hpoint : (Complex.polarCoord.symm p) = (p.1 : ℂ)*chargeUnit p.2 := by
      rw [Complex.polarCoord_symm_apply,chargeUnit]
    by_cases hx : p.1 ∈ Ioc r R
    · have hA : Complex.polarCoord.symm p ∈ chargeBand r R := by
        simpa only [chargeBand,mem_setOf_eq,hnorm] using hx
      rw [indicator_of_mem (show p ∈ Ioc r R ×ˢ Ioo (-π) π from ⟨hx,hθ⟩)]
      rw [show h (Complex.polarCoord.symm p) = f (Complex.polarCoord.symm p) from indicator_of_mem hA _]
      simp only [hpoint,smul_eq_mul,F]
    · have hA : Complex.polarCoord.symm p ∉ chargeBand r R := by
        simpa only [chargeBand,mem_setOf_eq,hnorm] using hx
      rw [indicator_of_notMem (fun hp' : p ∈ Ioc r R ×ˢ Ioo (-π) π => hx hp'.1)]
      simp only [h,indicator_of_notMem hA,smul_zero]
  change (∫ p in Complex.polarCoord.target, p.1 • h (Complex.polarCoord.symm p)) = _
  rw [integral_congr_ae heq, setIntegral_indicator (by measurability), inter_eq_right.mpr]
  · have hi' : IntegrableOn F (Ioc r R ×ˢ Ioo (-π) π)
        ((volume : Measure ℝ).prod volume) := by simpa [← Measure.volume_eq_prod] using hi
    rw [Measure.volume_eq_prod, ← setIntegral_prod_swap, setIntegral_prod]
    · rfl
    · exact hi'.swap
  · intro p hp
    exact ⟨hr.trans hp.1.1,hp.2⟩

end
end Lemniscate22
#print axioms Lemniscate22.chargeBand_polar_integral
