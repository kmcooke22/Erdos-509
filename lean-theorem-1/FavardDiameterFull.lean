import FavardDiameterRight

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped ENNReal
noncomputable section

private def diamNeg : ℂ ≃ₗᵢ[ℝ] ℂ := LinearIsometryEquiv.neg ℝ

private theorem diamNeg_app (z : ℂ) : diamNeg z = -z := rfl

private theorem diamNeg_image_leftHalf (S : Set ℂ) :
    diamNeg '' (S ∩ {z : ℂ | z.re≤0}) = (diamNeg '' S) ∩ {z : ℂ | 0≤z.re} := by
  ext w
  constructor
  · rintro ⟨z,⟨hz,hr⟩,rfl⟩
    refine ⟨mem_image_of_mem _ hz,?_⟩
    have H : z.re ≤ 0 := hr
    simpa [diamNeg_app,Complex.neg_re] using neg_nonneg.mpr H
  · rintro ⟨⟨z,hz,rfl⟩,hr⟩
    refine ⟨z,⟨hz,?_⟩,rfl⟩
    have H : 0≤(diamNeg z).re := hr
    rw [diamNeg_app,Complex.neg_re] at H
    exact neg_nonneg.mp H

private theorem diamNeg_closedBall {K : Set ℂ} (hKb : K ⊆ closedBall 0 1) :
    diamNeg '' K ⊆ closedBall 0 1 := by
  rintro _ ⟨z,hz,rfl⟩
  exact mem_closedBall_zero_iff.mpr
    (by rw [diamNeg.norm_map]; exact mem_closedBall_zero_iff.mp (hKb hz))

private theorem diamNeg_volume {K : Set ℂ} (hK : IsCompact K) :
    volume (diamNeg '' K) = volume K := by
  rw [← diamNeg.measurePreserving.measure_preimage
    (hK.image diamNeg.continuous).measurableSet.nullMeasurableSet,preimage_image_eq _ diamNeg.injective]

private theorem diamNeg_frontier_length (K : Set ℂ) :
    Measure.hausdorffMeasure 1 (frontier (diamNeg '' K)) = Measure.hausdorffMeasure 1 (frontier K) := by
  rw [← show diamNeg '' frontier K = frontier (diamNeg '' K) from diamNeg.toHomeomorph.image_frontier K,
    diamNeg.isometry.hausdorffMeasure_image (Or.inr diamNeg.surjective)]

private theorem diamNeg_endpoints {K : Set ℂ}
    (h0 : (⟨0,-1⟩:ℂ) ∈ K) (h1 : (⟨0,1⟩:ℂ) ∈ K) :
    (⟨0,-1⟩:ℂ) ∈ diamNeg '' K ∧ (⟨0,1⟩:ℂ) ∈ diamNeg '' K := by
  constructor
  · refine ⟨⟨0,1⟩,h1,?_⟩
    rw [diamNeg_app]; apply Complex.ext <;> simp
  · refine ⟨⟨0,-1⟩,h0,?_⟩
    rw [diamNeg_app]; apply Complex.ext <;> simp

