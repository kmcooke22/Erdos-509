import CircleChargeRadialFTC
open scoped ComplexConjugate BigOperators
namespace Lemniscate22
open Complex Set MeasureTheory Metric Real
noncomputable section

def chargeDot (w u : ℂ) : ℝ := w.re*u.re+w.im*u.im

def signedCirclePotential {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) (r : ℝ) (z : ℂ) : ℝ :=
  ∑ i ∈ s, q i * circleChargeLogPotential (a i) r z

theorem circleCharge_line_integrable (a b u : ℂ) {r : ℝ} (hr : 0<r)
    (L R : ℝ) :
    IntervalIntegrable (fun t : ℝ => chargeDot (circleChargeField a r (b + (t : ℂ)*u)) u)
      volume L R := by
  have hmeas : Measurable (fun t : ℝ => circleChargeField a r (b + (t : ℂ)*u)) :=
    (measurable_circleChargeField a r).comp (by fun_prop)
  have hm := ((continuous_re.measurable.comp hmeas).mul_const u.re).add
    ((continuous_im.measurable.comp hmeas).mul_const u.im)
  refine IntervalIntegrable.mono_fun'
    (g := fun _ : ℝ => r⁻¹*(|u.re|+|u.im|)) intervalIntegrable_const ?_ ?_
  · exact hm.aestronglyMeasurable
  · filter_upwards with t
    rw [Real.norm_eq_abs,chargeDot]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul,mul_add]
    gcongr
    · exact (abs_re_le_norm _).trans (norm_circleChargeField_le _ _ hr)
    · exact (abs_im_le_norm _).trans (norm_circleChargeField_le _ _ hr)

theorem signedCircle_line_ftc {ι : Type*} (s : Finset ι) (a : ι → ℂ)
    (q : ι → ℝ) (b u : ℂ) (hu : u ≠ 0) {r : ℝ} (hr : 0<r) (L R : ℝ) :
    (∫ t in L..R, chargeDot (signedCircleField s a q r (b + (t : ℂ)*u)) u) =
      signedCirclePotential s a q r (b + (R : ℂ)*u) -
      signedCirclePotential s a q r (b + (L : ℂ)*u) := by
  have hdot (z : ℂ) : chargeDot (signedCircleField s a q r z) u =
      ∑ i ∈ s, q i * chargeDot (circleChargeField (a i) r z) u := by
    simp only [chargeDot,signedCircleField,re_sum,im_sum,mul_re,mul_im,ofReal_re,ofReal_im,
      zero_mul,sub_zero,zero_add,Finset.sum_mul,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  simp_rw [hdot]
  rw [intervalIntegral.integral_finsetSum]
  · unfold signedCirclePotential
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [intervalIntegral.integral_const_mul, ← mul_sub]
    congr 1
    simpa only [chargeDot] using circleCharge_line_ftc (a i) b u hu hr L R
  · exact fun i hi => (circleCharge_line_integrable (a i) b u hr L R).const_mul (q i)

/-- From a sufficiently large circle, each interior charge has the same mean
potential, irrespective of the location of its center. -/
theorem circleAverage_charge_far (a b : ℂ) {r R : ℝ}
    (hr : 0<r) (hR : ‖a-b‖+r ≤ R) :
    circleAverage (circleChargeLogPotential a r) b R = Real.log R := by
  have hRpos : 0<R := hr.trans_le ((le_add_of_nonneg_left (norm_nonneg (a-b))).trans hR)
  calc
    _ = circleAverage (fun w : ℂ => Real.log ‖w-a‖) b R := by
      apply circleAverage_congr_sphere
      intro z hz
      have hzR : ‖z-b‖ = R := by
        simpa only [dist_eq_norm,abs_of_pos hRpos] using mem_sphere.mp hz
      have ht : ‖z-b‖ ≤ ‖z-a‖ + ‖a-b‖ := by
        simpa only [sub_add_sub_cancel] using norm_add_le (z-a) (a-b)
      rw [circleChargeLogPotential, max_eq_right (by linarith)]
    _ = circleChargeLogPotential a R b :=
      circleAverage_log_norm_sub_eq_charge a b hRpos
    _ = _ := by
      have hb : ‖b-a‖ ≤ R := by rw [norm_sub_rev]; linarith
      simp only [circleChargeLogPotential,max_eq_left hb]

end
end Lemniscate22
#print axioms Lemniscate22.signedCircle_line_ftc
#print axioms Lemniscate22.circleAverage_charge_far
