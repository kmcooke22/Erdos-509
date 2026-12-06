import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

namespace Lemniscate22
open Set MeasureTheory Complex
noncomputable section

/-- A closed scalar trace must traverse the difference between any two
values twice, counting its total absolute variation. -/
theorem closed_scalar_double_oscillation_le {f g : ℝ → ℝ} {a b s t : ℝ}
    (hs : s ∈ Icc a b) (ht : t ∈ Icc a b)
    (hderiv : ∀ x, HasDerivAt f (g x) x) (hg : Continuous g) (hclosed : f a=f b) :
    2*|f t-f s| ≤ ∫ x in a..b, |g x| := by
  have hD {u v : ℝ} (h : u ≤ v) : |f v-f u| ≤ ∫ x in u..v, |g x| := by
    rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hderiv x)
      (hg.intervalIntegrable u v)]
    exact intervalIntegral.abs_integral_le_integral_abs h
  have hi (u v : ℝ) : IntervalIntegrable (fun x => |g x|) volume u v := hg.abs.intervalIntegrable _ _
  have H {u v : ℝ} (hu : u ∈ Icc a b) (hv : v ∈ Icc a b) (huv : u≤v) :
      2*|f v-f u| ≤ ∫ x in a..b, |g x| := by
    have h₁ := hD hu.1
    have h₂ := hD huv
    have h₃ := hD hv.2
    have h₄ : |f v-f u| ≤ |f u-f a|+|f b-f v| := by
      have E := abs_add_le (f a-f u) (f v-f b)
      rw [← hclosed,show f a-f u+(f v-f a)=f v-f u by ring,
        abs_sub_comm (f a) (f u), abs_sub_comm (f v) (f a),hclosed] at E
      simpa only [hclosed] using E
    have e₁ := intervalIntegral.integral_add_adjacent_intervals (hi a u) (hi u v)
    have e₂ := intervalIntegral.integral_add_adjacent_intervals (hi a v) (hi v b)
    linarith only [h₁,h₂,h₃,h₄,e₁,e₂]
  rcases le_total s t with h|h
  · exact H hs ht h
  · rw [abs_sub_comm]; exact H ht hs h

theorem integral_abs_cos_pi_from (a : ℝ) :
    ∫ t in a..a+Real.pi, |Real.cos t| = 2 := by
  have P : Function.Periodic (fun x => |Real.cos x|) Real.pi := by
    intro t; simp [Real.cos_add_pi]
  rw [P.intervalIntegral_add_eq a (-Real.pi/2)]
  rw [show -Real.pi/2+Real.pi = Real.pi/2 by ring]
  have hab : -Real.pi/2 ≤ Real.pi/2 := by linarith [Real.pi_pos]
  have H : ∀ t ∈ uIcc (-Real.pi/2) (Real.pi/2), |Real.cos t| = Real.cos t := by
    rw [uIcc_of_le hab]
    intro t ht
    exact abs_of_nonneg (Real.cos_nonneg_of_mem_Icc (by simpa only [neg_div] using ht))
  rw [intervalIntegral.integral_congr H,integral_cos,neg_div,Real.sin_neg,Real.sin_pi_div_two]
  norm_num

/-- Cauchy projection kernel, normalized over unoriented directions. -/
theorem integral_abs_real_projection (z : ℂ) :
    ∫ t in (0:ℝ)..Real.pi, |(z * Complex.exp ((t:ℂ)*I)).re| = 2*‖z‖ := by
  let a := z.arg
  have H (t : ℝ) : |(z*Complex.exp ((t:ℂ)*I)).re| = ‖z‖*|Real.cos (t+a)| := by
    have Z : z = (‖z‖:ℂ)*Complex.exp ((a:ℂ)*I) :=
      (Complex.norm_mul_exp_arg_mul_I z).symm
    have E : z*Complex.exp ((t:ℂ)*I) =
        (‖z‖:ℂ)*Complex.exp (((t+a:ℝ):ℂ)*I) := by
      conv_lhs => rw [Z]
      rw [mul_assoc,← Complex.exp_add,Complex.ofReal_add,add_mul,add_comm ((a:ℂ)*I)]
    rw [E,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,Complex.exp_re]
    simp [Complex.mul_re,Complex.mul_im,abs_of_nonneg (norm_nonneg z),abs_mul]
  simp_rw [H]
  rw [intervalIntegral.integral_const_mul]
  have HE := intervalIntegral.integral_comp_add_right (a := (0:ℝ)) (b := Real.pi)
    (fun x : ℝ => |Real.cos x|) a
  rw [HE,zero_add,add_comm Real.pi a,integral_abs_cos_pi_from,mul_comm]

end
end Lemniscate22
#print axioms Lemniscate22.closed_scalar_double_oscillation_le
#print axioms Lemniscate22.integral_abs_real_projection
