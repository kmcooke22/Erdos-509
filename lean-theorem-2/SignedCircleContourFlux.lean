import ContourIndexLocal
import SignedCircleRadialFTC
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Set Complex MeasureTheory
noncomputable section

theorem circleCharge_normal_dot (a z D : ℂ) {r : ℝ} (h : r < ‖z-a‖) :
    chargeDot (circleChargeField a r z) (-Complex.I*D) = (D/(z-a)).im := by
  rw [circleChargeField,if_pos h,chargeDot]
  simp only [Complex.mul_re,Complex.mul_im,Complex.neg_re,Complex.neg_im,
    Complex.I_re,Complex.I_im,neg_zero,zero_mul,zero_sub,zero_add,neg_neg,
    Complex.inv_re,Complex.inv_im,Complex.conj_re,Complex.conj_im,Complex.normSq_conj,
    Complex.div_im]
  ring

theorem signedCircle_contour_flux {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) {r L R : ℝ} (γ D : ℝ → ℂ) (hLR : L ≤ R)
    (hc : ContinuousOn γ (Icc L R)) (hD : ContinuousOn D (Icc L R)) (hr : 0≤r)
    (hsep : ∀ i ∈ s, ∀ t ∈ Icc L R, r < ‖γ t-a i‖) :
    (∫ t in L..R, chargeDot (signedCircleField s a q r (γ t)) (-Complex.I*D t)) =
      ∑ i ∈ s, q i * (contourKernelIntegral γ D L R (a i)).im := by
  have h1 (i : ι) (hi : i ∈ s) :
      IntervalIntegrable (fun t => D t / (γ t-a i)) volume L R := by
    exact (hD.div (hc.sub continuous_const.continuousOn)
      (fun t ht => norm_pos_iff.mp (hr.trans_lt (hsep i hi t ht)))).intervalIntegrable_of_Icc hLR
  have he (t : ℝ) (ht : t ∈ Icc L R) :
      chargeDot (signedCircleField s a q r (γ t)) (-Complex.I*D t) =
        ∑ i ∈ s, q i * (D t/(γ t-a i)).im := by
    unfold chargeDot signedCircleField
    simp only [re_sum,im_sum,mul_re,mul_im,ofReal_re,ofReal_im,zero_mul,sub_zero,Finset.sum_mul,
      ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    have H := circleCharge_normal_dot (a i) (γ t) (D t) (hsep i hi t ht)
    change _ = q i * (D t/(γ t-a i)).im
    rw [← H,chargeDot]
    simp only [Complex.mul_re,Complex.mul_im,Complex.neg_re,Complex.neg_im,
      Complex.I_re,Complex.I_im,neg_zero,zero_mul,zero_sub,zero_add,neg_neg]
    ring
  rw [intervalIntegral.integral_congr (show EqOn _ _ (uIcc L R) from fun t ht =>
    he t (by simpa only [uIcc_of_le hLR] using ht))]
  rw [intervalIntegral.integral_finsetSum]
  · exact Finset.sum_congr rfl fun i hi => by
      rw [intervalIntegral.integral_const_mul,contourKernelIntegral]
      congr 1
      exact Complex.imCLM.intervalIntegral_comp_comm (h1 i hi)
  · intro i hi
    exact ((continuous_im.comp_continuousOn (hD.div (hc.sub continuous_const.continuousOn)
      (fun t ht => norm_pos_iff.mp (hr.trans_lt (hsep i hi t ht))))).intervalIntegrable_of_Icc hLR).const_mul (q i)

end
end Lemniscate22
#print axioms Lemniscate22.signedCircle_contour_flux
