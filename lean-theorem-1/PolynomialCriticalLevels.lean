import PolynomialLevelNull
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic

namespace Lemniscate22
open Set Complex Polynomial MeasureTheory Filter
open scoped Polynomial ENNReal
noncomputable section

def criticalNormValues (P : ℂ[X]) : Set ℝ :=
  (fun z : ℂ => ‖P.eval z‖) '' {z | P.derivative.eval z = 0}

theorem finite_criticalNormValues (P : ℂ[X]) (hd : 0<P.natDegree) :
    (criticalNormValues P).Finite := by
  have H : P.derivative ≠ 0 := derivative_ne_zero.mpr hd.ne'
  apply Set.Finite.image
  convert rootSet_finite P.derivative ℂ using 1
  ext z
  rw [mem_rootSet_of_ne H]
  rfl

theorem polynomial_critical_norm_levels_volume_zero (P : ℂ[X]) (hd : 0<P.natDegree) :
    volume {z : ℂ | ‖P.eval z‖ ∈ criticalNormValues P} = 0 := by
  have E : {z : ℂ | ‖P.eval z‖ ∈ criticalNormValues P} =
      ⋃ r ∈ criticalNormValues P, {z : ℂ | ‖P.eval z‖ = r} := by
    ext z
    simp only [mem_setOf_eq,mem_iUnion]
    exact ⟨fun h => ⟨_,h,rfl⟩, by rintro ⟨r,hr,rfl⟩; exact hr⟩
  rw [E]
  exact (measure_biUnion_null_iff (finite_criticalNormValues P hd).countable).2
    (fun r _ => polynomial_norm_level_volume_zero P hd r)

/-- The critical heights can be deleted before integrating any nonnegative
density. In particular there is no hidden area term at a merger. -/
theorem polynomial_lintegral_delete_critical_levels (P : ℂ[X]) (hd : 0<P.natDegree)
    (S : Set ℂ) (f : ℂ→ℝ≥0∞) :
    ∫⁻ z in S \ {z : ℂ | ‖P.eval z‖ ∈ criticalNormValues P}, f z = ∫⁻ z in S, f z := by
  have h := polynomial_critical_norm_levels_volume_zero P hd
  rw [Measure.restrict_congr_set (AEDisjoint.sdiff_ae_eq_left (AEDisjoint.of_null_right h))]

theorem polynomial_open_closed_level_volume (P : ℂ[X]) (hd : 0<P.natDegree) (r : ℝ) :
    volume {z : ℂ | ‖P.eval z‖ < r} = volume {z : ℂ | ‖P.eval z‖ ≤ r} := by
  have E : {z : ℂ | ‖P.eval z‖ < r} =
      {z : ℂ | ‖P.eval z‖ ≤ r} \ {z : ℂ | ‖P.eval z‖ = r} := by
    ext z
    simp [lt_iff_le_and_ne]
  rw [E,measure_sdiff_null (polynomial_norm_level_volume_zero P hd r)]

end
end Lemniscate22
#print axioms Lemniscate22.finite_criticalNormValues
#print axioms Lemniscate22.polynomial_critical_norm_levels_volume_zero
#print axioms Lemniscate22.polynomial_lintegral_delete_critical_levels
#print axioms Lemniscate22.polynomial_open_closed_level_volume
