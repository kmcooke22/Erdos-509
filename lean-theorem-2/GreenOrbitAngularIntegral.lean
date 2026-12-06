import PolynomialGreenMonodromy
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
open scoped BigOperators
namespace Lemniscate22
open Set Real Function MeasureTheory
noncomputable section

/-- Integral over a complete lifted cycle equals the sum of the one-turn
integrals of its distinct sheets, on the same angular cut as the area atlas. -/
theorem green_orbit_angular_integral {ι : Type*} (σ : Equiv.Perm ι)
    (f : ι → ℝ → ℝ) (hc : ∀ i, Continuous (f i))
    (hstep : ∀ i θ, f i (θ+2*π) = f (σ i) θ) (i : ι) :
    (∫ θ in 0..(minimalPeriod σ i:ℝ)*(2*π), f i θ) =
      ∑ j ∈ Finset.range (minimalPeriod σ i),
        ∫ θ in Ioc (-π) π, f ((σ^j) i) θ := by
  let m := minimalPeriod σ i
  let T : ℝ := 2*π
  have hp (k : ℕ) (θ : ℝ) : f i (θ+(k:ℝ)*T) = f ((σ^k) i) θ := by
    induction k generalizing θ with
    | zero => simp
    | succ k ih =>
      have he : θ + (k.succ:ℝ)*T = (θ+T)+(k:ℝ)*T := by push_cast; ring
      rw [he,ih,hstep,pow_succ']
      rfl
  have base : (σ^m) i = i := by
    rw [Equiv.Perm.coe_pow]
    exact isPeriodicPt_minimalPeriod σ i
  have per : Periodic (f i) ((m:ℝ)*T) := fun θ => (hp m θ).trans (by rw [base])
  have H := per.intervalIntegral_add_eq 0 (-π)
  rw [zero_add] at H
  change (∫ θ in 0..(m:ℝ)*T, f i θ) = _
  rw [H]
  let g (k : ℕ) : ℝ := -π + (k:ℝ)*T
  have Hsum := intervalIntegral.sum_integral_adjacent_intervals (a := g) (n := m)
    (f := f i) (μ := volume) (fun k _ => (hc i).intervalIntegrable (g k) (g (k+1)))
  have hg₀ : g 0 = -π := by simp [g]
  change (∑ k ∈ Finset.range m, ∫ θ in g k..g (k+1), f i θ) =
    ∫ θ in g 0..(-π+(m:ℝ)*T), f i θ at Hsum
  rw [hg₀] at Hsum
  rw [← Hsum]
  apply Finset.sum_congr rfl
  intro j hj
  have a₁ : g j = -π+(j:ℝ)*T := rfl
  have a₂ : g (j+1) = π+(j:ℝ)*T := by dsimp [g,T]; push_cast; ring
  rw [a₁,a₂,← intervalIntegral.integral_comp_add_right (f i),
    intervalIntegral.integral_of_le (show -(π:ℝ)≤π by linarith [pi_pos])]
  apply setIntegral_congr_fun measurableSet_Ioc
  intro θ _
  exact hp j θ

end
end Lemniscate22
#print axioms Lemniscate22.green_orbit_angular_integral
