import ClockIntegrability

namespace Lemniscate22
open MeasureTheory Finset
noncomputable section

theorem integral_even_polynomial (s : Finset ℕ) (c : ℕ → ℝ) (x : ℝ) :
    (∫ u in 0..x, ∑ k ∈ s, c k * u^(2*k)) =
    ∑ k ∈ s, c k * x^(2*k+1)/((2*k+1:ℕ):ℝ) := by
  rw [intervalIntegral.integral_finset_sum]
  · apply sum_congr rfl
    intro k hk
    rw [intervalIntegral.integral_const_mul, integral_pow]
    simp only [zero_pow (by omega : 2*k+1 ≠ 0),sub_zero]
    push_cast
    ring
  · intro k hk
    apply Continuous.intervalIntegrable
    fun_prop

theorem angular_clock_of_even_polynomial {x : ℝ} (hx : 0≤x) (h : x^2≤5/2)
    (s : Finset ℕ) (c : ℕ → ℝ)
    (hpoly : ∀ u, polynomialClock u = ∑ k ∈ s, c k * u^(2*k)) :
    angularClock x ≤ Real.pi/2 * ∑ k ∈ s, c k * x^(2*k+1)/((2*k+1:ℕ):ℝ) := by
  have H := angular_clock_certified_polynomial hx h
  simp_rw [hpoly] at H
  rwa [integral_even_polynomial] at H

end
end Lemniscate22
#print axioms Lemniscate22.integral_even_polynomial
#print axioms Lemniscate22.angular_clock_of_even_polynomial
