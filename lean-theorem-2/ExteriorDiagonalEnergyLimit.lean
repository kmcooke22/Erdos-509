import ExteriorDiagonalFromEnergy
import Mathlib.Topology.Algebra.InfiniteSum.Real

namespace Lemniscate22
open Set Filter Complex
open scoped Topology BigOperators

/-- Any pre-boundary weighted Dirichlet estimate on concentric collars
gives the exact unweighted diagonal energy at the unit boundary. -/
theorem exterior_diagonal_energy_limit {r : ℝ} (hr₀ : 0<r) (hr : r<1)
    (b : ℕ → ℂ)
    (hEst : ∀ s : ℝ, 1<s → s<r⁻¹ →
      ∀ I : Finset ℕ,
        (∑ n ∈ I, (n+1:ℕ) * ‖b n‖^2 *((s^2)⁻¹)^(n+1)) ≤ -Real.log (1-(s*r)^2)) :
    ∃ D ≤ -Real.log (1-r^2), HasSum (fun n : ℕ => (n+1:ℕ) * ‖b n‖^2) D := by
  let e (n : ℕ) : ℝ := (n+1:ℕ) * ‖b n‖^2
  let A := -Real.log (1-r^2)
  have hW (I : Finset ℕ) : (∑ n ∈ I,e n) ≤ A := by
    have hat : Tendsto (fun t : ℝ => t) (𝓝[>] (1:ℝ)) (𝓝 1) := nhdsWithin_le_nhds
    have hFun : Tendsto (fun s : ℝ => ∑ n ∈ I,e n*((s^2)⁻¹)^(n+1))
        (𝓝[>] (1:ℝ)) (𝓝 (∑ n ∈ I,e n)) := by
      apply tendsto_finset_sum I
      intro n _
      simpa using ((((hat.pow 2).inv₀ (by norm_num : (1:ℝ)^2 ≠ 0)).pow (n+1)).const_mul (e n))
    have hP : 0 < 1-r^2 := sub_pos.mpr ((sq_lt_sq₀ hr₀.le zero_le_one).mpr hr |>.trans_eq (one_pow _))
    have hR : Tendsto (fun s : ℝ => -Real.log (1-(s*r)^2)) (𝓝[>] (1:ℝ)) (𝓝 A) := by
      have H : Tendsto (fun s : ℝ => 1-(s*r)^2) (𝓝[>] (1:ℝ)) (𝓝 (1-r^2)) := by
        simpa using (((hat.mul_const r).pow 2).const_sub (1:ℝ))
      exact ((Real.continuousAt_log hP.ne').tendsto.comp H).neg
    apply le_of_tendsto_of_tendsto hFun hR
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds
      (gt_mem_nhds ((one_lt_inv₀ hr₀).mpr hr))] with s hs hsr
    exact hEst s hs hsr I
  have hs : Summable e :=
    summable_of_sum_le (fun n => by dsimp [e]; positivity) hW
  exact ⟨∑' n,e n, hs.tsum_le_of_sum_le hW,hs.hasSum⟩

end Lemniscate22
#print axioms Lemniscate22.exterior_diagonal_energy_limit
