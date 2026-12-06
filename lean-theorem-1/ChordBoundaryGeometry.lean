import CircularModelDido

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped ENNReal
noncomputable section

def rightConvexCap (K : Set ℂ) (d : ℝ) : Set ℂ := K ∩ {z : ℂ | d ≤ z.re}

def rightBoundaryArc (K : Set ℂ) (d : ℝ) : Set ℂ := frontier K ∩ {z : ℂ | d ≤ z.re}

theorem rightConvexCap_compact {K : Set ℂ} (hK : IsCompact K) (d : ℝ) :
    IsCompact (rightConvexCap K d) := hK.inter_right (isClosed_le continuous_const continuous_re)

theorem rightConvexCap_convex {K : Set ℂ} (hK : Convex ℝ K) (d : ℝ) :
    Convex ℝ (rightConvexCap K d) :=
  hK.inter (convex_halfSpace_ge reCLM.toLinearMap.isLinear d)

/-- Every vertical ordinate of a chord is hit by the exterior boundary
on the chord's right side. This includes a degenerate straight arc. -/
theorem chord_projection_subset_rightBoundaryArc {K : Set ℂ}
    (hK : IsCompact K) (hcK : Convex ℝ K) {d c : ℝ} (hc : 0<c)
    (h0 : (⟨d,-c⟩ : ℂ) ∈ K) (h1 : (⟨d,c⟩ : ℂ) ∈ K) :
    Ioo (-c) c ⊆ Complex.im '' rightBoundaryArc K d := by
  intro y hy
  let w : ℂ := ⟨d,y⟩
  let t := (y+c)/(2*c)
  have ht : 0<t ∧ t<1 := ⟨div_pos (by linarith [hy.1]) (by positivity),
    (div_lt_one (by positivity)).mpr (by linarith [hy.2])⟩
  have hw : w ∈ K := by
    have H := hcK h0 h1 (sub_nonneg.mpr ht.2.le) ht.1.le (sub_add_cancel 1 t)
    have E : (1-t) • (⟨d,-c⟩ : ℂ) + t • (⟨d,c⟩ : ℂ) = w := by
      apply Complex.ext
      · rw [Complex.add_re,Complex.smul_re,Complex.smul_re]
        change (1-t)*d+t*d=d
        ring
      · rw [Complex.add_im,Complex.smul_im,Complex.smul_im]
        change (1-t)*(-c)+t*c=y
        dsimp [t]
        field_simp [hc.ne']
        <;> ring
    exact E ▸ H
  let B := K ∩ {z : ℂ | z.im = y}
  have hB : IsCompact B := hK.inter_right (isClosed_eq continuous_im continuous_const)
  obtain ⟨z,hz,H⟩ := hB.exists_isMaxOn ⟨w,hw,rfl⟩ continuous_re.continuousOn
  have hd : d ≤ z.re := H (show w ∈ B from ⟨hw,rfl⟩)
  have hzF : z ∈ frontier K := by
    refine ⟨subset_closure hz.1,?_⟩
    intro hzInt
    obtain ⟨ε,hε,hεsub⟩ := Metric.isOpen_iff.mp isOpen_interior z hzInt
    let z' := z + ((ε/2:ℝ):ℂ)
    have em : z' ∈ ball z ε := by
      rw [mem_ball,dist_eq_norm]
      change ‖z + ((ε/2:ℝ):ℂ)-z‖ < ε
      rw [add_sub_cancel_left,Complex.norm_real,Real.norm_eq_abs,abs_of_pos (half_pos hε)]
      linarith
    have hz' : z' ∈ B := ⟨interior_subset (hεsub em),by simpa [z',Complex.add_im] using (show z.im = y from hz.2)⟩
    have J : z'.re ≤ z.re := H hz'
    change (z + ((ε/2:ℝ):ℂ)).re ≤ z.re at J
    rw [Complex.add_re,Complex.ofReal_re] at J
    linarith
  exact ⟨z,⟨hzF,hd⟩,hz.2⟩

theorem chord_length_le_rightBoundaryArc {K : Set ℂ}
    (hK : IsCompact K) (hcK : Convex ℝ K) {d c : ℝ} (hc : 0<c)
    (h0 : (⟨d,-c⟩ : ℂ) ∈ K) (h1 : (⟨d,c⟩ : ℂ) ∈ K) :
    ENNReal.ofReal (2*c) ≤ Measure.hausdorffMeasure 1 (rightBoundaryArc K d) := by
  have hLip : LipschitzWith 1 Complex.im := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    rw [Real.dist_eq,← Complex.sub_im, NNReal.coe_one,one_mul,dist_eq_norm]
    exact Complex.abs_im_le_norm (x-y)
  have H := (measure_mono (μ := (Measure.hausdorffMeasure 1 : Measure ℝ))
      (chord_projection_subset_rightBoundaryArc hK hcK hc h0 h1)).trans
    (hLip.hausdorffMeasure_image_le (by norm_num : (0:ℝ) ≤ 1) (rightBoundaryArc K d))
  rw [hausdorffMeasure_real,Real.volume_Ioo,show c - -c = 2*c by ring] at H
  simpa using H

/-- Off the open chord, the cap perimeter is genuine perimeter of the
body. The enclosing disk rules out any extra chord pieces beyond the two contacts. -/
theorem cap_frontier_off_chord_subset_rightBoundaryArc {K : Set ℂ} (hK : IsCompact K)
    {R d c : ℝ} (hR : 0<R) (hc : 0<c) (hKBall : K ⊆ closedBall 0 R)
    (hdc : d^2+c^2=R^2) :
    frontier (rightConvexCap K d) \ verticalChordOpen d c ⊆ rightBoundaryArc K d := by
  intro z hz
  have hzK := (rightConvexCap_compact hK d).isClosed.frontier_subset hz.1
  have hzKd : d ≤ z.re := hzK.2
  refine ⟨⟨subset_closure hzK.1,?_⟩,hzKd⟩
  intro hint
  by_cases ht : d < z.re
  · have hU : IsOpen (interior K ∩ {w : ℂ | d < w.re}) :=
      isOpen_interior.inter (isOpen_lt continuous_const continuous_re)
    have hsub : interior K ∩ {w : ℂ | d < w.re} ⊆ rightConvexCap K d :=
      fun w hw => ⟨interior_subset hw.1,(show d < w.re from hw.2).le⟩
    exact hz.1.2 (interior_maximal hsub hU ⟨hint,ht⟩)
  · have he : z.re = d := le_antisymm (le_of_not_gt ht) hzKd
    have hiBall : z ∈ interior (closedBall (0:ℂ) R) := interior_mono hKBall hint
    rw [interior_closedBall' _ _] at hiBall
    have hdisk := (sq_lt_sq₀ (norm_nonneg _) hR.le).mpr (mem_ball_zero_iff.mp hiBall)
    have H : z.re^2+z.im^2 = ‖z‖^2 := by
      rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply]
      ring
    rw [← H,he,← hdc] at hdisk
    have ht' : |z.im|<c := (sq_lt_sq₀ (abs_nonneg _) hc.le).mp (by rw [sq_abs]; linarith)
    exact hz.2 ⟨he,abs_lt.mp ht'⟩

/-- Any outward cap of a disk is contained in the half disk about its own
chord midpoint. This covers the long-arc case separately from Dido. -/
theorem outward_cap_subset_centered_chord_disk {K : Set ℂ} {R d c : ℝ}
    (hKBall : K ⊆ closedBall 0 R) (hR : 0 ≤ R) (hd : 0 ≤ d) (hc : 0 ≤ c)
    (hE : d^2+c^2 = R^2) :
    (fun z : ℂ => -(d:ℂ)+z) '' rightConvexCap K d ⊆ rightDiskCap c 0 := by
  rintro _ ⟨z,hz,rfl⟩
  have hz' : d ≤ z.re := hz.2
  refine ⟨mem_closedBall_zero_iff.mpr ?_,?_⟩
  · have H := (sq_le_sq₀ (norm_nonneg z) hR).mpr (mem_closedBall_zero_iff.mp (hKBall hz.1))
    have hzN : ‖z‖^2 = z.re^2+z.im^2 := by rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply]; ring
    have htN : ‖-(d:ℂ)+z‖^2 = (z.re-d)^2+z.im^2 := by
      rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply,Complex.add_re,Complex.add_im]
      simp only [Complex.neg_re, Complex.neg_im, Complex.ofReal_re, Complex.ofReal_im, neg_zero, zero_add]
      ring
    apply (sq_le_sq₀ (norm_nonneg _) hc).mp
    change ‖-(d:ℂ)+z‖^2 ≤ c^2
    rw [htN]
    rw [hzN] at H
    nlinarith [mul_nonneg hd (sub_nonneg.mpr hz')]
  · change 0 ≤ (-(d:ℂ)+z).re
    rw [Complex.add_re,Complex.neg_re,Complex.ofReal_re]
    linarith

end
end Lemniscate22
#print axioms Lemniscate22.chord_length_le_rightBoundaryArc
#print axioms Lemniscate22.cap_frontier_off_chord_subset_rightBoundaryArc
#print axioms Lemniscate22.outward_cap_subset_centered_chord_disk
