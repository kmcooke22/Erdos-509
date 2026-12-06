import LensClockPartialFractions
import ClockSaturation
import Mathlib.MeasureTheory.Integral.DominatedConvergence

namespace Lemniscate22
open Set Filter MeasureTheory
open scoped Topology
noncomputable section

private theorem lensPartialTerm_continuousOn (n : ℕ) :
    ContinuousOn (lensPartialTerm n) (Icc 0 (1/2 : ℝ)) := by
  have hn : 1 ≤ (n : ℝ)+1 := by linarith [Nat.cast_nonneg (α := ℝ) n]
  apply continuousOn_const.div (by fun_prop)
  intro x hx
  exact sub_ne_zero.mpr (ne_of_gt
    ((sq_lt_sq₀ hx.1 (by positivity)).mpr (by linarith [hx.2])))

theorem lensPartialTerm_integral (n : ℕ) :
    (∫ x in (0:ℝ)..(1/2:ℝ), lensPartialTerm n x) =
      1/(2*((n:ℝ)+1))*Real.log ((2*((n:ℝ)+1)+1)/(2*((n:ℝ)+1)-1)) := by
  let m : ℝ := (n:ℝ)+1
  have hm : 1 ≤ m := by unfold m; linarith [Nat.cast_nonneg (α := ℝ) n]
  let F (x : ℝ) := (Real.log (m+x)- Real.log (m-x))/(2*m)
  have D : ∀ x ∈ uIcc (0:ℝ) (1/2), HasDerivAt F (lensPartialTerm n x) x := by
    rw [uIcc_of_le (by norm_num : (0:ℝ) ≤ 1/2)]
    intro x hx
    have hp : 0 < m+x := by linarith [hx.1]
    have hd : 0 < m-x := by linarith [hx.2]
    have hp' := ((hasDerivAt_const x m).add (hasDerivAt_id x)).log hp.ne'
    have hd' := ((hasDerivAt_const x m).sub (hasDerivAt_id x)).log hd.ne'
    have Q := (hp'.sub hd').div_const (2*m)
    refine Q.congr_deriv ?_
    change (((0:ℝ)+1)/(m+x) - (0-1)/(m-x))/(2*m) = 1/(m^2-x^2)
    have hsq : x^2 < m^2 := (sq_lt_sq₀ hx.1 (by linarith)).mpr (by linarith [hx.2])
    field_simp [hp.ne',hd.ne',(show m ≠ 0 by linarith), (sub_ne_zero.mpr hsq.ne')]
    <;> ring
  have hI : IntervalIntegrable (lensPartialTerm n) volume 0 (1/2) :=
    (lensPartialTerm_continuousOn n).intervalIntegrable_of_Icc (by norm_num)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt D hI]
  dsimp [F]
  simp only [add_zero,sub_zero,sub_self,zero_div]
  rw [← Real.log_div (by linarith : m + 1/2 ≠ 0) (by linarith : m - 1/2 ≠ 0)]
  rw [show (m+(1:ℝ)/2)/(m-(1:ℝ)/2) = (2*m+1)/(2*m-1) by
    field_simp <;> ring]
  ring

private theorem lensPartialTerm_bound (n : ℕ) {x : ℝ} (hx : x ∈ Ioc (0:ℝ) (1/2)) :
    ‖lensPartialTerm n x‖ ≤ 2 / ((n:ℝ)+1)^2 := by
  let m : ℝ := (n:ℝ)+1
  have hm : 1 ≤ m := by unfold m; linarith [Nat.cast_nonneg (α := ℝ) n]
  have hsq : x^2 ≤ 1/4 := by
    have A := (sq_le_sq₀ hx.1.le (by norm_num : (0:ℝ) ≤ 1/2)).mpr hx.2
    norm_num at A ⊢
    exact A
  have hm2 : 1 ≤ m^2 := by nlinarith
  have hden : 0 < m^2-x^2 := by linarith
  change ‖1/(m^2-x^2)‖ ≤ 2/m^2
  rw [Real.norm_eq_abs,abs_of_nonneg (by positivity)]
  apply (div_le_div_iff₀ hden (by positivity)).mpr
  nlinarith

theorem lens_clock_log_series :
    HasSum (fun n : ℕ => 1/(2*((n:ℝ)+1))*
      Real.log ((2*((n:ℝ)+1)+1)/(2*((n:ℝ)+1)-1))) (angularClock (Real.pi/2)) := by
  let bd (n : ℕ) (_ : ℝ) := 2/((n:ℝ)+1)^2
  have hS : Summable (fun n => bd n 0) := by
    have G : Summable (fun n : ℕ => 1/(n:ℝ)^2) := Real.summable_one_div_nat_pow.mpr (by decide)
    have H := ((summable_nat_add_iff 1).2 G).mul_left (2:ℝ)
    simpa [bd,Nat.cast_add,div_eq_mul_inv] using H
  have H := intervalIntegral.hasSum_integral_of_dominated_convergence
    (μ := volume) (a := (0:ℝ)) (b := 1/2) (F := lensPartialTerm)
    (f := fun t => Real.pi^2/2 * angularIntegrand (Real.pi*t)) bd
    (fun n => (show Measurable (lensPartialTerm n) from by unfold lensPartialTerm; fun_prop).aestronglyMeasurable)
    (fun n => Eventually.of_forall fun t ht => lensPartialTerm_bound n
      (by simpa [uIoc_of_le (by norm_num : (0:ℝ) ≤ 1/2)] using ht))
    (Eventually.of_forall fun t _ => hS)
    (intervalIntegrable_const (c := ∑' n,bd n 0))
    (Eventually.of_forall fun t ht => by
      rw [uIoc_of_le (by norm_num : (0:ℝ) ≤ 1/2)] at ht
      exact lensPartialTerm_hasSum ht.1 ht.2)
  have hChange : (∫ t in (0:ℝ)..(1/2:ℝ), Real.pi^2/2 * angularIntegrand (Real.pi*t))
      = angularClock (Real.pi/2) := by
    rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_comp_mul_left _ Real.pi_ne_zero]
    simp only [smul_eq_mul, mul_zero, mul_one_div]
    unfold angularClock
    field_simp [Real.pi_ne_zero]
  simpa only [lensPartialTerm_integral,hChange] using H

end
end Lemniscate22
#print axioms Lemniscate22.lensPartialTerm_integral
#print axioms Lemniscate22.lens_clock_log_series
