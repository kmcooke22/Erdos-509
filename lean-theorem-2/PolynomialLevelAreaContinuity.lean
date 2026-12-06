import PolynomialCriticalLevels
import Mathlib.MeasureTheory.Integral.Indicator

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Filter
open scoped ENNReal Polynomial Topology
noncomputable section

theorem isCompact_polynomial_norm_sublevel (P : ℂ[X]) (hd : 0<P.natDegree) (s : ℝ) :
    IsCompact {z : ℂ | ‖P.eval z‖ ≤ s} := by
  have h := P.tendsto_norm_atTop (natDegree_pos_iff_degree_pos.mp hd)
    (tendsto_norm_cobounded_atTop (E := ℂ))
  rw [Metric.cobounded_eq_cocompact] at h
  obtain ⟨K,hK,hsub⟩ := Filter.mem_cocompact'.mp (h.eventually (eventually_gt_atTop s))
  apply hK.of_isClosed_subset (isClosed_le P.continuous.norm continuous_const)
  intro z hz
  apply hsub
  exact not_lt.mpr (show ‖P.eval z‖ ≤ s from hz)

/-- Polynomial sublevel areas are continuous across every height,
even at levels where distinct components merge. -/
theorem continuous_polynomial_sublevel_area (P : ℂ[X]) (hd : 0<P.natDegree) :
    Continuous (fun s : ℝ => volume {z : ℂ | ‖P.eval z‖ ≤ s}) := by
  apply continuous_iff_continuousAt.mpr
  intro s
  let A (t : ℝ) := {z : ℂ | ‖P.eval z‖ ≤ t}
  have hA (t : ℝ) : MeasurableSet (A t) :=
    (isCompact_polynomial_norm_sublevel P hd t).isClosed.measurableSet
  have hB := isCompact_polynomial_norm_sublevel P hd (s+1)
  change Tendsto (fun t => volume (A t)) (𝓝 s) (𝓝 (volume (A s)))
  apply tendsto_measure_of_ae_tendsto_indicator (𝓝 s) (hA s) hA (hA (s+1)) hB.measure_lt_top.ne
  · filter_upwards [gt_mem_nhds (show s<s+1 by linarith)] with t ht z hz
    exact le_trans hz ht.le
  · have H : ∀ᵐ z : ℂ ∂volume, ‖P.eval z‖ ≠ s := by
      change ∀ᵐ z : ℂ ∂volume, z ∉ {z : ℂ | ‖P.eval z‖ = s}
      exact ae_iff.mpr (by simpa using polynomial_norm_level_volume_zero P hd s)
    filter_upwards [H] with z hz
    rcases lt_or_gt_of_ne hz with h | h
    · filter_upwards [lt_mem_nhds h] with t ht
      exact iff_of_true ht.le h.le
    · filter_upwards [gt_mem_nhds h] with t ht
      exact iff_of_false (not_le.mpr ht) (not_le.mpr h)

theorem continuous_polynomial_sublevel_real_area (P : ℂ[X]) (hd : 0<P.natDegree) :
    Continuous (fun s : ℝ => (volume {z : ℂ | ‖P.eval z‖ ≤ s}).toReal) := by
  apply continuous_iff_continuousAt.mpr
  intro s
  let f : ℝ → ℝ≥0∞ := fun t => volume {z : ℂ | ‖P.eval z‖ ≤ t}
  have hf : ContinuousAt f s := (continuous_polynomial_sublevel_area P hd).continuousAt
  have hfin : f s ≠ ∞ := (isCompact_polynomial_norm_sublevel P hd s).measure_lt_top.ne
  change ContinuousAt (ENNReal.toReal ∘ f) s
  exact (ENNReal.continuousAt_toReal hfin).comp hf

end
end Lemniscate22
#print axioms Lemniscate22.isCompact_polynomial_norm_sublevel
#print axioms Lemniscate22.continuous_polynomial_sublevel_area
#print axioms Lemniscate22.continuous_polynomial_sublevel_real_area
