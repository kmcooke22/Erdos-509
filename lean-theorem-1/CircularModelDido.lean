import CircularModelComplement
import CircularModelCapArea

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped ENNReal
noncomputable section

theorem verticalLine_volume_zero (d : ℝ) : volume {z : ℂ | z.re = d} = 0 := by
  have H : {z : ℂ | z.re = d} =
      Complex.measurableEquivRealProd ⁻¹' ({d} ×ˢ (univ : Set ℝ)) := by
    ext z; simp
  rw [H,Complex.volume_preserving_equiv_real_prod.measure_preimage
    ((measurableSet_singleton d).prod MeasurableSet.univ).nullMeasurableSet]
  change Measure.prod (volume : Measure ℝ) volume ({d} ×ˢ (univ : Set ℝ)) = 0
  simp [Measure.prod_prod]

theorem leftDiskCap_area_complement {R d : ℝ} (hR : 0 ≤ R) :
    (volume (rightDiskCap R d)).toReal + (volume (leftDiskCap R d)).toReal =
      Real.pi*R^2 := by
  let A := rightDiskCap R d
  let B := leftDiskCap R d
  have hn : volume (A ∩ B) = 0 :=
    measure_mono_null (fun z hz => le_antisymm hz.2.2 hz.1.2) (verticalLine_volume_zero d)
  have hU : A ∪ B = closedBall 0 R := by
    ext z
    constructor
    · rintro (hz|hz)
      · exact hz.1
      · exact hz.1
    · intro hz
      rcases le_total d z.re with hh|hh
      · exact Or.inl ⟨hz,hh⟩
      · exact Or.inr ⟨hz,hh⟩
  have hv : volume (A ∪ B) = volume A + volume B := by
    have H := measure_union_add_inter A (show MeasurableSet B from (isCompact_leftDiskCap R d).measurableSet)
      (μ := (volume : Measure ℂ))
    rwa [hn,add_zero] at H
  change (volume A).toReal + (volume B).toReal = _
  rw [← ENNReal.toReal_add (isCompact_rightDiskCap R d).measure_lt_top.ne
    (isCompact_leftDiskCap R d).measure_lt_top.ne, ← hv,hU]
  let e := Complex.orthonormalBasisOneI.repr
  have hpre : e ⁻¹' closedBall 0 R = closedBall 0 R := by
    ext z; simp [mem_closedBall_zero_iff,e.norm_map]
  rw [← hpre,Complex.orthonormalBasisOneI.measurePreserving_repr.measure_preimage
    isClosed_closedBall.measurableSet.nullMeasurableSet,EuclideanSpace.volume_closedBall_fin_two]
  simp [ENNReal.toReal_ofReal (by positivity : 0 ≤ Real.pi*R^2),mul_comm,mul_assoc,hR,Real.pi_pos.le]

/-- Exact Dido estimate for a cap matched to a circular model. The seam
interiority follows from the opposite convex-cap chord construction. -/
theorem circular_model_dido {A : Set ℂ} (hA : IsCompact A) {R b : ℝ} (hR : 0<R)
    (hb : b ∈ Ioc 0 (Real.pi/2)) (hside : A ⊆ {z : ℂ | R*Real.cos b ≤ z.re})
    (hseam : verticalChordOpen (R*Real.cos b) (R*Real.sin b) ⊆
      interior (A ∪ leftDiskCap R (R*Real.cos b)))
    (hℓ : Measure.hausdorffMeasure 1
      (frontier A \ verticalChordOpen (R*Real.cos b) (R*Real.sin b)) ≤ ENNReal.ofReal (2*R*b)) :
    (volume A).toReal ≤ R^2*(b-Real.sin b*Real.cos b) := by
  let B := leftDiskCap R (R*Real.cos b)
  have hB : IsCompact B := isCompact_leftDiskCap _ _
  have hover : volume (A ∩ B) = 0 :=
    measure_mono_null (fun z hz => le_antisymm hz.2.2 (hside hz.1)) (verticalLine_volume_zero _)
  have Hp := (glued_frontier_length_le hseam).trans (add_le_add hℓ
    (leftDiskCap_outer_length_le hR hb))
  have hsum : ENNReal.ofReal (2*R*b) + ENNReal.ofReal (2*R*(Real.pi-b)) =
      ENNReal.ofReal (2*Real.pi*R) := by
    rw [← ENNReal.ofReal_add (mul_nonneg (by positivity : 0 ≤ 2*R) hb.1.le) (mul_nonneg (by positivity)
      (by linarith [hb.2,Real.pi_pos]))]
    congr 1
    ring
  rw [hsum] at Hp
  have Hd := dido_cap_replacement hA hB hover hR.le Hp
    (leftDiskCap_area_complement (d := R*Real.cos b) hR.le)
  rwa [rightDiskCap_area hR ⟨hb.1.le,hb.2⟩] at Hd

end
end Lemniscate22
#print axioms Lemniscate22.circular_model_dido
