import VerticalChordSeam

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped ENNReal
noncomputable section

/-- In a convex cap the seam condition of the model Dido inequality follows
from having the chord endpoints. No regularity of the cap is required. -/
theorem circular_model_dido_convex {A : Set ℂ} (hA : IsCompact A) (hcA : Convex ℝ A)
    {R b : ℝ} (hR : 0<R) (hb : b ∈ Ioc 0 (Real.pi/2))
    (hside : A ⊆ {z : ℂ | R*Real.cos b ≤ z.re})
    (h0 : (⟨R*Real.cos b,-(R*Real.sin b)⟩ : ℂ) ∈ A)
    (h1 : (⟨R*Real.cos b,R*Real.sin b⟩ : ℂ) ∈ A)
    (hℓ : Measure.hausdorffMeasure 1
      (frontier A \ verticalChordOpen (R*Real.cos b) (R*Real.sin b)) ≤ ENNReal.ofReal (2*R*b)) :
    (volume A).toReal ≤ R^2*(b-Real.sin b*Real.cos b) := by
  let d := R*Real.cos b
  let c := R*Real.sin b
  let B := leftDiskCap R d
  have hcp : 0 < c := mul_pos hR (Real.sin_pos_of_pos_of_lt_pi hb.1
    (hb.2.trans_lt (by linarith [Real.pi_pos])))
  have hd : 0 ≤ d := mul_nonneg hR.le (Real.cos_nonneg_of_mem_Icc
    ⟨by linarith [hb.1,Real.pi_pos],hb.2⟩)
  have H0 : (⟨d,-c⟩ : ℂ) ∈ B := by
    have H : ‖(⟨d,-c⟩ : ℂ)‖^2 = R^2 := by
      rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply]
      change d*d + (-c)*(-c) = R^2
      dsimp [d,c]
      linear_combination R^2 * Real.sin_sq_add_cos_sq b
    exact ⟨mem_closedBall_zero_iff.mpr ((sq_le_sq₀ (norm_nonneg _) hR.le).mp H.le),by change d ≤ d; exact le_rfl⟩
  have H1 : (⟨d,c⟩ : ℂ) ∈ B := by
    have H : ‖(⟨d,c⟩ : ℂ)‖^2 = R^2 := by
      rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply]
      change d*d + c*c = R^2
      dsimp [d,c]
      linear_combination R^2 * Real.sin_sq_add_cos_sq b
    exact ⟨mem_closedBall_zero_iff.mpr ((sq_le_sq₀ (norm_nonneg _) hR.le).mp H.le),by change d ≤ d; exact le_rfl⟩
  by_cases HE : ∃ a ∈ A, d < a.re
  · obtain ⟨a,ha,har⟩ := HE
    have hbB : (-(R:ℂ)) ∈ B := by
      refine ⟨mem_closedBall_zero_iff.mpr ?_,?_⟩
      · simp [abs_of_nonneg hR.le]
      · simpa using (show -R ≤ d by linarith)
    have hbD : (-(R:ℂ)).re < d := by simpa using (show -R < d by linarith)
    have cvB : Convex ℝ B := (convex_closedBall _ _).inter
      (convex_halfSpace_le reCLM.toLinearMap.isLinear d)
    have hs := vertical_chord_interior_union hcA cvB hcp h0 h1 H0 H1 ha hbB har hbD
    exact circular_model_dido hA hR hb hside hs hℓ
  · have hn : volume A = 0 := measure_mono_null (fun z hz =>
      le_antisymm (le_of_not_gt (fun h => HE ⟨z,hz,h⟩)) (hside hz)) (verticalLine_volume_zero _)
    rw [hn,ENNReal.toReal_zero,← rightDiskCap_area hR ⟨hb.1.le,hb.2⟩]
    exact ENNReal.toReal_nonneg

end
end Lemniscate22
#print axioms Lemniscate22.circular_model_dido_convex
