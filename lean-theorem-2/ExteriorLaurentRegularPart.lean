import PolynomialNormalizedExteriorCollar
import Mathlib.Analysis.Complex.RemovableSingularity
open scoped Topology
namespace Lemniscate22
open Set Complex Filter Bornology Metric
noncomputable section

def exteriorCompactified (F : ℂ → ℂ) (w : ℂ) : ℂ :=
  by classical exact if w=0 then 1 else w*F w⁻¹

/-- Remove the normalized leading pole of an exterior holomorphic map. -/
theorem exterior_regular_part {F : ℂ → ℂ}
    (hF : ∀ z∈unitExterior, AnalyticAt ℂ F z)
    (hInf : Tendsto (fun z => F z/z) (cobounded ℂ) (𝓝 1)) :
    ∃ B : ℂ → ℂ, DifferentiableOn ℂ B (ball 0 1) ∧
      (∀ z∈unitExterior, F z=z+B z⁻¹) := by
  classical
  let H := exteriorCompactified F
  have H0 : H 0 = 1 := by simp [H,exteriorCompactified]
  let D := ball (0:ℂ) 1
  have hD : D ∈ 𝓝 (0:ℂ) := ball_mem_nhds _ zero_lt_one
  have hd (w : ℂ) (hw : w∈D) (hwne : w≠0) : DifferentiableAt ℂ H w := by
    have hw₁ : ‖w‖<1 := mem_ball_zero_iff.mp hw
    have hj : w⁻¹∈unitExterior := by
      change 1<‖w⁻¹‖
      rw [norm_inv]
      exact one_lt_inv₀ (norm_pos_iff.mpr hwne) |>.mpr hw₁
    have h := differentiableAt_id.mul ((hF _ hj).differentiableAt.comp w (differentiableAt_id.inv hwne))
    apply h.congr_of_eventuallyEq
    filter_upwards [isOpen_ne.mem_nhds hwne] with z hz
    exact if_neg hz
  have hHlim : Tendsto H (𝓝[≠] (0:ℂ)) (𝓝 (H 0)) := by
    rw [H0]
    have T := hInf.comp (tendsto_inv₀_nhdsNE_zero (α := ℂ))
    apply T.congr'
    filter_upwards [self_mem_nhdsWithin] with w hw
    have hwne : w≠0 := hw
    change F w⁻¹ / w⁻¹ = H w
    simp [H,exteriorCompactified,hwne,div_eq_mul_inv,mul_comm]
  have hHcont : ContinuousAt H 0 := by
    change Tendsto H (𝓝 (0:ℂ)) (𝓝 (H 0))
    rw [← nhdsNE_sup_pure]
    simp only [tendsto_sup, tendsto_pure_nhds]
    exact ⟨hHlim,by simp⟩
  have hHD : DifferentiableOn ℂ H D := by
    apply (Complex.differentiableOn_compl_singleton_and_continuousAt_iff hD).mp
    refine ⟨?_,hHcont⟩
    intro w hw
    exact (hd w hw.1 hw.2).differentiableWithinAt
  let B := dslope H 0
  refine ⟨B, (Complex.differentiableOn_dslope hD).mpr hHD,?_⟩
  intro z hz
  have hz' : 1<‖z‖ := hz
  have hzne : z≠0 := norm_pos_iff.mp (zero_lt_one.trans hz')
  unfold B
  rw [dslope_of_ne _ (inv_ne_zero hzne),slope_def_field,H0,sub_zero]
  rw [show H z⁻¹ = z⁻¹*F z from by simp [H,exteriorCompactified,inv_ne_zero hzne]]
  field_simp [hzne] <;> ring
end
end Lemniscate22
#print axioms Lemniscate22.exterior_regular_part
