import ExteriorRadialCauchy

namespace Lemniscate22
open Set Metric Complex Real MeasureTheory
open scoped ENNReal Topology

noncomputable def exteriorRadialLogWeight (δ r : ℝ) : ℝ :=
  (Ioi δ).indicator (fun s => (s^2)⁻¹) r

theorem exterior_radial_log_weight_measurable (δ : ℝ) :
    Measurable (exteriorRadialLogWeight δ) :=
  ((continuous_id.pow 2).measurable.inv).indicator measurableSet_Ioi

theorem exterior_radial_log_weight_nonneg (δ r : ℝ) : 0 ≤ exteriorRadialLogWeight δ r := by
  unfold exteriorRadialLogWeight
  by_cases H : r ∈ Ioi δ
  · rw [indicator_of_mem H]
    positivity
  · rw [indicator_of_notMem H]

theorem exterior_radial_log_weight_bound {δ : ℝ} (hδ : 0<δ) (r : ℝ) :
    ‖exteriorRadialLogWeight δ r‖ ≤ (δ^2)⁻¹ := by
  unfold exteriorRadialLogWeight
  by_cases H : r ∈ Ioi δ
  · rw [indicator_of_mem H,Real.norm_of_nonneg (by positivity)]
    apply inv_anti₀ (sq_pos_of_pos hδ)
    exact (sq_le_sq₀ hδ.le (hδ.trans H).le).mpr H.le
  · rw [indicator_of_notMem H,norm_zero]
    positivity

theorem exterior_radial_log_weight_integral {δ ρ : ℝ} (hδ : 0<δ) (hρ : δ<ρ) :
    (∫ r in Ioo (0:ℝ) ρ, ((r*exteriorRadialLogWeight δ r:ℝ):ℂ)) =
      ((Real.log ρ-Real.log δ:ℝ):ℂ) := by
  unfold exteriorRadialLogWeight
  have he : (fun r => (↑(r*(Ioi δ).indicator (fun s => (s^2)⁻¹) r):ℂ)) =
      (Ioi δ).indicator (fun r => ((r⁻¹:ℝ):ℂ)) := by
    funext r
    by_cases H : r∈Ioi δ
    · rw [indicator_of_mem H,indicator_of_mem H]
      congr 1
      have hn : r ≠ 0 := (hδ.trans H).ne'
      field_simp
    · simp [indicator_of_notMem H]
  rw [he,setIntegral_indicator measurableSet_Ioi]
  rw [show Ioo (0:ℝ) ρ ∩ Ioi δ = Ioo δ ρ from by
      ext r
      simp only [mem_inter_iff,mem_Ioo,mem_Ioi]
      constructor
      · rintro ⟨⟨_,h⟩,h'⟩; exact ⟨h',h⟩
      · rintro ⟨h,h'⟩; exact ⟨⟨hδ.trans h,h'⟩,h⟩]
  rw [setIntegral_congr_set Ioo_ae_eq_Ioc,← intervalIntegral.integral_of_le hρ.le,
    intervalIntegral.integral_ofReal,
    integral_inv (by
      rw [uIcc_of_le hρ.le]
      exact fun h => hδ.not_ge h.1),
    Real.log_div (hδ.trans hρ).ne' hδ.ne']

end Lemniscate22
#print axioms Lemniscate22.exterior_radial_log_weight_integral
