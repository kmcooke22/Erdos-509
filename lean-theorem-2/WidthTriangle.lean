import CompactPlanarWidth
import CircumdiskContactPerimeter

namespace Lemniscate22
open Set Complex MeasureTheory Metric

private theorem sum_three_abs_sub_le {x y z w : ℝ}
    (h1 : |x-y| ≤ w) (h2 : |y-z| ≤ w) (h3 : |z-x| ≤ w) :
    |x-y| + |y-z| + |z-x| ≤ 2*w := by
  simp only [abs_eq_max_neg] at *
  grind

private theorem pair_projection_le_planarWidth {K : Set ℂ}
    (hK : IsCompact K) {z w : ℂ} (hz : z ∈ K) (hw : w ∈ K) (θ : ℝ) :
    |planeProjection θ (z-w)| ≤ planarWidth K θ := by
  let f := planeProjection θ
  have hf : Continuous f := continuous_planeProjection.comp (continuous_const.prodMk continuous_id)
  have hi := hK.bddBelow_image hf.continuousOn
  have hs := hK.bddAbove_image hf.continuousOn
  have zw := sub_le_sub (le_csSup hs (mem_image_of_mem f hz)) (csInf_le hi (mem_image_of_mem f hw))
  have wz := sub_le_sub (le_csSup hs (mem_image_of_mem f hw)) (csInf_le hi (mem_image_of_mem f hz))
  rw [map_sub, abs_le]
  change -(sSup (f '' K)-sInf (f '' K)) ≤ f z - f w ∧
    f z - f w ≤ sSup (f '' K)-sInf (f '' K)
  exact ⟨by linarith only [wz],zw⟩

theorem triangle_perimeter_le_integrated_width {K : Set ℂ}
    (hK : IsCompact K) {x y z : ℂ} (hx : x ∈ K) (hy : y ∈ K) (hz : z ∈ K) :
    ‖x-y‖+‖y-z‖+‖z-x‖ ≤ ∫ θ in (0:ℝ)..Real.pi, planarWidth K θ := by
  let P (w : ℂ) (θ : ℝ) := |planeProjection θ w|
  have hP (w : ℂ) : Continuous (P w) :=
    (continuous_planeProjection.comp (continuous_id.prodMk continuous_const)).abs
  have hW := continuous_planarWidth hK
  have H (θ : ℝ) : P (x-y) θ + P (y-z) θ + P (z-x) θ ≤ 2*planarWidth K θ := by
    have h₁ := pair_projection_le_planarWidth hK hx hy θ
    have h₂ := pair_projection_le_planarWidth hK hy hz θ
    have h₃ := pair_projection_le_planarWidth hK hz hx θ
    simp only [map_sub] at h₁ h₂ h₃ ⊢
    simpa only [P,map_sub] using sum_three_abs_sub_le h₁ h₂ h₃
  have A (w : ℂ) : (∫ θ in (0:ℝ)..Real.pi, P w θ) = 2*‖w‖ :=
    integral_abs_real_projection w
  have hI (w : ℂ) := (hP w).intervalIntegrable (μ := volume) 0 Real.pi
  have M := intervalIntegral.integral_mono_on (μ := volume) Real.pi_pos.le
    ((hI (x-y)).add (hI (y-z)) |>.add (hI (z-x)))
    ((continuous_const.mul hW).intervalIntegrable _ _) (fun θ _ => H θ)
  change (∫ θ in (0:ℝ)..Real.pi, P (x-y) θ + P (y-z) θ + P (z-x) θ) ≤
    (∫ θ in (0:ℝ)..Real.pi, 2*planarWidth K θ) at M
  rw [intervalIntegral.integral_add ((hI (x-y)).add (hI (y-z))) (hI (z-x)),
    intervalIntegral.integral_add (hI (x-y)) (hI (y-z)),
    A,A,A,intervalIntegral.integral_const_mul] at M
  linarith

theorem unit_circumdisk_four_le_integrated_width {K : Set ℂ}
    (hK : IsCompact K) (hne : K.Nonempty) (hB : K ⊆ closedBall 0 1)
    (hmin : ∀ (c : ℂ) (r : ℝ), K ⊆ closedBall c r → 1 ≤ r) :
    4 ≤ ∫ θ in (0:ℝ)..Real.pi, planarWidth K θ := by
  rcases unit_disk_contact_cases hK hne hB hmin with ⟨a,ha,hna,hunit⟩ | ⟨b,hb,hv,hzero⟩
  · have H := triangle_perimeter_le_integrated_width hK ha hna ha
    rw [sub_self,norm_zero,add_zero,norm_sub_rev (-a) a,sub_neg_eq_add,← two_smul ℝ a,
      norm_smul,Real.norm_of_nonneg (by norm_num : 0 ≤ (2:ℝ)),hunit,mul_one] at H
    linarith
  · exact (unit_centered_contact_triangle_perimeter b hv hzero).trans
      (triangle_perimeter_le_integrated_width hK (hb (mem_range_self 1))
        (hb (mem_range_self 2)) (hb (mem_range_self 0)))

end Lemniscate22
#print axioms Lemniscate22.unit_circumdisk_four_le_integrated_width
