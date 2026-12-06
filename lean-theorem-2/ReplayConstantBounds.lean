import ReplayConstants
import ExpEnclosure
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace Lemniscate22

/-- An exact rational certificate for the baseline in the radius test. -/
theorem baseUp_valid : 2 - Real.sqrt (3/4) ≤ (baseUp:ℝ) := by
  have p : (0:ℝ)≤2-(baseUp:ℝ) := by norm_num [baseUp]
  have e : (2-(baseUp:ℝ))^2≤3/4 := by norm_num [baseUp]
  have H := (Real.le_sqrt p (by norm_num : (0:ℝ)≤3/4)).2 e
  linarith only [H]

/-- Prove the logarithm enclosure independently, with a finite
exponential lower sum rather than the original atanh evaluation. -/
theorem gainUp_valid : Real.log 7 / 2 ≤ (gainUp:ℝ) := by
  have H : (7:ℝ)≤expPoly 32 (2*(gainUp:ℝ)) := by
    norm_num [expPoly,gainUp,Finset.sum_range_succ,Nat.factorial]
  have h : (7:ℝ)≤Real.exp (2*(gainUp:ℝ)) :=
    H.trans (Real.sum_le_exp_of_nonneg (by norm_num [gainUp]) 32)
  have L : Real.log 7 ≤ 2*(gainUp:ℝ) :=
    (Real.log_le_iff_le_exp (by norm_num : (0:ℝ)<7)).2 h
  linarith only [L]

end Lemniscate22
#print axioms Lemniscate22.baseUp_valid
#print axioms Lemniscate22.gainUp_valid
