import CircularModelDidoConvex
import FavardArcCalibration
import Mathlib.MeasureTheory.Group.Measure

namespace Lemniscate22
open Set Complex MeasureTheory
open scoped ENNReal Topology
noncomputable section

private theorem verticalChord_translate (d c s : ℝ) :
    (fun z : ℂ => (s:ℂ)+z) '' verticalChordOpen d c = verticalChordOpen (s+d) c := by
  ext z
  constructor
  · rintro ⟨w,⟨hr,hi⟩,rfl⟩
    exact ⟨by simpa [Complex.add_re] using congrArg (fun u => s+u) hr,
      by simpa [Complex.add_im] using hi⟩
  · rintro ⟨hr,hi⟩
    refine ⟨z-(s:ℂ),⟨?_,?_⟩,by ring⟩
    · rw [Complex.sub_re,Complex.ofReal_re]
      linarith
    · simpa [Complex.sub_im] using hi

/-- Dido's sharp circular-cap bound for a vertical chord of half-length c
and any normalized exterior arc bound p∈(4,2π]. -/
theorem dido_vertical_cap {A : Set ℂ} (hA : IsCompact A) (hcv : Convex ℝ A)
    {d c p : ℝ} (hc : 0<c) (hp : p ∈ Ioc 4 (2*Real.pi))
    (hside : A ⊆ {z : ℂ | d ≤ z.re})
    (h0 : (⟨d,-c⟩ : ℂ) ∈ A) (h1 : (⟨d,c⟩ : ℂ) ∈ A)
    (hℓ : Measure.hausdorffMeasure 1 (frontier A \ verticalChordOpen d c) ≤ ENNReal.ofReal (c/2*p)) :
    (volume A).toReal ≤ c^2/2*lensAreaEnvelope p := by
  let b := lensAngleOfPerimeter p
  have hb : b ∈ Icc 0 (Real.pi/2) := (perimeterToLensAngleHomeo (clippedLensPerimeter p)).2
  have hpE : extendedLensPerimeter b = p :=
    extendedLensPerimeter_lensAngleOfPerimeter ⟨hp.1.le,hp.2⟩
  have hb0 : 0<b := by
    refine lt_of_le_of_ne hb.1 ?_
    intro E
    rw [← E,extendedLensPerimeter_zero] at hpE
    exact hp.1.ne hpE
  have hs : 0<Real.sin b := Real.sin_pos_of_pos_of_lt_pi hb0
    (hb.2.trans_lt (by linarith [Real.pi_pos]))
  let R := c / Real.sin b
  have hR : 0<R := div_pos hc hs
  have cE : R * Real.sin b = c := div_mul_cancel₀ c hs.ne'
  let s := R*Real.cos b-d
  let e : ℂ ≃ₜ ℂ := Homeomorph.addLeft (s:ℂ)
  let A' := e '' A
  have hA' : IsCompact A' := hA.image e.continuous
  have hsv : Convex ℝ A' := hcv.translate (s:ℂ)
  have hside' : A' ⊆ {z : ℂ | R*Real.cos b ≤ z.re} := by
    rintro _ ⟨z,hz,rfl⟩
    change R*Real.cos b ≤ ((s:ℂ)+z).re
    rw [Complex.add_re,Complex.ofReal_re]
    dsimp [s]
    linarith only [show d ≤ z.re from hside hz]
  have he0 : e ⟨d,-c⟩ = (⟨R*Real.cos b,-c⟩ : ℂ) := by
    change (s:ℂ) + (⟨d,-c⟩ : ℂ) = _
    apply Complex.ext
    · rw [Complex.add_re,Complex.ofReal_re]
      change s+d = R*Real.cos b
      dsimp [s]
      ring
    · simp [Complex.add_im]
  have he1 : e ⟨d,c⟩ = (⟨R*Real.cos b,c⟩ : ℂ) := by
    change (s:ℂ) + (⟨d,c⟩ : ℂ) = _
    apply Complex.ext
    · rw [Complex.add_re,Complex.ofReal_re]
      change s+d = R*Real.cos b
      dsimp [s]
      ring
    · simp [Complex.add_im]
  have h0' : (⟨R*Real.cos b,-(R*Real.sin b)⟩ : ℂ) ∈ A' := by
    rw [cE,← he0]; exact mem_image_of_mem e h0
  have h1' : (⟨R*Real.cos b,R*Real.sin b⟩ : ℂ) ∈ A' := by
    rw [cE,← he1]; exact mem_image_of_mem e h1
  have hseam : e '' verticalChordOpen d c = verticalChordOpen (R*Real.cos b) (R*Real.sin b) := by
    rw [cE]
    change (fun z : ℂ => (s:ℂ)+z) '' verticalChordOpen d c = _
    rw [verticalChord_translate,show s+d=R*Real.cos b by simp [s]]
  have hi : Isometry e := by
    apply Isometry.of_dist_eq
    intro x y
    change dist ((s:ℂ)+x) ((s:ℂ)+y) = dist x y
    simp
  have hLen : Measure.hausdorffMeasure 1
      (frontier A' \ verticalChordOpen (R*Real.cos b) (R*Real.sin b)) =
      Measure.hausdorffMeasure 1 (frontier A \ verticalChordOpen d c) := by
    rw [← hseam,← show e '' frontier A = frontier A' from e.image_frontier A,
      ← Set.image_sdiff e.injective,hi.hausdorffMeasure_image (Or.inr e.surjective)]
  have hm : MeasurePreserving e (volume : Measure ℂ) volume :=
    measurePreserving_add_left volume (s:ℂ)
  have hvol : volume A' = volume A := by
    rw [← hm.measure_preimage hA'.measurableSet.nullMeasurableSet]
    change volume (e ⁻¹' (e '' A)) = _
    rw [Set.preimage_image_eq _ e.injective]
  have hpF : 4*b/Real.sin b = p := by
    rwa [extendedLensPerimeter_eq_of_interior hb0 (hb.2.trans_lt (by linarith [Real.pi_pos]))] at hpE
  have hℓE : c/2*p = 2*R*b := by
    rw [← hpF]; dsimp [R]
    field_simp [hs.ne']
    <;> ring
  have G := circular_model_dido_convex hA' hsv hR ⟨hb0,hb.2⟩ hside' h0' h1'
    (by rw [hLen,← hℓE]; exact hℓ)
  have H : lensAreaEnvelope p = 2*(b-Real.sin b*Real.cos b)/(Real.sin b)^2 :=
    extendedLensArea_eq b hb0 hs.ne'
  rw [hvol] at G
  rw [H]
  calc _ ≤ R^2*(b-Real.sin b*Real.cos b) := G
       _ = _ := by dsimp [R]; field_simp [hs.ne'] <;> ring

theorem dido_vertical_cap_closed {A : Set ℂ} (hA : IsCompact A) (hcv : Convex ℝ A)
    {d c p : ℝ} (hc : 0<c) (hp : p ∈ Icc 4 (2*Real.pi))
    (hside : A ⊆ {z : ℂ | d ≤ z.re})
    (h0 : (⟨d,-c⟩ : ℂ) ∈ A) (h1 : (⟨d,c⟩ : ℂ) ∈ A)
    (hℓ : Measure.hausdorffMeasure 1 (frontier A \ verticalChordOpen d c) ≤ ENNReal.ofReal (c/2*p)) :
    (volume A).toReal ≤ c^2/2*lensAreaEnvelope p := by
  rcases hp.1.eq_or_lt with e|h
  · subst p
    have hπ : (4:ℝ)<2*Real.pi := by linarith [Real.pi_gt_three]
    have Hc : Continuous (fun p => c^2/2*lensAreaEnvelope p) := lensAreaEnvelope_continuous.const_mul _
    have HT : Filter.Tendsto (fun p => c^2/2*lensAreaEnvelope p) (𝓝[>] (4:ℝ))
        (𝓝 (c^2/2*lensAreaEnvelope 4)) := Hc.continuousAt.continuousWithinAt
    apply ge_of_tendsto HT
    filter_upwards [self_mem_nhdsWithin (s := Ioi (4:ℝ)),
      mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hπ)] with q hq hq'
    exact dido_vertical_cap hA hcv hc ⟨hq,hq'.le⟩ hside h0 h1
      (hℓ.trans (ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left hq.le (by positivity))))
  · exact dido_vertical_cap hA hcv hc ⟨h,hp.2⟩ hside h0 h1 hℓ


end
end Lemniscate22
#print axioms Lemniscate22.dido_vertical_cap
#print axioms Lemniscate22.dido_vertical_cap_closed
