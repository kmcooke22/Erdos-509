import LensIsoperimetricEnvelope
import FavardSectorCalibration

namespace Lemniscate22
open Set
open scoped BigOperators
noncomputable section

/-- A lens with angle β has perimeter ratio p(β). -/
theorem lens_angle_of_actual_perimeter {b : ℝ} (hb : b ∈ Icc 0 (Real.pi/2)) :
    lensAngleOfPerimeter (extendedLensPerimeter b) = b := by
  have hp : extendedLensPerimeter b ∈ Icc 4 (2*Real.pi) := by
    rw [← extendedLensPerimeter_range]
    exact ⟨b,hb,rfl⟩
  have hθ : lensAngleOfPerimeter (extendedLensPerimeter b) ∈ Icc 0 (Real.pi/2) :=
    (perimeterToLensAngleHomeo (clippedLensPerimeter (extendedLensPerimeter b))).2
  exact extendedLensPerimeter_strictMonoOn.injOn hθ hb
    (extendedLensPerimeter_lensAngleOfPerimeter hp)

set_option backward.isDefEq.respectTransparency false in
/-- The model cap with circular radius L maximizes area minus L times
arc length, for a chord of half-length c. -/
theorem favard_arc_score_max {L c p : ℝ} (hL : 1 < L) (hc : 0 < c) (hc' : c ≤ 1)
    (hp : p ∈ Icc 4 (2*Real.pi)) :
    let b := Real.arcsin (c/L)
    let p₀ := extendedLensPerimeter b
    c^2/2 * lensAreaEnvelope p - L*c/2 * p ≤
      c^2/2 * lensAreaEnvelope p₀ - L*c/2 * p₀ := by
  let b := Real.arcsin (c/L)
  let p₀ := extendedLensPerimeter b
  let F : ℝ → ℝ := (fun q => c^2/2 * lensAreaEnvelope q) - (fun q => L*c/2 * q)
  have hLp : 0 < L := by linarith
  have hm0 : 0 < c/L := div_pos hc hLp
  have hm1 : c/L < 1 := (div_lt_one hLp).mpr (hc'.trans_lt hL)
  have hb0 : 0 < b := Real.arcsin_pos.mpr hm0
  have hb1 : b < Real.pi/2 := Real.arcsin_lt_pi_div_two.mpr hm1
  have hb : b ∈ Icc 0 (Real.pi/2) := ⟨hb0.le,hb1.le⟩
  have sinB : Real.sin b = c/L := Real.sin_arcsin (by linarith) hm1.le
  have hp₀ : p₀ ∈ Ioo 4 (2*Real.pi) := by
    constructor
    · rw [← extendedLensPerimeter_zero]
      exact extendedLensPerimeter_strictMonoOn ⟨le_rfl,by positivity⟩ hb hb0
    · rw [← extendedLensPerimeter_top]
      exact extendedLensPerimeter_strictMonoOn hb ⟨by positivity,le_rfl⟩ hb1
  have hBP : lensAngleOfPerimeter p₀ = b := lens_angle_of_actual_perimeter hb
  have hF : Continuous F := (lensAreaEnvelope_continuous.const_mul _).sub (continuous_id.const_mul _)
  have hD {q : ℝ} (hq : q ∈ Ioo 4 (2*Real.pi)) :
      HasDerivAt F (c^2/2 * (Real.sin (lensAngleOfPerimeter q))⁻¹ - L*c/2) q := by
    simpa only [F, id_eq, mul_one] using
      (((lensAreaEnvelope_hasDerivAt hq).const_mul (c^2/2)).sub ((hasDerivAt_id q).const_mul (L*c/2)))
  have hbelow : MonotoneOn F (Icc 4 p₀) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _) hF.continuousOn
    · rw [interior_Icc]
      exact fun q hq => (hD ⟨hq.1,hq.2.trans hp₀.2⟩).differentiableAt.differentiableWithinAt
    · rw [interior_Icc]
      intro q hq
      have hqi : q ∈ Ioo 4 (2*Real.pi) := ⟨hq.1,hq.2.trans hp₀.2⟩
      rw [(hD hqi).deriv]
      have Hθ : lensAngleOfPerimeter q ∈ Icc 0 (Real.pi/2) :=
        (perimeterToLensAngleHomeo (clippedLensPerimeter q)).2
      have HC : 0 < lensAngleOfPerimeter q := by
        refine lt_of_le_of_ne Hθ.1 ?_
        intro E
        have K := extendedLensPerimeter_lensAngleOfPerimeter (Ioo_subset_Icc_self hqi)
        rw [← E,extendedLensPerimeter_zero] at K
        exact hqi.1.ne K
      have Hs : 0 < Real.sin (lensAngleOfPerimeter q) :=
        Real.sin_pos_of_pos_of_lt_pi HC (Hθ.2.trans_lt (by linarith [Real.pi_pos]))
      have ht : lensAngleOfPerimeter q ≤ b := hBP ▸
        lensAngleOfPerimeter_strictMonoOn.monotoneOn (Ioo_subset_Icc_self hqi)
          (Ioo_subset_Icc_self hp₀) hq.2.le
      have hs : Real.sin (lensAngleOfPerimeter q) ≤ c/L := sinB ▸
        Real.strictMonoOn_sin.monotoneOn ⟨by linarith [Hθ.1,Real.pi_pos],Hθ.2⟩
          ⟨by linarith [Real.pi_pos],hb.2⟩ ht
      have hI : L/c ≤ (Real.sin (lensAngleOfPerimeter q))⁻¹ := by
        rw [← inv_div]
        exact inv_anti₀ Hs hs
      have hY := mul_le_mul_of_nonneg_left hI (by positivity : 0 ≤ c^2/2)
      rw [show c^2/2*(L/c) = L*c/2 by field_simp <;> ring] at hY
      linarith
  have habove : AntitoneOn F (Icc p₀ (2*Real.pi)) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) hF.continuousOn
    · rw [interior_Icc]
      exact fun q hq => (hD ⟨hp₀.1.trans hq.1,hq.2⟩).differentiableAt.differentiableWithinAt
    · rw [interior_Icc]
      intro q hq
      have hqi : q ∈ Ioo 4 (2*Real.pi) := ⟨hp₀.1.trans hq.1,hq.2⟩
      rw [(hD hqi).deriv]
      have Hθ : lensAngleOfPerimeter q ∈ Icc 0 (Real.pi/2) :=
        (perimeterToLensAngleHomeo (clippedLensPerimeter q)).2
      have ht : b ≤ lensAngleOfPerimeter q := hBP ▸
        lensAngleOfPerimeter_strictMonoOn.monotoneOn (Ioo_subset_Icc_self hp₀)
          (Ioo_subset_Icc_self hqi) hq.1.le
      have hs : c/L ≤ Real.sin (lensAngleOfPerimeter q) := sinB ▸
        Real.strictMonoOn_sin.monotoneOn ⟨by linarith [Real.pi_pos],hb.2⟩
          ⟨by linarith [Hθ.1,Real.pi_pos],Hθ.2⟩ ht
      have hI : (Real.sin (lensAngleOfPerimeter q))⁻¹ ≤ L/c := by
        rw [← inv_div]
        exact inv_anti₀ hm0 hs
      have hY := mul_le_mul_of_nonneg_left hI (by positivity : 0 ≤ c^2/2)
      rw [show c^2/2*(L/c) = L*c/2 by field_simp <;> ring] at hY
      linarith
  change F p ≤ F p₀
  rcases le_total p p₀ with h | h
  · exact hbelow ⟨hp.1,h⟩ ⟨hp₀.1.le,le_rfl⟩ h
  · exact habove ⟨le_rfl,hp₀.2.le⟩ ⟨h,hp.2⟩ h

end
end Lemniscate22
#print axioms Lemniscate22.lens_angle_of_actual_perimeter
#print axioms Lemniscate22.favard_arc_score_max
