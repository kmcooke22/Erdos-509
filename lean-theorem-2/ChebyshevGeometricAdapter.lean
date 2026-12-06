import FeketeControlledEnclosure
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace Lemniscate22
open Set Polynomial Filter
open scoped Polynomial Topology

theorem monic_geometric_bound_of_root_limit {B : ℕ → ℝ}
    (hB : ∀ j, 0 ≤ B j) {c d : ℝ} (hd : 0 < d) (hcd : c < d)
    (hlim : Tendsto (fun j : ℕ => Real.rpow (B j) ((1:ℝ)/j)) atTop (𝓝 c)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ j, B j ≤ C*d^j := by
  have ev := hlim.eventually (gt_mem_nhds hcd)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ev.and (eventually_ge_atTop (1:ℕ)))
  let C := 1 + ∑ j ∈ Finset.range N, B j / d^j
  have hn j : 0 ≤ B j / d^j := div_nonneg (hB j) (pow_nonneg hd.le _)
  have hC : 1 ≤ C := by
    dsimp [C]
    exact le_add_of_nonneg_right (Finset.sum_nonneg fun j _ => hn j)
  refine ⟨C, by linarith, fun j => ?_⟩
  by_cases hj : N ≤ j
  · obtain ⟨hroot, hjp⟩ := hN j hj
    have H := pow_lt_pow_left₀ hroot (Real.rpow_nonneg (hB j) _) (by omega : j ≠ 0)
    change (((B j) ^ (1 / (j:ℝ))) ^ j : ℝ) < d ^ j at H
    rw [← Real.rpow_natCast, ← Real.rpow_mul (hB j),
      div_mul_cancel₀ _ (by exact_mod_cast (by omega : j ≠ 0)), Real.rpow_one] at H
    exact H.le.trans (by nlinarith [mul_nonneg (sub_nonneg.mpr hC) (pow_nonneg hd.le j)])
  · have hJ : j ∈ Finset.range N := Finset.mem_range.mpr (lt_of_not_ge hj)
    have hs := Finset.single_le_sum (f := fun j => B j / d^j) (fun j _ => hn j) hJ
    exact (div_le_iff₀ (pow_pos hd j)).mp (hs.trans (by dsimp [C]; linarith))

end Lemniscate22
#print axioms Lemniscate22.monic_geometric_bound_of_root_limit
