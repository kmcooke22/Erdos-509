import LensClockLogSeries
import AnalyticConstant
import Mathlib.Analysis.SpecialFunctions.Log.Summable

namespace Lemniscate22
noncomputable section

def statedLensConstantFactor (n : ℕ) : ℝ :=
  ((2*((n:ℝ)+1)+1)/(2*((n:ℝ)+1)-1)) ^ (1/(2*((n:ℝ)+1)))

theorem statedLensConstantFactor_pos (n : ℕ) : 0 < statedLensConstantFactor n := by
  unfold statedLensConstantFactor
  have hn : 0 ≤ (n:ℝ) := Nat.cast_nonneg n
  exact Real.rpow_pos_of_pos (div_pos (by positivity) (by linarith)) _

theorem statedLensConstantFactor_log (n : ℕ) :
    Real.log (statedLensConstantFactor n) =
      1/(2*((n:ℝ)+1))*Real.log ((2*((n:ℝ)+1)+1)/(2*((n:ℝ)+1)-1)) := by
  unfold statedLensConstantFactor
  have hn : 0 ≤ (n:ℝ) := Nat.cast_nonneg n
  rw [Real.log_rpow (div_pos (by positivity) (by linarith)),mul_comm]

theorem lens_exact_stated_product :
    Real.exp saturationTime = ∏' n : ℕ, statedLensConstantFactor n := by
  let H := lens_clock_log_series
  have K : HasSum (fun n => Real.log (statedLensConstantFactor n)) saturationTime := by
    simpa only [statedLensConstantFactor_log,saturationTime] using H
  rw [← Real.rexp_tsum_eq_tprod statedLensConstantFactor_pos K.summable, K.tsum_eq]

theorem lens_exact_stated_product_lt_24 :
    (∏' n : ℕ, statedLensConstantFactor n) < 12/5 :=
  lens_exact_stated_product ▸ lens_saturation_factor_lt_24

end
end Lemniscate22
#print axioms Lemniscate22.lens_exact_stated_product
#print axioms Lemniscate22.lens_exact_stated_product_lt_24
