import PolynomialGreenConservedMass
import Mathlib.MeasureTheory.Integral.Indicator

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Filter
open scoped Polynomial ENNReal Topology
noncomputable section

theorem continuous_polynomial_selected_norm_area (P : ℂ[X]) (hd : 0<P.natDegree)
    (U : Set ℂ) (hU : MeasurableSet U) :
    Continuous (fun s : ℝ => volume (U ∩ {z : ℂ | ‖P.eval z‖≤s})) := by
  apply continuous_iff_continuousAt.mpr
  intro s
  let A (t : ℝ) := U ∩ {z : ℂ | ‖P.eval z‖ ≤ t}
  have hA (t : ℝ) : MeasurableSet (A t) :=
    hU.inter (isCompact_polynomial_norm_sublevel P hd t).isClosed.measurableSet
  have hB := isCompact_polynomial_norm_sublevel P hd (s+1)
  have hBfin : volume (A (s+1)) ≠ ∞ :=
    ne_top_of_le_ne_top hB.measure_lt_top.ne (measure_mono inter_subset_right)
  change Tendsto (fun t => volume (A t)) (𝓝 s) (𝓝 (volume (A s)))
  apply tendsto_measure_of_ae_tendsto_indicator (𝓝 s) (hA s) hA (hA (s+1)) hBfin
  · filter_upwards [gt_mem_nhds (show s<s+1 by linarith)] with t ht z hz
    exact ⟨hz.1,le_trans hz.2 ht.le⟩
  · have H : ∀ᵐ z : ℂ ∂volume, ‖P.eval z‖ ≠ s := by
      change ∀ᵐ z : ℂ ∂volume, z ∉ {z : ℂ | ‖P.eval z‖ = s}
      exact ae_iff.mpr (by simpa using polynomial_norm_level_volume_zero P hd s)
    filter_upwards [H] with z hz
    rcases lt_or_gt_of_ne hz with h | h
    · filter_upwards [lt_mem_nhds h] with t ht
      exact ⟨fun a => ⟨a.1,h.le⟩,fun a => ⟨a.1,ht.le⟩⟩
    · filter_upwards [gt_mem_nhds h] with t ht
      exact ⟨fun a => (ht.not_ge a.2).elim,fun a => (h.not_ge a.2).elim⟩

theorem continuous_polynomial_restricted_area (P : ℂ[X]) (hd : 0<P.natDegree)
    (n : ℝ) (U : Set ℂ) (hU : MeasurableSet U) :
    Continuous (polynomialRestrictedLogSublevelArea P n U) := by
  apply continuous_iff_continuousAt.mpr
  intro t
  let f : ℝ→ℝ≥0∞ := fun s => volume (U ∩ {z : ℂ | ‖P.eval z‖≤Real.exp (n*s)})
  have hf : Continuous f := (continuous_polynomial_selected_norm_area P hd U hU).comp
    (Real.continuous_exp.comp (continuous_const.mul continuous_id))
  have fin : f t ≠ ∞ := ne_top_of_le_ne_top
    (isCompact_polynomial_norm_sublevel P hd _).measure_lt_top.ne (measure_mono inter_subset_right)
  change ContinuousAt (ENNReal.toReal ∘ f) t
  exact (ENNReal.continuousAt_toReal fin).comp hf.continuousAt

/-- An inequality for the derivative of a transformed side area at regular
heights carries through the finitely many critical heights on that side. -/
theorem polynomial_restricted_clock_growth (P : ℂ[X]) (hd : 0<P.natDegree)
    {n a b : ℝ} (hn : 0<n) (hab : a≤b) (U : Set ℂ) (hU : MeasurableSet U)
    {T : ℝ→ℝ} (hc : Continuous T) {v : ℝ}
    (hD : ∀ t ∈ Ioo a b, Real.exp (n*t) ∉ criticalNormValues P →
      ∃ q : ℝ, v≤q ∧ HasDerivAt (T ∘ polynomialRestrictedLogSublevelArea P n U) q t) :
    v*(b-a) ≤ T (polynomialRestrictedLogSublevelArea P n U b) -
      T (polynomialRestrictedLogSublevelArea P n U a) := by
  let f := T ∘ polynomialRestrictedLogSublevelArea P n U
  let g := fun t : ℝ => f t - v*t
  have hgc : Continuous g :=
    (hc.comp (continuous_polynomial_restricted_area P hd n U hU)).sub (continuous_const.mul continuous_id)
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
#print axioms Lemniscate22.continuous_polynomial_restricted_area
#print axioms Lemniscate22.polynomial_restricted_clock_growth
