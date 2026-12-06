import LensActualClockBridge
import DefinedLensClock

namespace Lemniscate22
open Set

/-- The certified profile lower-bounds area at every elapsed time,
including the angular phase and the exponential phase. -/
theorem actual_normalized_lens_clock_area {y τ : ℝ} (hy : 0≤y)
    (ht : τ≤sideGrowthClock (normalizedLensRate actualLensPerimeterProfile) y) :
    Real.pi * definedY τ ≤ y := by
  have hSat : sideGrowthClock (normalizedLensRate actualLensPerimeterProfile) Real.pi = saturationTime :=
    actualLensClock_saturation_eq_angular
  have hp (y : ℝ) (_ : y ≤ Real.pi) : 0 < actualLensPerimeterProfile y :=
    actualLensPerimeterProfile_pos y
  by_cases H : saturationTime ≤ τ
  · rw [definedY,if_pos H]
    simpa only [hSat] using
      normalizedLensClock_post_saturation_area actualLensPerimeterProfile_continuous
        actualLensPerimeterProfile_saturation hp (by rwa [hSat]) ht
  · rw [definedY,if_neg H]
    rw [mul_comm]
    apply (le_div_iff₀ Real.pi_pos).mp
    apply csSup_le (lensByTime_nonempty _) _
    intro v hv
    rcases hv with hv | ⟨θ,h0,hπ,hθ,rfl⟩
    · subst v
      positivity
    have hsm := sideGrowthClock_strictMono
      (normalizedLensRate_continuous actualLensPerimeterProfile_continuous
        actualLensPerimeterProfile_saturation) (normalizedLensRate_pos hp)
    have hA : extendedLensArea θ ≤ y := hsm.le_iff_le.mp
      ((actualLensClock_eq_angularClock ⟨h0,hπ⟩).trans_le (hθ.trans ht))
    by_cases hz : θ = 0
    · subst θ
      have hZ : lensAreaRatio 0 = 0 := by norm_num [lensAreaRatio]
      rw [hZ]
      exact div_nonneg hy Real.pi_pos.le
    · have hpθ := lt_of_le_of_ne h0 (Ne.symm hz)
      rw [lensAreaRatio_eq,← extendedLensArea_eq θ hpθ
        (Real.sin_pos_of_pos_of_lt_pi hpθ (by linarith [Real.pi_pos])).ne']
      exact div_le_div_of_nonneg_right hA Real.pi_pos.le

end Lemniscate22
#print axioms Lemniscate22.actual_normalized_lens_clock_area
