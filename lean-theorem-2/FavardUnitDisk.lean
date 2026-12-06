import CircumdiskContactCases
import FavardContactTriangle
import FavardDiameterFull

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped ENNReal Topology
noncomputable section

theorem area_linearIsometry_image (e : ℂ ≃ₗᵢ[ℝ] ℂ) {K : Set ℂ} (hK : IsCompact K) :
    volume (e '' K) = volume K := by
  rw [← e.measurePreserving.measure_preimage (hK.image e.continuous).measurableSet.nullMeasurableSet,
    preimage_image_eq _ e.injective]

theorem perimeter_linearIsometry_image (e : ℂ ≃ₗᵢ[ℝ] ℂ) (K : Set ℂ) :
    Measure.hausdorffMeasure 1 (frontier (e '' K)) = Measure.hausdorffMeasure 1 (frontier K) := by
  rw [← show e '' frontier K = frontier (e '' K) from e.toHomeomorph.image_frontier K,
    e.isometry.hausdorffMeasure_image (Or.inr e.surjective)]

theorem area_unitDisk_real :
    (volume (closedBall (0:ℂ) 1)).toReal = Real.pi := by
  let e := Complex.orthonormalBasisOneI.repr
  have hpre : e ⁻¹' closedBall 0 1 = closedBall 0 1 := by ext z; simp
  rw [← hpre,Complex.orthonormalBasisOneI.measurePreserving_repr.measure_preimage
    isClosed_closedBall.measurableSet.nullMeasurableSet,EuclideanSpace.volume_closedBall_fin_two]
  simp [Real.pi_pos.le]

/-- The exact Favard lens area estimate in the normalized enclosing unit
disk. The perimeter budget may be any q in [4,2π] dominating the perimeter. -/
theorem favard_in_smallest_unit_disk {K : Set ℂ}
    (hK : IsCompact K) (hcK : Convex ℝ K) (hN : K.Nonempty)
    (hB : K ⊆ closedBall 0 1)
    (hmin : ∀ (c : ℂ) (r : ℝ), K ⊆ closedBall c r → 1≤r)
    (hfin : Measure.hausdorffMeasure 1 (frontier K) ≠ ⊤)
    {q : ℝ} (hq : q ∈ Icc 4 (2*Real.pi))
    (hLen : (Measure.hausdorffMeasure 1 (frontier K)).toReal ≤ q) :
    (volume K).toReal ≤ lensAreaEnvelope q := by
  rcases unit_disk_contact_cases hK hN hB hmin with ⟨a,ha,han,hna⟩|⟨b,hsub,hv,h0⟩
  · have hna' : ‖-a‖=1 := by simpa using hna
    have hₐ : a ≠ -a := by
      intro H
      have Z : a=0 := by linear_combination H/2
      rw [Z,norm_zero] at hna
      norm_num at hna
    obtain ⟨e,d,c,hc,hdc,h1,h2⟩ := unit_chord_rotation hna hna' hₐ
    have hd : d=0 := by
      have E := congrArg Complex.re (e.map_neg a)
      change (e (-a)).re = (-e a).re at E
      rw [h1,h2,Complex.neg_re] at E
      change d = -d at E
      linarith
    have hc1 : c=1 := by
      rw [hd,zero_pow (by decide : (2:ℕ) ≠ 0),zero_add] at hdc
      exact (sq_eq_sq₀ hc.le zero_le_one).mp (by simpa using hdc)
    let V := e '' K
    have hVb : V ⊆ closedBall 0 1 := by
      rintro _ ⟨z,hz,rfl⟩
      exact mem_closedBall_zero_iff.mpr
        (by rw [e.norm_map]; exact mem_closedBall_zero_iff.mp (hB hz))
    have h0V : (⟨0,-1⟩:ℂ) ∈ V := ⟨a,ha,by rwa [hd,hc1] at h1⟩
    have h1V : (⟨0,1⟩:ℂ) ∈ V := ⟨-a,han,by rwa [hd,hc1] at h2⟩
    have H := favard_diameter_normalized V (hK.image e.continuous)
      (hcK.linear_image e.toLinearEquiv.toLinearMap) hVb h0V h1V
      (by rwa [perimeter_linearIsometry_image e K]) hq (by rwa [perimeter_linearIsometry_image e K])
    rwa [area_linearIsometry_image e hK] at H
  · rcases hq.2.eq_or_lt with hq2|hq2
    · rw [hq2,lensAreaEnvelope_at_circle]
      exact (ENNReal.toReal_mono (isCompact_closedBall (0:ℂ) 1).measure_lt_top.ne
        (measure_mono hB)).trans_eq area_unitDisk_real
    · rcases hq.1.eq_or_lt with hq0|hq0
      · subst q
        have hp : (4:ℝ)<2*Real.pi := by linarith [Real.pi_gt_three]
        have HT : Filter.Tendsto lensAreaEnvelope (𝓝[>] (4:ℝ)) (𝓝 (lensAreaEnvelope 4)) :=
          lensAreaEnvelope_continuous.continuousAt.continuousWithinAt
        apply ge_of_tendsto HT
        filter_upwards [self_mem_nhdsWithin (s := Ioi (4:ℝ)),
          mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hp)] with x hx hx'
        exact favard_of_contact_triangle K b hK hcK hB hv hsub h0 hfin ⟨hx,hx'⟩ (hLen.trans hx.le)
      · exact favard_of_contact_triangle K b hK hcK hB hv hsub h0 hfin ⟨hq0,hq2⟩ hLen

end
end Lemniscate22
#print axioms Lemniscate22.favard_in_smallest_unit_disk
