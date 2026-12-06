import ExteriorExactArea
import Mathlib.Analysis.Normed.Group.Tannery

namespace Lemniscate22
open scoped Topology
open Filter Set

/-- Taking collar radii down to one identifies the exact Laurent energy
with the normalized area deficit. -/
theorem exterior_boundary_energy (A : ℝ → ℝ) (e : ℕ → ℝ)
    (hA : ContinuousAt A 1) (he : ∀ n, 0 ≤ e n) (heS : Summable e)
    (hArea : ∀ t : ℝ, 1 < t →
      A t = Real.pi * (t^2 - ∑' n : ℕ, e n * ((t^2)⁻¹)^n)) :
    HasSum e (1-A 1/Real.pi) := by
  have ht : Tendsto (fun t : ℝ => t) (𝓝[>] (1:ℝ)) (𝓝 1) := nhdsWithin_le_nhds
  have hdom : Tendsto (fun t : ℝ => ∑' n : ℕ, e n*((t^2)⁻¹)^n)
      (𝓝[>] (1:ℝ)) (𝓝 (∑' n, e n)) := by
    apply tendsto_tsum_of_dominated_convergence heS
    · intro n
      have H := (((ht.pow 2).inv₀ (by norm_num : (1:ℝ)^2 ≠ 0)).pow n).const_mul (e n)
      simpa using H
    · filter_upwards [self_mem_nhdsWithin] with t ht'
      have ht₁ : 1 < t := ht'
      intro n
      have hq : (t^2)⁻¹ ≤ 1 :=
        (inv_lt_one_of_one_lt₀ (one_lt_pow₀ ht₁ (by decide : (2:ℕ) ≠ 0))).le
      have hp : 0 ≤ (t^2)⁻¹ := inv_nonneg.mpr (sq_nonneg _)
      rw [Real.norm_of_nonneg (mul_nonneg (he n) (pow_nonneg hp n))]
      calc
        _ ≤ e n * 1 := mul_le_mul_of_nonneg_left (pow_le_one₀ hp hq) (he n)
        _ = _ := mul_one _
  have hlim : Tendsto (fun t : ℝ => Real.pi*(t^2-∑' n : ℕ, e n*((t^2)⁻¹)^n))
      (𝓝[>] (1:ℝ)) (𝓝 (Real.pi*(1-∑' n, e n))) := by
    simpa using ((ht.pow 2).sub hdom).const_mul Real.pi
  have hlimA : Tendsto A (𝓝[>] (1:ℝ)) (𝓝 (A 1)) := hA.mono_left nhdsWithin_le_nhds
  have hh : A =ᶠ[𝓝[>] (1:ℝ)] fun t : ℝ => Real.pi*(t^2-∑' n : ℕ, e n*((t^2)⁻¹)^n) := by
    filter_upwards [self_mem_nhdsWithin] with t ht
    exact hArea t ht
  have hEq := tendsto_nhds_unique hlimA (hlim.congr' hh.symm)
  convert heS.hasSum using 1
  rw [hEq,mul_div_cancel_left₀ _ Real.pi_pos.ne']
  ring

end Lemniscate22
#print axioms Lemniscate22.exterior_boundary_energy
