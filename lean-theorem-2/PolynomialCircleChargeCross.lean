import CircleChargeKernel
import PolynomialDiscreteCharge

namespace Lemniscate22
open Set Complex Polynomial Finset Filter Metric Real MeasureTheory
open scoped Polynomial

/-- Pointwise bound, including the log-zero convention in Lean. -/
theorem log_norm_polynomialUnitCharge_le {P : ℂ[X]} {k : ℕ} {x : ℂ}
    {δ : ℝ} (hδ : 0≤δ) (hx : ‖P.eval x‖ ≤ Real.exp δ) :
    Real.log ‖(polynomialUnitCharge P k).eval x‖ ≤ Real.log 2+(k:ℝ)*δ := by
  have H := norm_sub_le ((P.eval x)^k) (1:ℂ)
  rw [norm_pow,norm_one] at H
  have h1 : ‖P.eval x‖^k ≤ Real.exp ((k:ℝ)*δ) := by
    rw [Real.exp_nat_mul]
    exact pow_le_pow_left₀ (norm_nonneg _) hx _
  have he : 1 ≤ Real.exp ((k:ℝ)*δ) := Real.one_le_exp (mul_nonneg (by positivity) hδ)
  have hb : ‖(polynomialUnitCharge P k).eval x‖ ≤ 2*Real.exp ((k:ℝ)*δ) := by
    rw [polynomialUnitCharge,eval_sub,eval_pow,eval_one]
    linarith only [H,h1,he]
  by_cases h : (polynomialUnitCharge P k).eval x=0
  · rw [h,norm_zero,Real.log_zero]
    exact add_nonneg (Real.log_nonneg (by norm_num)) (mul_nonneg (by positivity) hδ)
  · have H := Real.log_le_log (norm_pos_iff.mpr h) hb
    rwa [Real.log_mul (by norm_num) (Real.exp_ne_zero _),Real.log_exp] at H

/-- The potential produced by smearing each polynomial root over a
circle is exactly the circular mean of the log modulus. -/
theorem circleAverage_log_norm_polynomial_eq_charge_sum {ι : Type*} [Fintype ι]
    (a : ι → ℂ) {Q : ℂ[X]} (hQ : Q = ∏ j, (X-C (a j))) (x : ℂ)
    {r : ℝ} (hr : 0<r) :
    circleAverage (fun z : ℂ => Real.log ‖Q.eval z‖) x r =
      ∑ j, circleChargeLogPotential (a j) r x := by
  classical
  have hcod : (fun z : ℂ => Real.log ‖Q.eval z‖) =ᶠ[codiscreteWithin (sphere x |r|)]
      (fun z : ℂ => ∑ j, Real.log ‖z-a j‖) := by
    have H : (range a)ᶜ ∈ codiscreteWithin (sphere x |r|) := by
      apply codiscreteWithin_iff_locallyFiniteComplementWithin.mpr
      intro z hz
      refine ⟨Set.univ,Filter.univ_mem,?_⟩
      exact (finite_range a).subset (by simp)
    filter_upwards [H] with z hz
    rw [hQ,eval_prod,norm_prod,Real.log_prod]
    · simp [eval_sub,eval_X,eval_C]
    · intro j _
      simp only [eval_sub,eval_X,eval_C,norm_ne_zero_iff,sub_ne_zero]
      exact fun h => hz ⟨j,h.symm⟩
  rw [circleAverage_congr_codiscreteWithin hcod hr.ne',circleAverage_fun_sum]
  · simp_rw [circleAverage_log_norm_sub_eq_charge _ _ hr]
  · intro j _
    exact circleIntegrable_log_norm_sub_const _

/-- Uniform cross-potential estimate. The logarithmic singularities
of individual roots do not cause a loss after circular averaging. -/
theorem sum_unitCharge_circle_potential_le {ι : Type*} [Fintype ι]
    (a : ι → ℂ) {P : ℂ[X]} {k : ℕ}
    (hQ : polynomialUnitCharge P k = ∏ j, (X-C (a j))) (x : ℂ)
    {r δ : ℝ} (hr : 0<r) (hδ : 0≤δ)
    (h : ∀ z ∈ sphere x |r|, ‖P.eval z‖ ≤ Real.exp δ) :
    (∑ j, circleChargeLogPotential (a j) r x) ≤ Real.log 2+(k:ℝ)*δ := by
  rw [← circleAverage_log_norm_polynomial_eq_charge_sum a hQ x hr]
  apply circleAverage_mono_on_of_le_circle
  · have D : Differentiable ℂ (fun z => (polynomialUnitCharge P k).eval z) := by fun_prop
    exact MeromorphicOn.circleIntegrable_log_norm (fun z _ => (D.analyticAt z).meromorphicAt)
  · intro z hz
    exact log_norm_polynomialUnitCharge_le hδ (h z hz)

end Lemniscate22
#print axioms Lemniscate22.sum_unitCharge_circle_potential_le
