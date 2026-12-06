import PolynomialLevelAreaContinuity
import Mathlib.MeasureTheory.Integral.Bochner.Basic
open scoped ENNReal Polynomial Topology
namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Filter
noncomputable section

theorem continuous_weighted_polynomial_sublevel {P : ℂ[X]} (hd : 0<P.natDegree)
    {w : ℂ → ℝ} (hw : Integrable w) (hn : ∀ z, 0≤w z) (hm : Measurable w) :
    Continuous (fun s : ℝ => ∫ z in {z : ℂ | ‖P.eval z‖≤s}, w z) := by
  let μ := (volume : Measure ℂ).withDensity (fun z => ENNReal.ofReal (w z))
  let A (t : ℝ) := {z : ℂ | ‖P.eval z‖ ≤ t}
  have hA (t : ℝ) : MeasurableSet (A t) :=
    (isCompact_polynomial_norm_sublevel P hd t).isClosed.measurableSet
  have hlim : (∫⁻ z, ENNReal.ofReal (w z)) ≠ ∞ := by
    rw [← ofReal_integral_eq_lintegral_ofReal hw (Filter.Eventually.of_forall hn)]
    exact ENNReal.ofReal_ne_top
  have hfin (s : Set ℂ) : μ s ≠ ∞ := by
    have hμ : μ univ ≠ ∞ := by
      rw [MeasureTheory.withDensity_apply _ MeasurableSet.univ,Measure.restrict_univ]
      exact hlim
    exact ne_top_of_le_ne_top hμ (measure_mono (subset_univ _))
  have Hmeas : Continuous (fun s => μ (A s)) := by
    apply continuous_iff_continuousAt.mpr
    intro s
    change Tendsto (fun t => μ (A t)) (𝓝 s) (𝓝 (μ (A s)))
    apply tendsto_measure_of_ae_tendsto_indicator (𝓝 s) (hA s) hA (hA (s+1)) (hfin _)
    · filter_upwards [gt_mem_nhds (show s<s+1 by linarith)] with t ht z hz
      exact le_trans hz ht.le
    · have hzero : μ {z : ℂ | ‖P.eval z‖ = s} = 0 :=
        withDensity_absolutelyContinuous _ _ (polynomial_norm_level_volume_zero P hd s)
      have H : ∀ᵐ z : ℂ ∂μ, ‖P.eval z‖ ≠ s := by
        change ∀ᵐ z : ℂ ∂μ, z ∉ {z : ℂ | ‖P.eval z‖ = s}
        exact ae_iff.mpr (by simpa using hzero)
      filter_upwards [H] with z hz
      rcases lt_or_gt_of_ne hz with h | h
      · filter_upwards [lt_mem_nhds h] with t ht
        exact iff_of_true ht.le h.le
      · filter_upwards [gt_mem_nhds h] with t ht
        exact iff_of_false (not_le.mpr ht) (not_le.mpr h)
  have Eq (s : ℝ) : (μ (A s)).toReal = ∫ z in A s, w z := by
    rw [MeasureTheory.withDensity_apply _ (hA s),← ofReal_integral_eq_lintegral_ofReal hw.integrableOn
      (Filter.Eventually.of_forall hn), ENNReal.toReal_ofReal (integral_nonneg hn)]
  have C : Continuous (fun s : ℝ => (μ (A s)).toReal) := by
    apply continuous_iff_continuousAt.mpr
    intro s
    change Tendsto (ENNReal.toReal ∘ (fun t : ℝ => μ (A t))) (𝓝 s) (𝓝 ((μ (A s)).toReal))
    have HT : Tendsto (fun t : ℝ => μ (A t)) (𝓝 s) (𝓝 (μ (A s))) := Hmeas.continuousAt
    exact (ENNReal.continuousAt_toReal (hfin (A s))).tendsto.comp HT
  convert C using 1
  exact funext fun s => (Eq s).symm

end
end Lemniscate22
#print axioms Lemniscate22.continuous_weighted_polynomial_sublevel
