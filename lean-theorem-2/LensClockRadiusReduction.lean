import AnalyticConstant
import LensActualClockBridge

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ENNReal
noncomputable section

/-- The paper's numerical constant is the clock's exact saturation value.
The remaining input is geometric: the lens perimeter lower bound and an
area-capacity bound, not another numerical approximation. -/
theorem polynomial_full_mass_radius_le_saturation_of_geometry (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {B r : ℝ} (hr : 0<r) (x : ℂ)
    (hB : saturationTime≤B)
    (hmass : rootCountIn P (polynomialUpperBandComponent P P.natDegree B x) 0=P.natDegree)
    (ht0 : 0≤saturationTime)
    (hgeom :
      let U := polynomialUpperBandComponent P P.natDegree B x
      ∀ t ∈ Ioo 0 saturationTime, Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P →
        (2*Real.pi)*scaledLensRate actualLensPerimeterProfile r
            (polynomialRestrictedLogSublevelArea P P.natDegree U t) ≤
        ((Measure.hausdorffMeasure 1 (U ∩ frontier
          {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal)^2)
    (harea : polynomialRestrictedLogSublevelArea P P.natDegree
      (polynomialUpperBandComponent P P.natDegree B x) saturationTime ≤
        Real.pi*(Real.exp saturationTime)^2) : r≤Real.exp saturationTime := by
  have hn : (0:ℝ)<P.natDegree := by exact_mod_cast hd
  have TP : sideGrowthClock (normalizedLensRate actualLensPerimeterProfile) Real.pi = saturationTime :=
    actualLensClock_saturation_eq_angular
  have htime : sideGrowthClock (normalizedLensRate actualLensPerimeterProfile) Real.pi ≤
      (saturationTime-0)/((rootCountIn P (polynomialUpperBandComponent P P.natDegree B x) 0:ℝ)/P.natDegree) := by
    rw [TP, hmass, div_self hn.ne', sub_zero, div_one]
  have hmp : 0 < rootCountIn P (polynomialUpperBandComponent P (P.natDegree : ℝ) B x) 0 := by
    rw [hmass]
    exact hd
  have H := polynomial_green_fixed_side_radius_at_saturation P hm hd hn ht0 hB hr x
    actualLensPerimeterProfile_continuous actualLensPerimeterProfile_saturation
    (fun z _ => actualLensPerimeterProfile_pos z) hmp hgeom htime harea
  exact H

theorem polynomial_full_mass_radius_lt_24_of_geometry (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {B r : ℝ} (hr : 0<r) (x : ℂ)
    (hB : saturationTime≤B)
    (hmass : rootCountIn P (polynomialUpperBandComponent P P.natDegree B x) 0=P.natDegree)
    (hgeom :
      let U := polynomialUpperBandComponent P P.natDegree B x
      ∀ t ∈ Ioo 0 saturationTime, Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P →
        (2*Real.pi)*scaledLensRate actualLensPerimeterProfile r
            (polynomialRestrictedLogSublevelArea P P.natDegree U t) ≤
        ((Measure.hausdorffMeasure 1 (U ∩ frontier
          {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal)^2)
    (harea : polynomialRestrictedLogSublevelArea P P.natDegree
      (polynomialUpperBandComponent P P.natDegree B x) saturationTime ≤
        Real.pi*(Real.exp saturationTime)^2) : r<12/5 := by
  have ht0 : 0≤saturationTime := by
    rw [show saturationTime = sideGrowthClock (normalizedLensRate actualLensPerimeterProfile) Real.pi
      from actualLensClock_saturation_eq_angular.symm]
    exact sideGrowthClock_nonneg
      (normalizedLensRate_pos (fun y _ => actualLensPerimeterProfile_pos y)) Real.pi_pos.le
  exact (polynomial_full_mass_radius_le_saturation_of_geometry P hm hd hr x hB hmass ht0 hgeom harea).trans_lt
    lens_saturation_factor_lt_24

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_full_mass_radius_le_saturation_of_geometry

#print axioms Lemniscate22.polynomial_full_mass_radius_lt_24_of_geometry
