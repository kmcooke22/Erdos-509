import ChordBoundaryGeometry
import DidoVerticalCap

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped ENNReal
noncomputable section

private theorem lensAreaEnvelope_top_cut : lensAreaEnvelope (2*Real.pi) = Real.pi := by
  have H : lensAngleOfPerimeter (2*Real.pi)=Real.pi/2 := by
    rw [← extendedLensPerimeter_top]
    exact lens_angle_of_actual_perimeter ⟨by positivity,le_rfl⟩
  unfold lensAreaEnvelope
  rw [H,extendedLensArea_eq _ (by positivity) (by simp)]
  simp [lensArea]
  <;> ring

/-- A body inside a disk cut at two sphere contacts has a Dido estimate
with a normalized length in [4,2π], costing no more than its genuine
exterior arc. Clipping very long arcs only uses the containing half disk. -/
theorem favard_actual_vertical_cut {K : Set ℂ} (hK : IsCompact K) (hcK : Convex ℝ K)
    {R d c : ℝ} (hR : 0<R) (hd : 0≤d) (hc : 0<c)
    (hKB : K ⊆ closedBall 0 R) (hE : d^2+c^2=R^2)
    (h0 : (⟨d,-c⟩ : ℂ) ∈ K) (h1 : (⟨d,c⟩ : ℂ) ∈ K)
    (hfin : Measure.hausdorffMeasure 1 (rightBoundaryArc K d) ≠ ⊤) :
    ∃ p ∈ Icc 4 (2*Real.pi),
      c/2*p ≤ (Measure.hausdorffMeasure 1 (rightBoundaryArc K d)).toReal ∧
      (volume (rightConvexCap K d)).toReal ≤ c^2/2*lensAreaEnvelope p := by
  let A := rightConvexCap K d
  let M := Measure.hausdorffMeasure 1 (rightBoundaryArc K d)
  let ℓ := M.toReal
  have hx := ENNReal.toReal_mono hfin (chord_length_le_rightBoundaryArc hK hcK hc h0 h1)
  have hmin : 2*c ≤ ℓ := by
    rw [ENNReal.toReal_ofReal (by positivity : 0 ≤ 2*c)] at hx
    exact hx
  have hcomp := rightConvexCap_compact hK d
  have hcv := rightConvexCap_convex hcK d
  have h0' : (⟨d,-c⟩ : ℂ) ∈ A := ⟨h0,by change d≤d; exact le_rfl⟩
  have h1' : (⟨d,c⟩ : ℂ) ∈ A := ⟨h1,by change d≤d; exact le_rfl⟩
  let q := 2*ℓ/c
  have hq : 4 ≤ q := (le_div_iff₀ hc).mpr (by linarith)
  have qE : c/2*q = ℓ := by dsimp [q]; field_simp [hc.ne']
  by_cases hq' : q ≤ 2*Real.pi
  · refine ⟨q,⟨hq,hq'⟩,qE.le,?_⟩
    apply dido_vertical_cap_closed hcomp hcv hc ⟨hq,hq'⟩ inter_subset_right h0' h1'
    rw [qE,ENNReal.ofReal_toReal hfin]
    exact measure_mono (cap_frontier_off_chord_subset_rightBoundaryArc hK hR hc hKB hE)
  · refine ⟨2*Real.pi,⟨by linarith [Real.pi_gt_three],le_rfl⟩,?_,?_⟩
    · change c/2*(2*Real.pi) ≤ ℓ
      rw [← qE]
      exact mul_le_mul_of_nonneg_left (le_of_not_ge hq') (by positivity)
    · let e : ℂ ≃ₜ ℂ := Homeomorph.addLeft (-(d:ℂ))
      have hsub : e '' A ⊆ rightDiskCap c 0 :=
        outward_cap_subset_centered_chord_disk hKB hR.le hd hc.le hE
      have hps : MeasurePreserving e (volume : Measure ℂ) volume :=
        measurePreserving_add_left volume (-(d:ℂ))
      have hvol : volume (e '' A) = volume A := by
        rw [← hps.measure_preimage (hcomp.image e.continuous).measurableSet.nullMeasurableSet,
          Set.preimage_image_eq _ e.injective]
      have HL := ENNReal.toReal_mono (isCompact_rightDiskCap c 0).measure_lt_top.ne
        (measure_mono (μ := (volume : Measure ℂ)) hsub)
      rw [hvol,show (0:ℝ)=c*Real.cos (Real.pi/2) by simp,
        rightDiskCap_area hc ⟨by positivity,le_rfl⟩] at HL
      rw [lensAreaEnvelope_top_cut]
      calc
        (volume A).toReal ≤ c^2 * (Real.pi/2) := by simpa using HL
        _ = c^2/2*Real.pi := by ring

end
end Lemniscate22
#print axioms Lemniscate22.favard_actual_vertical_cut
