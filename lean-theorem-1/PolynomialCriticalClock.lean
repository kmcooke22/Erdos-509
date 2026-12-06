import PolynomialLevelAreaContinuity
import FiniteCriticalClockGluing
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ENNReal
noncomputable section

def polynomialLogSublevelArea (P : ℂ[X]) (n t : ℝ) : ℝ :=
  (volume {z : ℂ | ‖P.eval z‖ ≤ Real.exp (n*t)}).toReal

theorem finite_polynomial_critical_heights (P : ℂ[X]) (hd : 0<P.natDegree) {n : ℝ}
    (hn : 0 < n) :
    {t : ℝ | Real.exp (n*t) ∈ criticalNormValues P}.Finite := by
  have h : Function.Injective (fun t : ℝ => Real.exp (n*t)) := by
    intro x y e
    exact mul_left_cancel₀ hn.ne' (Real.exp_injective e)
  exact (finite_criticalNormValues P hd).preimage h.injOn

theorem continuous_polynomialLogSublevelArea (P : ℂ[X]) (hd : 0<P.natDegree) (n : ℝ) :
    Continuous (polynomialLogSublevelArea P n) :=
  (continuous_polynomial_sublevel_real_area P hd).comp
    (Real.continuous_exp.comp (continuous_const.mul continuous_id))

/-- Local differential inequalities for any continuous transformation of the
area apply across the entire interval, including mergers. -/
theorem polynomial_clock_growth_across_critical_heights (P : ℂ[X]) (hd : 0<P.natDegree)
    {n a b : ℝ} (hn : 0<n) (hab : a≤b) {T : ℝ→ℝ} (hc : Continuous T) {v : ℝ}
    (hD : ∀ t ∈ Ioo a b, Real.exp (n*t) ∉ criticalNormValues P →
      ∃ q : ℝ, v≤q ∧ HasDerivAt (T ∘ polynomialLogSublevelArea P n) q t) :
    v*(b-a) ≤ T (polynomialLogSublevelArea P n b) - T (polynomialLogSublevelArea P n a) := by
  let f := T ∘ polynomialLogSublevelArea P n
  let g := fun t : ℝ => f t - v*t
  have hgc : Continuous g :=
    (hc.comp (continuous_polynomialLogSublevelArea P hd n)).sub (continuous_const.mul continuous_id)
  let E := (finite_polynomial_critical_heights P hd hn).toFinset
  have H := clock_le_of_nonneg_deriv_off_finite E hab hgc.continuousOn (f := g) (by
    intro t ht he
    have hcrit : Real.exp (n*t) ∉ criticalNormValues P := by
      intro h
      apply he
      change t ∈ (finite_polynomial_critical_heights P hd hn).toFinset
      simpa using h
    obtain ⟨q,hq,hqD⟩ := hD t ht hcrit
    have Hv : HasDerivAt (fun u : ℝ => v*u) v t := by simpa using ((hasDerivAt_id t).const_mul v)
    have Hd : HasDerivAt g (q-v) t := hqD.sub Hv
    rw [Hd.deriv]
    exact ⟨Hd,sub_nonneg.mpr hq⟩)
  change f a - v*a ≤ f b - v*b at H
  change v*(b-a) ≤ f b - f a
  linarith

end
end Lemniscate22
#print axioms Lemniscate22.finite_polynomial_critical_heights
#print axioms Lemniscate22.polynomial_clock_growth_across_critical_heights
