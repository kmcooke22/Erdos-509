import ExactClockPolynomial
import LensAreaEnclosure

namespace Lemniscate22
open MeasureTheory Finset Polynomial
noncomputable section

def primitiveClockQ (x : ℚ) : ℚ :=
  ∑ k ∈ clockP.support, clockP.coeff k * x^(2*k+1)/(2*k+1)

theorem angular_clock_from_rational {x hi : ℚ} (hx : 0≤x) (h2 : x^2≤5/2)
    (hp : 0≤primitiveClockQ x)
    (h : ((3141592653589794:ℚ)/2000000000000000)*primitiveClockQ x≤hi) :
    angularClock (x:ℝ) ≤ (hi:ℝ) := by
  have hreal : (x:ℝ)^2 ≤ (5/2:ℝ) := by
    have R := (Rat.cast_le (K:=ℝ)).2 h2
    push_cast at R
    exact R
  have H := angular_clock_of_clockP (by exact_mod_cast hx) hreal
  have P := (Rat.cast_le (K:=ℝ)).2 h
  push_cast at P
  have pn : 0≤(primitiveClockQ x:ℝ) := by exact_mod_cast hp
  have key : (primitiveClockQ x : ℝ) = ∑ k ∈ clockP.support,
      (clockP.coeff k:ℝ) * (x:ℝ)^(2*k+1)/((2*k+1:ℕ):ℝ) := by
    simp [primitiveClockQ]
  rw [←key] at H
  apply H.trans
  apply (mul_le_mul_of_nonneg_right ?_ pn).trans P
  push_cast
  norm_num
  linarith only [cert_pi_upper]

theorem angular_clock_mono_on {x y : ℝ} (x0 : 0≤x) (hxy : x≤y) (hr : y^2≤5/2) :
    angularClock x ≤ angularClock y := by
  have y0 := x0.trans hxy
  have hx := angular_integrable x0 <| ((sq_le_sq₀ x0 y0).2 hxy).trans hr
  have hy := angular_integrable y0 hr
  have hxyI := hx.symm.trans hy
  have pos : 0≤∫ u in x..y, angularIntegrand u := by
    refine intervalIntegral.integral_nonneg hxy ?_
    intro w hw
    exact angular_integrand_nonnegative (x0.trans hw.1)
      (((sq_le_sq₀ (x0.trans hw.1) y0).2 hw.2).trans hr)
  have join := intervalIntegral.integral_add_adjacent_intervals hx hxyI
  unfold angularClock
  apply mul_le_mul_of_nonneg_left _ (by positivity [Real.pi_pos])
  linarith only [join,pos]

end
end Lemniscate22
#print axioms Lemniscate22.angular_clock_from_rational
#print axioms Lemniscate22.angular_clock_mono_on
