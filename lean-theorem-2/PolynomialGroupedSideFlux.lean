import PolynomialGreenIntegratedClock

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory
open scoped Polynomial ENNReal BigOperators

/-- Finite unions of upper-side components satisfy the same perimeter-flux
inequality, with their total mass and summed area. -/
theorem polynomial_grouped_side_flux {ι : Type*} [Fintype ι] (x : ι → ℂ)
    (P : ℂ[X]) (hm : P.Monic) (hd : 0<P.natDegree)
    {n B t : ℝ} (hn : 0<n) (htB : t<B)
    (hcrit : Real.exp (n*t) ∉ criticalNormValues P) :
    let U (i : ι) := polynomialUpperBandComponent P n B (x i)
    let A (q : ℝ) := ∑ i, polynomialRestrictedLogSublevelArea P n (U i) q
    let L := ∑ i, (Measure.hausdorffMeasure 1 (U i ∩ frontier
      {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)})).toReal
    let M := ∑ i, (rootCountIn P (U i) 0 : ℝ)/n
    DifferentiableAt ℝ A t ∧ L^2 ≤ (2*Real.pi)*M*deriv A t := by
  intro U A L M
  let Y (i : ι) := polynomialRestrictedLogSublevelArea P n (U i)
  let m (i : ι) := (rootCountIn P (U i) 0 : ℝ)/n
  let l (i : ι) := (Measure.hausdorffMeasure 1 (U i ∩ frontier
      {z : ℂ | ‖P.eval z‖≤Real.exp (n*t)})).toReal
  have H (i : ι) : DifferentiableAt ℝ (Y i) t ∧ l i^2 ≤
      (2*Real.pi)*m i*deriv (Y i) t :=
    polynomial_green_fixed_side_perimeter_analysis P hm hd hn htB hcrit (x i)
  have HY (i : ι) : Monotone (Y i) := by
    intro a b hab
    apply ENNReal.toReal_mono
    · exact ne_top_of_le_ne_top
        (isCompact_polynomial_norm_sublevel P hd _).measure_lt_top.ne (measure_mono inter_subset_right)
    · apply measure_mono
      intro z hz
      exact ⟨hz.1,hz.2.trans (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hab hn.le))⟩
  have hdA : HasDerivAt A (∑ i,deriv (Y i) t) t :=
    HasDerivAt.fun_sum (fun i _ => (H i).1.hasDerivAt)
  refine ⟨hdA.differentiableAt,?_⟩
  rw [hdA.deriv]
  have h (i : ι) : l i^2 ≤ m i*((2*Real.pi)*deriv (Y i) t) := by
    simpa only [mul_left_comm,mul_assoc,mul_comm] using (H i).2
  have Q := Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul (Finset.univ : Finset ι)
    (fun i _ => div_nonneg (Nat.cast_nonneg _) hn.le)
    (fun i _ => mul_nonneg (by positivity : 0 ≤ 2*Real.pi) (HY i).deriv_nonneg)
    (fun i _ => h i)
  change (∑ i, l i)^2 ≤ (2*Real.pi)*(∑ i,m i)*∑ i,deriv (Y i) t
  rw [← Finset.mul_sum] at Q
  simpa only [mul_assoc,mul_left_comm,mul_comm] using Q

end Lemniscate22
#print axioms Lemniscate22.polynomial_grouped_side_flux
