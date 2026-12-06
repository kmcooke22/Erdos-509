import PolynomialClockIntegrand
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

namespace Lemniscate22
noncomputable section
open MeasureTheory

def angularIntegrand (x : ℝ) : ℝ := (1-x*Real.cos x/Real.sin x)/x^2

def angularClock (x : ℝ) : ℝ := Real.pi/2 * ∫ u in 0..x, angularIntegrand u

private theorem continuous_vPoly (n : ℕ) : Continuous (vPoly n) := by
  unfold vPoly vTerm
  fun_prop

private theorem continuous_sincPoly (n : ℕ) : Continuous (sincPoly n) := by
  unfold sincPoly
  fun_prop

theorem continuous_clock_polynomial : Continuous polynomialClock := by
  unfold polynomialClock finiteReciprocal
  have h10 := continuous_sincPoly 10
  have h9 := continuous_vPoly 9
  fun_prop

theorem angular_clock_le_polynomial_integral {x : ℝ} (hx : 0≤x) (h : x^2≤5/2)
    (hi : IntervalIntegrable angularIntegrand volume 0 x) :
    angularClock x ≤ Real.pi/2 * ∫ u in 0..x, polynomialClock u := by
  refine mul_le_mul_of_nonneg_left (intervalIntegral.integral_mono_on hx hi
    (continuous_clock_polynomial.intervalIntegrable _ _) ?_) (by positivity [Real.pi_pos])
  intro u hu
  rcases eq_or_lt_of_le hu.1 with h0|p
  · have E : u=0 := h0.symm
    subst u
    norm_num [angularIntegrand,polynomialClock,vPoly,vTerm,sincPoly,finiteReciprocal,
      Finset.sum_range_succ,Nat.factorial]
  · exact polynomial_majorizes_angular_clock p
      (((sq_le_sq₀ p.le hx).2 hu.2).trans h)

end
end Lemniscate22
#print axioms Lemniscate22.angular_clock_le_polynomial_integral
