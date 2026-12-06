import Mathlib.Analysis.Calculus.Deriv.MeanValue

namespace Lemniscate22
open Set

/-- Once a path has left a zero-height set, the radial height can gain
at most the path length. No differentiability at the last exit is needed. -/
theorem exterior_collar_path {U : ℝ → ℝ} (hU : Continuous U) {L : ℝ} (hL : 0 ≤ L)
    (h₀ : U 0 ≤ 0) (h₁ : 0 < U 1)
    (hD : ∀ t ∈ Ioo (0:ℝ) 1, 0 < U t →
      DifferentiableAt ℝ U t ∧ deriv U t ≤ L) :
    U 1 ≤ L := by
  let K := Icc (0:ℝ) 1 ∩ U ⁻¹' Iic 0
  have hK : IsCompact K := isCompact_Icc.inter_right (isClosed_Iic.preimage hU)
  have hK₀ : 0 ∈ K := ⟨⟨le_rfl,zero_le_one⟩,h₀⟩
  obtain ⟨a,ha,ham⟩ := hK.exists_isMaxOn ⟨0,hK₀⟩ continuous_id.continuousOn
  have ha₀ : 0 ≤ a := ha.1.1
  have ha₁ : a < 1 := lt_of_le_of_ne ha.1.2 (by
    intro e
    exact h₁.not_ge (e ▸ ha.2))
  have haU : U a = 0 := by
    refine le_antisymm ha.2 (le_of_not_gt ?_)
    intro h
    obtain ⟨x,hx,hxU⟩ := intermediate_value_Icc ha₁.le hU.continuousOn
      (show (0:ℝ) ∈ Icc (U a) (U 1) from ⟨h.le,h₁.le⟩)
    have hxK : x ∈ K := ⟨⟨ha₀.trans hx.1,hx.2⟩,hxU.le⟩
    have hxA : x ≤ a := ham hxK
    have hxE := le_antisymm hxA hx.1
    exact h.ne (hxE ▸ hxU)
  have hbound (t : ℝ) (ht : t ∈ Ioo a 1) :
      DifferentiableAt ℝ U t ∧ deriv U t ≤ L := by
    apply hD t ⟨ha₀.trans_lt ht.1,ht.2⟩
    by_contra! h
    exact ht.1.not_ge (ham (show t∈K from ⟨⟨ha₀.trans ht.1.le,ht.2.le⟩,h⟩))
  obtain ⟨t,ht,he⟩ := exists_deriv_eq_slope U ha₁ hU.continuousOn
    (fun t ht => (hbound t ht).1.differentiableWithinAt)
  have H := (hbound t ht).2
  rw [he,haU,sub_zero,div_le_iff₀ (sub_pos.mpr ha₁)] at H
  exact H.trans (by nlinarith)

end Lemniscate22
#print axioms Lemniscate22.exterior_collar_path
