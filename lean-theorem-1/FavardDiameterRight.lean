import DiameterChordGeometry

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped ENNReal
noncomputable section

theorem lensAreaEnvelope_at_chord : lensAreaEnvelope 4 = 0 := by
  have H : lensAngleOfPerimeter 4 = 0 := by
    rw [← extendedLensPerimeter_zero]
    exact lens_angle_of_actual_perimeter ⟨le_rfl,by positivity⟩
  simp [lensAreaEnvelope,H,extendedLensArea]

theorem lensAreaEnvelope_at_circle : lensAreaEnvelope (2*Real.pi) = Real.pi := by
  have H : lensAngleOfPerimeter (2*Real.pi) = Real.pi/2 := by
    rw [← extendedLensPerimeter_top]
    exact lens_angle_of_actual_perimeter ⟨by positivity,le_rfl⟩
  unfold lensAreaEnvelope
  rw [H,extendedLensArea_eq _ (by positivity) (by simp)]
  simp [lensArea]
  <;> ring

theorem convex_halfDisk_lens_budget {A : Set ℂ} (hA : IsCompact A) (hcA : Convex ℝ A)
    (hB : A ⊆ rightDiskCap 1 0)
    (h0 : (⟨0,-1⟩:ℂ) ∈ A) (h1 : (⟨0,1⟩:ℂ) ∈ A)
    {ℓ : ℝ} (hℓ : 2≤ℓ)
    (houter : Measure.hausdorffMeasure 1 (frontier A \ diameterSeam) ≤ ENNReal.ofReal ℓ) :
    ∃ p ∈ Icc 4 (2*Real.pi), p/2≤ℓ ∧ (volume A).toReal ≤ lensAreaEnvelope p/2 := by
  by_cases h : 2*ℓ≤2*Real.pi
  · refine ⟨2*ℓ,⟨by linarith,h⟩,by ring_nf; linarith,?_⟩
    have E := dido_vertical_cap_closed hA hcA (d := 0) (c := 1) (p := 2*ℓ)
      (by norm_num) ⟨by linarith,h⟩ (fun z hz => (hB hz).2) h0 h1
      (by rw [show 1/2*(2*ℓ)=ℓ by ring]; exact houter)
    simpa [div_eq_mul_inv,mul_comm] using E
  · refine ⟨2*Real.pi,⟨by linarith [Real.pi_gt_three],le_rfl⟩,by linarith,?_⟩
    have H := ENNReal.toReal_mono (isCompact_rightDiskCap 1 0).measure_lt_top.ne
      (measure_mono (μ := (volume : Measure ℂ)) hB)
    rw [show (0:ℝ) = (1:ℝ)*Real.cos (Real.pi/2) by simp,
        rightDiskCap_area (by norm_num : (0:ℝ)<1) ⟨by positivity,le_rfl⟩] at H
    rw [lensAreaEnvelope_at_circle]
    simpa using H

theorem lens_budget_combine_two {p₀ p₁ q A₀ A₁ : ℝ}
    (hp₀ : p₀ ∈ Icc 4 (2*Real.pi)) (hp₁ : p₁ ∈ Icc 4 (2*Real.pi))
    (hq : q ∈ Icc 4 (2*Real.pi)) (hL : (p₀+p₁)/2 ≤ q)
    (hA₀ : A₀≤lensAreaEnvelope p₀/2) (hA₁ : A₁≤lensAreaEnvelope p₁/2) :
    A₀+A₁ ≤ lensAreaEnvelope q := by
  have HC := lensAreaEnvelope_concave.2 hp₀ hp₁ (by norm_num : (0:ℝ)≤1/2)
    (by norm_num : (0:ℝ)≤1/2) (by norm_num : (1:ℝ)/2+1/2=1)
  simp only [smul_eq_mul,show (1:ℝ)/2*p₀+1/2*p₁=(p₀+p₁)/2 by ring] at HC
  have HM := lensAreaEnvelope_monoOn
    (show (p₀+p₁)/2 ∈ Icc 4 (2*Real.pi) from ⟨by linarith [hp₀.1,hp₁.1],by linarith [hp₀.2,hp₁.2]⟩)
    hq hL
  linarith

/-- Diameter case with the body on only one side: the bare chord
contributes length exactly two to the flat cap. -/
theorem favard_diameter_one_side (K : Set ℂ)
    (hK : IsCompact K) (hcK : Convex ℝ K) (hB : K ⊆ rightDiskCap 1 0)
    (h0 : (⟨0,-1⟩:ℂ) ∈ K) (h1 : (⟨0,1⟩:ℂ) ∈ K)
    (hfin : Measure.hausdorffMeasure 1 (frontier K) ≠ ⊤)
    {q : ℝ} (hq : q ∈ Icc 4 (2*Real.pi))
    (hL : (Measure.hausdorffMeasure 1 (frontier K)).toReal ≤ q) :
    (volume K).toReal ≤ lensAreaEnvelope q := by
  by_cases h : ∃ a ∈ K, 0<a.re
  · obtain ⟨a,ha,hap⟩ := h
    let μ := (Measure.hausdorffMeasure 1 : Measure ℂ)
    let X := frontier K \ diameterSeam
    let ℓ := (μ X).toReal
    have Hsub := diameterSeam_subset_frontier_one_side hcK h0 h1 (fun z hz => (hB hz).2)
    have hfinX : μ X ≠ ⊤ := ne_top_of_le_ne_top hfin (measure_mono sdiff_subset)
    have HL := ENNReal.toReal_mono hfinX (diameter_length_le_exterior_one_side hK hcK h0 h1 ha hap)
    have hℓ : 2≤ℓ := by simpa [ℓ,X,μ] using HL
    have hM : MeasurableSet diameterSeam :=
      (isClosed_eq continuous_re continuous_const).measurableSet.inter
        (measurableSet_Ioo.preimage continuous_im.measurable)
    have Hμ : μ (frontier K) = μ X + ENNReal.ofReal 2 := by
      change μ (frontier K) = μ (frontier K \ diameterSeam) + _
      rw [← diameterSeam_length]
      have H := measure_union (disjoint_sdiff_left : Disjoint (frontier K \ diameterSeam) diameterSeam)
        hM (μ := μ)
      rwa [sdiff_union_of_subset Hsub] at H
    have Hq : ℓ+2 ≤ q := by
      rw [show ℓ+2=(μ (frontier K)).toReal by
        rw [Hμ,ENNReal.toReal_add hfinX ENNReal.ofReal_ne_top]; simp [ℓ]]
      exact hL
    obtain ⟨p,hp,hpℓ,hA⟩ := convex_halfDisk_lens_budget hK hcK hB h0 h1 hℓ
      (by rw [ENNReal.ofReal_toReal hfinX])
    have C := lens_budget_combine_two hp (show (4:ℝ)∈Icc 4 (2*Real.pi) from
      ⟨le_rfl,by linarith [Real.pi_gt_three]⟩) hq (by linarith) hA
      (show 0 ≤ lensAreaEnvelope 4/2 by positivity [lensAreaEnvelope_nonneg (4:ℝ)])
    simpa using C
  · have H : volume K = 0 := measure_mono_null (fun z hz =>
      le_antisymm (le_of_not_gt (fun h' => h ⟨z,hz,h'⟩)) (hB hz).2) (verticalLine_volume_zero _)
    rw [H,ENNReal.toReal_zero]
    exact lensAreaEnvelope_nonneg _

end
end Lemniscate22
#print axioms Lemniscate22.favard_diameter_one_side