/-- Sharp diameter-case Favard estimate for an actual body in the unit disk. -/
theorem favard_diameter_normalized (K : Set ℂ)
    (hK : IsCompact K) (hcK : Convex ℝ K) (hKb : K ⊆ closedBall 0 1)
    (h0 : (⟨0,-1⟩:ℂ) ∈ K) (h1 : (⟨0,1⟩:ℂ) ∈ K)
    (hfin : Measure.hausdorffMeasure 1 (frontier K) ≠ ⊤)
    {q : ℝ} (hq : q ∈ Icc 4 (2*Real.pi))
    (hL : (Measure.hausdorffMeasure 1 (frontier K)).toReal ≤ q) :
    (volume K).toReal ≤ lensAreaEnvelope q := by
  classical
  let V := diamNeg '' K
  have hV : IsCompact V := hK.image diamNeg.continuous
  have hcV : Convex ℝ V := hcK.linear_image diamNeg.toLinearEquiv.toLinearMap
  have hVb := diamNeg_closedBall hKb
  have h0v := (diamNeg_endpoints h0 h1).1
  have h1v := (diamNeg_endpoints h0 h1).2
  have Lneg := diamNeg_frontier_length K
  have hfinV : Measure.hausdorffMeasure 1 (frontier V) ≠ ⊤ := by
    change Measure.hausdorffMeasure 1 (frontier (diamNeg '' K)) ≠ ⊤
    rwa [Lneg]
  by_cases hR : ∃ a ∈ K, 0<a.re
  · by_cases hLft : ∃ b ∈ K, b.re<0
    · obtain ⟨a,ha,hap⟩ := hR
      obtain ⟨b,hb,hbn⟩ := hLft
      let A := rightConvexCap K 0
      let B := K ∩ {z : ℂ | z.re≤0}
      let L := frontier K ∩ {z : ℂ | z.re≤0}
      let F := rightBoundaryArc K 0
      let μ := (Measure.hausdorffMeasure 1 : Measure ℂ)
      have hAuB : A ∪ B=K := by
        ext z
        constructor
        · rintro (h|h); exact h.1; exact h.1
        · intro hz
          rcases le_total 0 z.re with h|h
          · exact Or.inl ⟨hz,h⟩
          · exact Or.inr ⟨hz,h⟩
      have cvA : Convex ℝ A := rightConvexCap_convex hcK 0
      have cvB : Convex ℝ B := hcK.inter (convex_halfSpace_le reCLM.toLinearMap.isLinear 0)
      have hs : diameterSeam ⊆ interior K := by
        rw [← hAuB]
        exact vertical_chord_interior_union cvA cvB (by norm_num : (0:ℝ)<1)
          ⟨h0,by norm_num⟩ ⟨h1,by norm_num⟩ ⟨h0,by norm_num⟩ ⟨h1,by norm_num⟩
          ⟨ha,hap.le⟩ ⟨hb,hbn.le⟩ hap hbn
      have hFL : F∪L=frontier K := by
        ext z
        constructor
        · rintro (h|h); exact h.1; exact h.1
        · intro hz
          rcases le_total 0 z.re with h|h
          · exact Or.inl ⟨hz,h⟩
          · exact Or.inr ⟨hz,h⟩
      have htwo : F∩L ⊆ ({(⟨0,-1⟩:ℂ),(⟨0,1⟩:ℂ)}:Set ℂ) := by
        rintro z ⟨hz,hw⟩
        have hz0 : z.re=0 := le_antisymm hw.2 hz.2
        have hn : ‖z‖≤1 := mem_closedBall_zero_iff.mp (hKb (hK.isClosed.frontier_subset hz.1))
        have hn' : z.im^2 ≤ 1 := by
          have Q := (sq_le_sq₀ (norm_nonneg z) (by norm_num : (0:ℝ)≤1)).mpr hn
          rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply,hz0,zero_mul,zero_add] at Q
          nlinarith only [Q]
        have hsq : |z.im|^2 ≤ (1:ℝ)^2 := by
          rw [sq_abs,one_pow]
          exact hn'
        have hAbs : |z.im|≤1 := (sq_le_sq₀ (abs_nonneg _) zero_le_one).mp hsq
        have hNeg := (abs_le.mp hAbs).1
        have hPos := (abs_le.mp hAbs).2
        by_cases h₀ : z.im=-1
        · exact Or.inl (Complex.ext hz0 h₀)
        by_cases h₁ : z.im=1
        · exact Or.inr (Complex.ext hz0 h₁)
        exact False.elim (hz.1.2 (hs ⟨hz0,lt_of_le_of_ne hNeg (Ne.symm h₀),lt_of_le_of_ne hPos h₁⟩))
      haveI : NullSingletonClass μ := Measure.nullSingletonClass_hausdorff ℂ (by norm_num : (0:ℝ)<1)
      have hst : μ (F∩L)=0 := measure_mono_null htwo (((finite_singleton _).insert _).measure_zero μ)
      have Lm : MeasurableSet L := (isClosed_frontier.inter (isClosed_le continuous_re continuous_const)).measurableSet
      have hsLen : μ (frontier K) = μ F+μ L := by
        have H := measure_union_add_inter F Lm (μ := μ)
        rwa [hFL,hst,add_zero] at H
      have hsVol : volume K = volume A+volume B := by
        have Bm : MeasurableSet B := (hK.isClosed.inter (isClosed_le continuous_re continuous_const)).measurableSet
        have hz : volume (A∩B)=0 :=
          measure_mono_null (fun z hz => le_antisymm hz.2.2 hz.1.2) (verticalLine_volume_zero 0)
        have H := measure_union_add_inter A Bm (μ := (volume : Measure ℂ))
        rwa [hAuB,hz,add_zero] at H
      have HLen : μ (rightBoundaryArc V 0)=μ L := by
        rw [← show diamNeg '' L=rightBoundaryArc V 0 from
          (diamNeg_image_leftHalf (frontier K)).trans (by
            change (diamNeg.toHomeomorph '' frontier K) ∩ {z : ℂ | 0≤z.re} = _
            rw [diamNeg.toHomeomorph.image_frontier]
            rfl),
          diamNeg.isometry.hausdorffMeasure_image (Or.inr diamNeg.surjective)]
      have HVol : volume (rightConvexCap V 0)=volume B := by
        have HB : IsCompact B := hK.inter_right (isClosed_le continuous_re continuous_const)
        rw [← show diamNeg '' B=rightConvexCap V 0 from diamNeg_image_leftHalf K,diamNeg_volume HB]
      have fF : μ F≠⊤ := ne_top_of_le_ne_top hfin (measure_mono inter_subset_left)
      have fL : μ L≠⊤ := ne_top_of_le_ne_top hfin (measure_mono inter_subset_left)
      obtain ⟨p₀,hp₀,hℓ₀,hA₀⟩ := favard_actual_vertical_cut hK hcK (R := 1) (d := 0) (c := 1)
        (by norm_num) (by norm_num) (by norm_num) hKb (by norm_num) h0 h1 fF
      obtain ⟨p₁,hp₁,hℓ₁,hA₁⟩ := favard_actual_vertical_cut hV hcV (R := 1) (d := 0) (c := 1)
        (by norm_num) (by norm_num) (by norm_num) hVb (by norm_num) h0v h1v (by rwa [HLen])
      rw [HLen] at hℓ₁
      rw [HVol] at hA₁
      have Hq : (μ F).toReal+(μ L).toReal ≤ q := by
        have Q : (μ (frontier K)).toReal=(μ F).toReal+(μ L).toReal := by
          rw [hsLen,ENNReal.toReal_add fF fL]
        rwa [← Q]
      have hLsum : (p₀+p₁)/2 ≤ q := by linarith only [hℓ₀,hℓ₁,Hq]
      have hAs := lens_budget_combine_two hp₀ hp₁ hq hLsum
        (by simpa [A,div_eq_mul_inv,mul_comm] using hA₀) (by simpa [div_eq_mul_inv,mul_comm] using hA₁)
      have fA : volume A≠⊤ := ne_top_of_le_ne_top hK.measure_lt_top.ne (measure_mono inter_subset_left)
      have fB : volume B≠⊤ := ne_top_of_le_ne_top hK.measure_lt_top.ne (measure_mono inter_subset_left)
      rwa [hsVol,ENNReal.toReal_add fA fB]
    · exact favard_diameter_one_side K hK hcK
        (fun z hz => ⟨hKb hz,le_of_not_gt (fun H => hLft ⟨z,hz,H⟩)⟩) h0 h1 hfin hq hL
  · have HV' : V ⊆ rightDiskCap 1 0 := by
      intro z hz
      refine ⟨hVb hz,?_⟩
      obtain ⟨w,hw,rfl⟩ := hz
      have H : w.re≤0 := le_of_not_gt (fun H => hR ⟨w,hw,H⟩)
      change (0:ℝ)≤(diamNeg w).re
      rw [diamNeg_app,Complex.neg_re]
      exact neg_nonneg.mpr H
    have F := favard_diameter_one_side V hV hcV HV' h0v h1v hfinV hq (by rwa [Lneg])
    rwa [diamNeg_volume hK] at F

end
end Lemniscate22
#print axioms Lemniscate22.favard_diameter_normalized
