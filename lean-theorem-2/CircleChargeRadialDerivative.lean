import CircleChargeField
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
open scoped ComplexConjugate
namespace Lemniscate22
open Complex Filter Topology
noncomputable section

/-- The derivative of the truncated logarithm along a line, away from its rim. -/
theorem hasDerivAt_circleCharge_along_line (a b u : ℂ)
    {r t : ℝ} (hr : 0<r) (hne : ‖b + (t : ℂ)*u-a‖ ≠ r) :
    HasDerivAt (fun x : ℝ => circleChargeLogPotential a r (b + (x : ℂ)*u))
      ((circleChargeField a r (b + (t : ℂ)*u)).re * u.re +
        (circleChargeField a r (b + (t : ℂ)*u)).im * u.im) t := by
  let w : ℝ → ℂ := fun x => b + (x : ℂ)*u-a
  have hre : HasDerivAt (fun x : ℝ => (w x).re) u.re t := by
    simpa [w,add_re,sub_re,mul_re] using
      (((hasDerivAt_id t).mul_const u.re).const_add b.re).sub_const a.re
  have him : HasDerivAt (fun x : ℝ => (w x).im) u.im t := by
    simpa [w,add_im,sub_im,mul_im,add_comm] using
      (((hasDerivAt_id t).mul_const u.im).const_add b.im).sub_const a.im
  have hc : Continuous (fun x => ‖w x‖) := by
    dsimp [w]
    fun_prop
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · rw [circleChargeField, if_neg (not_lt.mpr hlt.le)]
    simp only [zero_re,zero_im,zero_mul,zero_add]
    refine (hasDerivAt_const t (Real.log r)).congr_of_eventuallyEq ?_
    filter_upwards [hc.continuousAt.eventually_lt continuousAt_const hlt] with x hx
    exact congrArg Real.log (max_eq_left hx.le)
  · have hw : w t ≠ 0 := norm_pos_iff.mp (hr.trans hgt)
    have hn : HasDerivAt (fun x => normSq (w x))
        (u.re * (w t).re + (w t).re * u.re + (u.im * (w t).im + (w t).im * u.im)) t := by
      have H := (hre.mul hre).add (him.mul him)
      change HasDerivAt (fun x => (w x).re * (w x).re + (w x).im * (w x).im) _ _ at H
      simpa only [normSq_apply] using H
    have hh := (hn.log ((normSq_pos.mpr hw).ne')).const_mul (1/2 : ℝ)
    have he : (fun x => (1/2 : ℝ) * Real.log (normSq (w x))) =ᶠ[𝓝 t]
        (fun x => circleChargeLogPotential a r (b + (x : ℂ)*u)) := by
      filter_upwards [continuousAt_const.eventually_lt hc.continuousAt hgt] with x hx
      change (1/2 : ℝ) * Real.log (normSq (w x)) = Real.log (max r ‖w x‖)
      rw [max_eq_right hx.le, normSq_eq_norm_sq, Real.log_pow]
      ring
    rw [circleChargeField, if_pos hgt]
    change HasDerivAt _ (((conj (w t))⁻¹).re * u.re + ((conj (w t))⁻¹).im * u.im) t
    have Eq : (1 / 2 : ℝ) * ((u.re * (w t).re + (w t).re * u.re +
        (u.im * (w t).im + (w t).im * u.im)) / normSq (w t)) =
          ((conj (w t))⁻¹).re * u.re + ((conj (w t))⁻¹).im * u.im := by
      rw [Complex.inv_re,Complex.inv_im,Complex.conj_re,Complex.conj_im,Complex.normSq_conj]
      ring
    rw [← Eq]
    exact hh.congr_of_eventuallyEq he.symm
end
end Lemniscate22
#print axioms Lemniscate22.hasDerivAt_circleCharge_along_line
