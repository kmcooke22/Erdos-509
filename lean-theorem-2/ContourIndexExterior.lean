import ContourIndexLocal
namespace Lemniscate22
open Complex Set MeasureTheory Metric
noncomputable section

theorem contourKernelIntegral_zero_of_far {γ D : ℝ → ℂ}
    {L R : ℝ} (hLR : L ≤ R) (hc : ContinuousOn γ (Icc L R))
    (hD : ContinuousOn D (Icc L R)) (hγ : ∀ t ∈ Icc L R, HasDerivAt γ (D t) t)
    (hclose : γ L = γ R) (w : ℂ)
    (hfar : ∀ t ∈ Icc L R, ‖γ t‖ < ‖w‖) :
    contourKernelIntegral γ D L R w = 0 := by
  have hwpos : 0 < ‖w‖ := (norm_nonneg _).trans_lt (hfar L (left_mem_Icc.mpr hLR))
  have hw : w ≠ 0 := norm_pos_iff.mp hwpos
  have hzero (t : ℝ) (ht : t ∈ Icc L R) : γ t-w ≠ 0 := by
    intro hz
    have hh := hfar t ht
    rw [sub_eq_zero.mp hz] at hh
    exact lt_irrefl _ hh
  let g : ℝ → ℂ := fun t => (γ t-w)/(-w)
  have hdiff (t : ℝ) (ht : t ∈ Icc L R) :
      HasDerivAt (fun t => Complex.log (g t)) (D t/(γ t-w)) t := by
    have H : g t = 1 + γ t/(-w) := by dsimp [g]; field_simp [hw] <;> ring
    have hz : g t ∈ slitPlane := by
      rw [H]
      apply mem_slitPlane_of_norm_lt_one
      rw [norm_div,norm_neg,div_lt_one hwpos]
      exact hfar t ht
    have hh := (Complex.hasDerivAt_log hz).scomp t (((hγ t ht).sub_const w).div_const (-w))
    change HasDerivAt (fun t => Complex.log (g t)) _ t at hh
    have E : (D t/(-w)) • (g t)⁻¹ = D t/(γ t-w) := by
      dsimp [g]
      field_simp [hw,hzero t ht]
    rwa [E] at hh
  have hint : IntervalIntegrable (fun t => D t/(γ t-w)) volume L R :=
    (hD.div (hc.sub continuous_const.continuousOn) hzero).intervalIntegrable_of_Icc hLR
  have H := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (by simpa only [uIcc_of_le hLR] using hdiff) hint
  have hend : g R = g L := by dsimp [g]; rw [hclose]
  rwa [hend,sub_self] at H

theorem contourKernelIntegral_zero_of_unbounded {γ D : ℝ → ℂ}
    {L R : ℝ} (hLR : L ≤ R) (hc : ContinuousOn γ (Icc L R))
    (hD : ContinuousOn D (Icc L R)) (hγ : ∀ t ∈ Icc L R, HasDerivAt γ (D t) t)
    (hclose : γ L = γ R) {S : Set ℂ} (hS : IsPreconnected S)
    (hunbd : ¬ Bornology.IsBounded S)
    (havoid : ∀ w ∈ S, ∀ t ∈ Icc L R, γ t ≠ w) {w : ℂ} (hw : w ∈ S) :
    contourKernelIntegral γ D L R w = 0 := by
  obtain ⟨B,hB⟩ := (isCompact_Icc.image_of_continuousOn hc).isBounded.exists_norm_le
  obtain ⟨v,hv,hvB⟩ : ∃ v ∈ S, B < ‖v‖ := by
    by_contra! h
    exact hunbd (isBounded_iff_forall_norm_le.mpr ⟨B,h⟩)
  rw [contourKernelIntegral_eq_on_preconnected hLR hc hD hγ hclose hS havoid hw hv]
  exact contourKernelIntegral_zero_of_far hLR hc hD hγ hclose v
    (fun t ht => (hB (γ t) ⟨t,ht,rfl⟩).trans_lt hvB)

end
end Lemniscate22
#print axioms Lemniscate22.contourKernelIntegral_zero_of_unbounded
