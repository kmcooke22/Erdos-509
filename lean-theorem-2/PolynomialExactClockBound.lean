import PolynomialIsoperimetryVerified
import LensClockExactProduct

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ENNReal
noncomputable section

theorem polynomial_radius_le_exact_product_of_lens_geometry (P : ℂ[X]) (hm : P.Monic)
    (hd : 0<P.natDegree) {r : ℝ} (hr : 0<r)
    (hpieces : ∀ t ∈ Ioo 0 saturationTime,
      Real.exp ((P.natDegree:ℝ)*t) ∉ criticalNormValues P →
      Nonempty (LensComponentData r (polynomialLogSublevelArea P P.natDegree t)
        (Measure.hausdorffMeasure 1 (frontier
          {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)})).toReal))
    :
    r ≤ ∏' i : ℕ, statedLensConstantFactor i := by
  rw [← lens_exact_stated_product]
  have harea := polynomial_polya_area_verified P hm hd saturationTime
  obtain ⟨B,hB,hsub,hmass⟩ := polynomial_obtain_full_mass_upper_side P hd
    (show (0:ℝ)<P.natDegree by exact_mod_cast hd) saturationTime
  let U := polynomialUpperBandComponent P P.natDegree B 0
  have HA (t : ℝ) (ht : t ≤ saturationTime) :
      polynomialRestrictedLogSublevelArea P P.natDegree U t = polynomialLogSublevelArea P P.natDegree t := by
    unfold polynomialRestrictedLogSublevelArea polynomialLogSublevelArea
    rw [inter_eq_right.mpr (hsub t ht)]
  have HL (t : ℝ) (ht : t ≤ saturationTime) :
      U ∩ frontier {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)} =
          frontier {z : ℂ | ‖P.eval z‖≤Real.exp ((P.natDegree:ℝ)*t)} := by
    have hc := (isCompact_polynomial_norm_sublevel P hd (Real.exp ((P.natDegree:ℝ)*t))).isClosed
    exact inter_eq_right.mpr ((hc.frontier_subset).trans (hsub t ht))
  have ht0 : 0 ≤ saturationTime := by
    rw [show saturationTime = sideGrowthClock (normalizedLensRate actualLensPerimeterProfile) Real.pi from actualLensClock_saturation_eq_angular.symm]
    exact sideGrowthClock_nonneg
      (normalizedLensRate_pos (fun y _ => actualLensPerimeterProfile_pos y)) Real.pi_pos.le
  apply polynomial_full_mass_radius_le_saturation_of_geometry P hm hd hr 0 hB.le hmass ht0
  · dsimp only
    intro t ht hreg
    rw [HA t ht.2.le,HL t ht.2.le]
    obtain ⟨D⟩ := hpieces t ht hreg
    exact D.lower_rate hr
  · rw [HA saturationTime le_rfl]
    exact harea

end
end Lemniscate22
#print axioms Lemniscate22.polynomial_radius_le_exact_product_of_lens_geometry
