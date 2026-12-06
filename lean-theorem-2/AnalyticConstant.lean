import ClockSaturation
import DefinedLensClock
namespace Lemniscate22

theorem lens_saturation_factor_lt_24 : Real.exp saturationTime < (12/5:ℝ) := by
  have h : Real.exp saturationTime ≤ Real.exp (tailUpperTime:ℝ) :=
    Real.exp_le_exp.mpr saturation_clock_le_certificate
  have fuel : |tailUpperTime|≤(2:ℚ)^12/2 := by decide +kernel
  have e := (expBounds_sound 12 tailUpperTime fuel).2
  have D : (expBounds 12 tailUpperTime).2 < (12/5:ℚ) := by decide +kernel
  have K := (Rat.cast_lt (K:=ℝ)).2 D
  push_cast at K
  exact (h.trans e).trans_lt K

end Lemniscate22
#print axioms Lemniscate22.lens_saturation_factor_lt_24
