import FavardArcCalibration

namespace Lemniscate22
open Set
open scoped BigOperators
noncomputable section

theorem favardSector_model_value {L a : ℝ} (hL : 1 < L)
    (ha0 : 0 < a) (haπ : a ≤ Real.pi/2) :
    let c := Real.sin a
    let b := Real.arcsin (c/L)
    let p := extendedLensPerimeter b
    Real.sin a * Real.cos a + c^2/2*lensAreaEnvelope p - L*c/2*p =
      favardSectorScore L a := by
  have hLp : 0 < L := by linarith
  let c := Real.sin a
  let b := Real.arcsin (c/L)
  have hc : 0 < c := Real.sin_pos_of_pos_of_lt_pi ha0 (haπ.trans_lt (by linarith [Real.pi_pos]))
  have hc1 : c ≤ 1 := Real.sin_le_one _
  have hcb : 0 < c/L := div_pos hc hLp
  have hcb1 : c/L < 1 := (div_lt_one hLp).mpr (hc1.trans_lt hL)
  have hb0 : 0 < b := Real.arcsin_pos.mpr hcb
  have hb1 : b < Real.pi/2 := Real.arcsin_lt_pi_div_two.mpr hcb1
  have hb : b ∈ Icc 0 (Real.pi/2) := ⟨hb0.le,hb1.le⟩
  have hsin : Real.sin b = c/L := Real.sin_arcsin (by linarith) hcb1.le
  have hsin0 : Real.sin b ≠ 0 := hsin ▸ hcb.ne'
  have hsqrt : favardSectorRoot L a = L * Real.cos b := by
    have hsq : 0 ≤ L^2-c^2 := by nlinarith [hc1,hc, hLp]
    have E : Real.cos b = favardSectorRoot L a / L := by
      dsimp [b]
      rw [Real.cos_arcsin,show 1 - (c/L)^2 = (L^2-c^2)/L^2 by field_simp <;> ring,
        Real.sqrt_div hsq,Real.sqrt_sq hLp.le]
      rfl
    rw [E]
    field_simp [hLp.ne']
  change c*Real.cos a + c^2/2*lensAreaEnvelope (extendedLensPerimeter b) -
    L*c/2*extendedLensPerimeter b = favardSectorScore L a
  rw [lensAreaEnvelope,lens_angle_of_actual_perimeter hb,extendedLensArea_eq b hb0 hsin0,
    extendedLensPerimeter_eq_of_interior hb0 (hb1.trans (by linarith [Real.pi_pos]))]
  unfold favardSectorScore lensArea lensPerimeter
  change c*Real.cos a + c^2/2*(2*(b-Real.sin b*Real.cos b)/(Real.sin b)^2) -
    L*c/2*(4*b/Real.sin b) = c*Real.cos a - L^2*b - c*favardSectorRoot L a
  rw [hsqrt,hsin]
  field_simp [hc.ne',hLp.ne']
  <;> ring

theorem favardSector_bound {L a p : ℝ} (hL : 1<L) (ha0 : 0<a) (ha : a ≤ Real.pi/2)
    (hp : p ∈ Icc 4 (2*Real.pi)) :
    Real.sin a * Real.cos a + (Real.sin a)^2/2*lensAreaEnvelope p -
      L*Real.sin a/2*p ≤ favardSectorScore L a := by
  have hc : 0 < Real.sin a := Real.sin_pos_of_pos_of_lt_pi ha0 (ha.trans_lt (by linarith [Real.pi_pos]))
  have H := favard_arc_score_max hL hc (Real.sin_le_one a) hp
  have K := favardSector_model_value hL ha0 ha
  dsimp only at H K
  linarith

theorem favardSector_endpoint_value {θ : ℝ} (h0 : 0<θ) (h1 : θ<Real.pi/2) :
    let L := 1/Real.sin θ
    2 * favardSectorScore L (Real.pi/2) =
      lensAreaEnvelope (extendedLensPerimeter θ) - L * extendedLensPerimeter θ := by
  let L := 1/Real.sin θ
  have hp : 0<Real.pi/2 := by positivity
  have hs : 0<Real.sin θ := Real.sin_pos_of_pos_of_lt_pi h0 (h1.trans (by linarith [Real.pi_pos]))
  have hs' : Real.sin θ < 1 := by
    rw [← Real.sin_pi_div_two]
    exact Real.strictMonoOn_sin ⟨by linarith [Real.pi_pos],h1.le⟩
      ⟨by linarith [Real.pi_pos],le_rfl⟩ h1
  have hL : 1<L := (lt_div_iff₀ hs).mpr (by simpa using hs')
  have H := favardSector_model_value hL hp le_rfl
  dsimp only at H
  rw [Real.sin_pi_div_two,Real.cos_pi_div_two] at H
  have E : Real.arcsin (1/L) = θ := by
    rw [show 1/L = Real.sin θ by simp [L]]
    exact Real.arcsin_sin (by linarith [Real.pi_pos]) h1.le
  rw [E] at H
  change 2 * favardSectorScore L (Real.pi/2) = _
  linarith

/-- The sharp scalar Favard inequality for any genuine sector decomposition.
The inputs are the Dido cap bounds and the actual arc lengths. -/
theorem favard_from_normalized_sector_decomposition {ι : Type*} (I : Finset ι)
    (a p A : ι → ℝ) {q : ℝ} (hq : q ∈ Ioo 4 (2*Real.pi))
    (ha : ∀ i ∈ I, a i ∈ Ioc 0 (Real.pi/2))
    (hp : ∀ i ∈ I, p i ∈ Icc 4 (2*Real.pi))
    (hs : ∑ i ∈ I, a i = Real.pi)
    (hlen : ∑ i ∈ I, Real.sin (a i)/2*p i ≤ q)
    (hcap : ∀ i ∈ I, A i ≤ Real.sin (a i)*Real.cos (a i) +
      (Real.sin (a i))^2/2*lensAreaEnvelope (p i)) :
    (∑ i ∈ I, A i) ≤ lensAreaEnvelope q := by
  let θ := lensAngleOfPerimeter q
  have hθ : θ ∈ Icc 0 (Real.pi/2) := (perimeterToLensAngleHomeo (clippedLensPerimeter q)).2
  have hq' : extendedLensPerimeter θ = q :=
    extendedLensPerimeter_lensAngleOfPerimeter (Ioo_subset_Icc_self hq)
  have hθ0 : 0 < θ := by
    refine lt_of_le_of_ne hθ.1 ?_
    intro E
    rw [← E,extendedLensPerimeter_zero] at hq'
    exact hq.1.ne hq'
  have hθ1 : θ < Real.pi/2 := by
    refine lt_of_le_of_ne hθ.2 ?_
    intro E
    rw [E,extendedLensPerimeter_top] at hq'
    exact hq.2.ne hq'.symm
  let L := 1 / Real.sin θ
  have hs0 : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi hθ0 (by linarith [hθ.2,Real.pi_pos])
  have hs1 : Real.sin θ < 1 := by
    rw [← Real.sin_pi_div_two]
    exact Real.strictMonoOn_sin ⟨by linarith [Real.pi_pos],hθ.2⟩
      ⟨by linarith [Real.pi_pos],le_rfl⟩ hθ1
  have hL : 1 < L := (lt_div_iff₀ hs0).mpr (by simpa using hs1)
  have H := Finset.sum_le_sum (fun i hi => show A i - L * (Real.sin (a i)/2*p i) ≤
      favardSectorScore L (a i) by
    have H' := favardSector_bound hL (ha i hi).1 (ha i hi).2 (hp i hi)
    have H'' := hcap i hi
    linarith) (s := I)
  have HC := H.trans (favardSectorScore_sum_le_two I a hL
    (fun i hi => ⟨(ha i hi).1.le,(ha i hi).2⟩) hs)
  rw [show 2 * favardSectorScore L (Real.pi/2) =
    lensAreaEnvelope (extendedLensPerimeter θ) - L * extendedLensPerimeter θ from
      favardSector_endpoint_value hθ0 hθ1,hq',Finset.sum_sub_distrib,← Finset.mul_sum] at HC
  linarith [mul_le_mul_of_nonneg_left hlen (by linarith : 0 ≤ L)]

end
end Lemniscate22
#print axioms Lemniscate22.favardSector_model_value
#print axioms Lemniscate22.favard_from_normalized_sector_decomposition
