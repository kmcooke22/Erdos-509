import ExteriorLogDiskCore
import Mathlib.Analysis.SpecialFunctions.Complex.Log

namespace Lemniscate22
open Complex

theorem exterior_log_disk_circle {A : ℝ} (hA : 0 ≤ A) {w : ℂ}
    (hw : ‖w - (Real.cosh A : ℂ)‖ = Real.sinh A) : ‖Complex.log w‖ ≤ A := by
  have hsep : Real.sinh A < Real.cosh A := by
    rw [Real.sinh_eq, Real.cosh_eq]
    have := Real.exp_pos (-A)
    linarith
  have hrew : 0 < w.re := by
    have H := Complex.abs_re_le_norm (w - (Real.cosh A : ℂ))
    rw [hw, Complex.sub_re, Complex.ofReal_re] at H
    have B := (abs_le.mp H).1
    linarith
  have hw₀ : w ≠ 0 := by
    intro h
    rw [h, Complex.zero_re] at hrew
    exact (lt_irrefl 0) hrew
  let z := Complex.log w
  have hz : Complex.exp z = w := Complex.exp_log hw₀
  have hv : |z.im| < Real.pi/2 := by
    rw [show z.im = w.arg from Complex.log_im w]
    exact Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl hrew)
  have hEq : Real.cosh z.re = Real.cosh A * Real.cos z.im := by
    rw [← hz] at hw
    have H := congrArg (fun x : ℝ => x^2) hw
    rw [Complex.sq_norm, Complex.normSq_sub] at H
    rw [Complex.normSq_eq_norm_sq,Complex.norm_exp] at H
    simp only [Complex.conj_ofReal, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, mul_zero, sub_zero, Complex.exp_re, Complex.normSq_ofReal] at H
    rw [Real.cosh_eq, Real.exp_neg]
    have hp := Real.exp_pos z.re
    apply (div_eq_iff (show (2:ℝ) ≠ 0 by norm_num)).mpr
    apply (eq_of_sub_eq_zero)
    apply (mul_eq_zero.mp ?_).resolve_right hp.ne'
    calc
      ((Real.exp z.re + (Real.exp z.re)⁻¹) -
          Real.cosh A * Real.cos z.im * 2) * Real.exp z.re =
          Real.exp z.re ^ 2 + 1 -
          2 * (Real.exp z.re * Real.cos z.im * Real.cosh A) := by
            field_simp
            
      _ = 0 := by nlinarith [Real.cosh_sq_sub_sinh_sq A]
  have H := exterior_log_disk_core hA hv hEq
  apply (sq_le_sq₀ (norm_nonneg z) hA).mp
  rw [Complex.sq_norm, Complex.normSq_apply]
  simpa [pow_two] using H

end Lemniscate22
#print axioms Lemniscate22.exterior_log_disk_circle
