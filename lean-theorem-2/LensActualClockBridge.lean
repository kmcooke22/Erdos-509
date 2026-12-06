import LensProfileAnalytic
import ClockSubstitution

namespace Lemniscate22
open Set
noncomputable section

theorem extendedLensPerimeter_eq {θ : ℝ} (hθ : θ ∈ Ioo 0 (Real.pi/2)) :
    extendedLensPerimeter θ = lensPerimeter θ := by
  unfold extendedLensPerimeter lensPerimeter
  rw [Real.sinc_of_ne_zero hθ.1.ne']
  have hs := (Real.sin_pos_of_pos_of_lt_pi hθ.1 (by linarith [hθ.2,Real.pi_pos])).ne'
  field_simp

theorem actualLensClock_eq_angularClock {θ : ℝ} (hθ : θ ∈ Icc 0 (Real.pi/2)) :
    sideGrowthClock (normalizedLensRate actualLensPerimeterProfile) (extendedLensArea θ) =
      angularClock θ := by
  let f := sideGrowthClock (normalizedLensRate actualLensPerimeterProfile)
  have H (x : ℝ) := sideGrowthClock_hasDerivAt
    (normalizedLensRate_continuous actualLensPerimeterProfile_continuous
      actualLensPerimeterProfile_saturation)
    (normalizedLensRate_pos (fun y _ => actualLensPerimeterProfile_pos y)) x
  have C : Continuous f := continuous_iff_continuousAt.mpr (fun x => (H x).continuousAt)
  apply angular_clock_eq_of_parametric (F := f ∘ extendedLensArea)
    (C.comp_continuousOn extendedLensArea_continuousOn) _ _ θ hθ
  · change f (extendedLensArea 0) = 0
    rw [extendedLensArea_zero]
    simp [f,sideGrowthClock]
  · intro x hx
    have hsin := (Real.sin_pos_of_pos_of_lt_pi hx.1 (by linarith [hx.2,Real.pi_pos])).ne'
    have E : extendedLensArea =ᶠ[nhds x] lensArea := by
      filter_upwards [lt_mem_nhds hx.1,gt_mem_nhds (show x<Real.pi by linarith [hx.2,Real.pi_pos])]
        with y hy0 hyπ
      exact extendedLensArea_eq y hy0 (Real.sin_pos_of_pos_of_lt_pi hy0 hyπ).ne'
    have D := (H (extendedLensArea x)).comp x ((lensArea_hasDerivAt hsin).congr_of_eventuallyEq E)
    have L : extendedLensArea x ≤ Real.pi := by
      have h := extendedLensArea_strictMonoOn.monotoneOn (Ioo_subset_Icc_self hx)
        (right_mem_Icc.mpr (by positivity)) hx.2.le
      rwa [extendedLensArea_top] at h
    unfold normalizedLensRate at D
    rw [if_pos L,actualLensProfile_at_angle (Ioo_subset_Icc_self hx),extendedLensPerimeter_eq hx,
      inv_div] at D
    exact D

theorem actualLensClock_saturation_eq_angular :
    sideGrowthClock (normalizedLensRate actualLensPerimeterProfile) Real.pi =
      angularClock (Real.pi/2) := by
  simpa only [extendedLensArea_top] using
    (actualLensClock_eq_angularClock (right_mem_Icc.mpr (by positivity : (0:ℝ)≤Real.pi/2)))

end
end Lemniscate22
#print axioms Lemniscate22.actualLensClock_eq_angularClock
#print axioms Lemniscate22.actualLensClock_saturation_eq_angular
