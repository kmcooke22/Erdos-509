import PolynomialGreenArclength

namespace Lemniscate22
open Set Complex MeasureTheory
open scoped ENNReal

noncomputable section

def circularArcParam (c : ℂ) (R t : ℝ) : ℂ := c + (R:ℂ) * Complex.exp ((t:ℂ)*I)

set_option backward.isDefEq.respectTransparency false in
theorem circularArcParam_hasDerivAt (c : ℂ) (R t : ℝ) :
    HasDerivAt (circularArcParam c R) ((R:ℂ)*(Complex.exp ((t:ℂ)*I)*I)) t := by
  unfold circularArcParam
  have H := ((Complex.ofRealCLM.hasDerivAt (x := t)).mul_const I).cexp
  simpa only [circularArcParam, Complex.ofRealCLM_apply, Complex.ofReal_one, one_mul] using ((H.const_mul (R:ℂ)).const_add c)

theorem circularArc_length (c : ℂ) {R a b : ℝ} (hR : 0 < R) (hab : a ≤ b)
    (hshort : b-a < 2*Real.pi) :
    Measure.hausdorffMeasure 1 ((circularArcParam c R) '' Icc a b) =
      ENNReal.ofReal (R*(b-a)) := by
  have hinj : InjOn (circularArcParam c R) (Icc a b) := by
    intro x hx y hy E
    have H := mul_left_cancel₀ (Complex.ofReal_ne_zero.mpr hR.ne')
      (add_left_cancel E)
    have S : greenLevelTarget 0 0 x = greenLevelTarget 0 0 y := by
      simpa [greenLevelTarget] using H
    obtain ⟨k,hk⟩ := green_target_eq_angle_diff_turn S
    have hk0 : k=0 := by
      rcases lt_trichotomy k 0 with h | h | h
      · have hk' : (k:ℝ) ≤ -1 := by exact_mod_cast (show k≤-1 by omega)
        have A := mul_le_mul_of_nonneg_right hk' (by positivity : (0:ℝ) ≤ 2*Real.pi)
        linarith [hx.1,hy.2]
      · exact h
      · have hk' : (1:ℝ) ≤ (k:ℝ) := by exact_mod_cast (show 1≤k by omega)
        have A := mul_le_mul_of_nonneg_right hk' (by positivity : (0:ℝ) ≤ 2*Real.pi)
        linarith [hx.2,hy.1]
    simpa [hk0] using hk
  have hv : Continuous (fun t : ℝ => (R:ℂ)*(Complex.exp ((t:ℂ)*I)*I)) := by fun_prop
  have H := complex_arc_hausdorff_eq_speed_integral hab (circularArcParam_hasDerivAt c R) hv hinj
  rw [H]
  have K (t : ℝ) : ‖(R:ℂ)*(Complex.exp ((t:ℂ)*I)*I)‖ = R := by
    simp [norm_mul,Complex.norm_exp,Complex.mul_re,abs_of_pos hR]
  simp_rw [K,intervalIntegral.integral_const,smul_eq_mul,mul_comm]

end
end Lemniscate22
#print axioms Lemniscate22.circularArc_length
