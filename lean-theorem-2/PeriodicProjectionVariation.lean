import BoundaryTwoHits
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

namespace Lemniscate22
open Set MeasureTheory Function
open scoped NNReal Topology

noncomputable section

theorem integral_abs_deriv_eq_of_lipschitz_monotoneOn {g : ℝ → ℝ} {L : ℝ≥0}
    (hL : LipschitzWith L g) {a b : ℝ} (hab : a ≤ b) (hm : MonotoneOn g (Icc a b)) :
    (∫ t in a..b, |deriv g t|) = g b-g a := by
  have hA := (hL.lipschitzOnWith (s := uIcc a b)).absolutelyContinuousOnInterval
  rw [← hA.integral_deriv_eq_sub, intervalIntegral.integral_of_le hab,
    intervalIntegral.integral_of_le hab,integral_Ioc_eq_integral_Ioo,integral_Ioc_eq_integral_Ioo]
  apply setIntegral_congr_fun measurableSet_Ioo
  intro t ht
  have hN : Icc a b ∈ 𝓝 t := Filter.mem_of_superset (Ioo_mem_nhds ht.1 ht.2) Ioo_subset_Icc_self
  exact abs_of_nonneg (by rw [← derivWithin_of_mem_nhds hN]; exact hm.derivWithin_nonneg)

theorem integral_abs_deriv_eq_of_lipschitz_antitoneOn {g : ℝ → ℝ} {L : ℝ≥0}
    (hL : LipschitzWith L g) {a b : ℝ} (hab : a ≤ b) (hm : AntitoneOn g (Icc a b)) :
    (∫ t in a..b, |deriv g t|) = g a-g b := by
  have H := integral_abs_deriv_eq_of_lipschitz_monotoneOn hL.neg hab hm.neg
  have H' : (∫ t in a..b, |deriv (fun x => -g x) t|) = -g b - (-g a) := H
  simpa [deriv.fun_neg, sub_eq_add_neg, add_comm] using H' 

theorem periodic_abs_deriv {g : ℝ → ℝ} {T : ℝ} (hT : Periodic g T) :
    Periodic (fun t => |deriv g t|) T := by
  intro t
  have he : (fun x => g (x+T))=g := funext hT
  have H := deriv_comp_add_const g T t
  rw [he] at H
  change |deriv g (t+T)| = |deriv g t|
  rw [← H]

/-- If two consecutive arcs run monotonically between the extrema, the
total variation on any full period is exactly twice the width. -/
theorem integral_abs_deriv_eq_two_width_of_monotone_arcs {g : ℝ → ℝ} {L : ℝ≥0}
    (hL : LipschitzWith L g) {T a b s : ℝ} (hp : Periodic g T)
    (hab : a ≤ b) (hbc : b ≤ a+T)
    (hm : MonotoneOn g (Icc a b)) (hn : AntitoneOn g (Icc b (a+T))) :
    (∫ t in s..s+T, |deriv g t|) = 2*(g b-g a) := by
  have hA (x y : ℝ) := (hL.lipschitzOnWith (s := uIcc x y)).absolutelyContinuousOnInterval
  rw [(periodic_abs_deriv hp).intervalIntegral_add_eq s a,
    ← intervalIntegral.integral_add_adjacent_intervals
      (hA a b).intervalIntegrable_deriv.abs (hA b (a+T)).intervalIntegrable_deriv.abs,
    integral_abs_deriv_eq_of_lipschitz_monotoneOn hL hab hm,
    integral_abs_deriv_eq_of_lipschitz_antitoneOn hL hbc hn,hp a]
  ring

end
end Lemniscate22
#print axioms Lemniscate22.integral_abs_deriv_eq_two_width_of_monotone_arcs
