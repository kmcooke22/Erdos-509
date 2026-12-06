import ContactTriangleArea
import ContactTriangleCut
import FavardSectorComposition

namespace Lemniscate22
open Set Complex MeasureTheory Metric EuclideanGeometry
open scoped ENNReal BigOperators EuclideanGeometry
noncomputable section

private theorem centered_triangle_area_rotated (e : ℂ ≃ₗᵢ[ℝ] ℂ)
    {q r : ℂ} {d c : ℝ} (hd : 0≤d) (hc : 0≤c)
    (hq : e q = (⟨d,-c⟩:ℂ)) (hr : e r = (⟨d,c⟩:ℂ)) :
    (volume (convexHull ℝ ({0,q,r}:Set ℂ))).toReal = d*c := by
  let S : Set ℂ := convexHull ℝ {0,q,r}
  have hS : IsCompact S := (((finite_singleton r).insert q).insert 0).isCompact_convexHull ℝ
  have he : e '' S = convexHull ℝ ({0,(⟨d,-c⟩:ℂ),⟨d,c⟩}:Set ℂ) := by
    change e.toLinearEquiv.toLinearMap '' convexHull ℝ ({0,q,r}:Set ℂ) = _
    rw [LinearMap.image_convexHull]
    change convexHull ℝ (e '' ({0,q,r}:Set ℂ)) = _
    congr 1
    ext z
    constructor
    · rintro ⟨x,hx,rfl⟩
      rcases (show x=0 ∨ x=q ∨ x=r by simpa using hx) with rfl|rfl|rfl <;> simp [hq,hr]
    · intro hz
      rcases (show z=0 ∨ z=e q ∨ z=e r by simpa [hq,hr] using hz) with rfl|rfl|rfl
      · exact ⟨0,by simp,by simp⟩
      · exact ⟨q,by simp,rfl⟩
      · exact ⟨r,by simp,rfl⟩
  have hvol : volume (e '' S) = volume S := by
    rw [← e.measurePreserving.measure_preimage (hS.image e.continuous).measurableSet.nullMeasurableSet,
      preimage_image_eq _ e.injective]
  change (volume S).toReal=_
  rw [← hvol,he,complex_triangle_area]
  simp only [sub_zero,complexDet]
  change |d*c-d*(-c)|/2=d*c
  rw [abs_of_nonneg (by nlinarith [mul_nonneg hd hc])]
  ring

private theorem triangle_fan_area_angle (b : AffineBasis (Fin 3) ℝ ℂ)
    (hv : ∀ i, ‖b i‖=1) (h0 : (0:ℂ) ∈ convexHull ℝ (range b))
    {i j k : Fin 3} (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    let a := ∠ (b j) (b i) (b k)
    (volume (convexHull ℝ ({0,b j,b k} : Set ℂ))).toReal = Real.sin a * Real.cos a := by
  dsimp only
  obtain ⟨e,d,c,hd,hc,hdc,hi,Hord⟩ := triangle_chord_rotation b hv h0 hij hik hjk
  rcases Hord with ⟨Hj,Hk⟩|⟨Hj,Hk⟩
  · obtain ⟨_,ha,hb⟩ := normalized_chord_angle b hv hij hik hjk e hd hc hdc hi Hj Hk
    rw [ha,hb,centered_triangle_area_rotated e hd hc.le Hj Hk,mul_comm]
  · obtain ⟨_,ha,hb⟩ := normalized_chord_angle b hv hik hij hjk.symm e hd hc hdc hi Hk Hj
    rw [EuclideanGeometry.angle_comm (b j) (b i) (b k),ha,hb,
      show ({0,b j,b k}:Set ℂ)={0,b k,b j} by ext; simp [or_comm,or_left_comm],
      centered_triangle_area_rotated e hd hc.le Hk Hj,mul_comm]

/-- Sharp Favard bound for an actual compact convex body with a specified
three-contact certificate, at an interior normalized perimeter budget. -/
theorem favard_of_contact_triangle (K : Set ℂ) (b : AffineBasis (Fin 3) ℝ ℂ)
    (hK : IsCompact K) (hcK : Convex ℝ K) (hKb : K ⊆ closedBall 0 1)
    (hv : ∀ i, ‖b i‖=1) (hsub : range b ⊆ K)
    (h0 : (0:ℂ) ∈ convexHull ℝ (range b))
    (hfin : Measure.hausdorffMeasure 1 (frontier K) ≠ ⊤)
    {q : ℝ} (hq : q ∈ Ioo 4 (2*Real.pi))
    (hLen : (Measure.hausdorffMeasure 1 (frontier K)).toReal ≤ q) :
    (volume K).toReal ≤ lensAreaEnvelope q := by
  classical
  let j (i : Fin 3) := i+1
  let k (i : Fin 3) := i+2
  have hij (i : Fin 3) : i≠j i := by fin_cases i <;> decide
  have hik (i : Fin 3) : i≠k i := by fin_cases i <;> decide
  have hjk (i : Fin 3) : j i≠k i := by fin_cases i <;> decide
  let a (i : Fin 3) := ∠ (b (j i)) (b i) (b (k i))
  have angleSum : ∑ i,a i = Real.pi := by
    have H := EuclideanGeometry.angle_add_angle_add_angle_eq_pi (b 2)
      (b.ind.injective.ne (by decide : (1:Fin 3) ≠ 0))
    rw [Fin.sum_univ_three]
    change ∠ (b 1) (b 0) (b 2) + ∠ (b 2) (b 1) (b 0) + ∠ (b 0) (b 2) (b 1) = _
    rw [EuclideanGeometry.angle_comm (b 1) (b 0) (b 2),
      EuclideanGeometry.angle_comm (b 2) (b 1) (b 0),
      EuclideanGeometry.angle_comm (b 0) (b 2) (b 1)]
    linarith only [H]
  have HCut (i : Fin 3) := contactTriangle_one_cut_bound K b hK hcK hKb hv hsub h0 hfin
    (hij i) (hik i) (hjk i)
  choose p hp hℓ hcap using fun i => (HCut i).2
  let A (i : Fin 3) := Real.sin (a i)*Real.cos (a i) + (volume (contactTriangleCap K b i)).toReal
  have hT : (volume (convexHull ℝ (range b))).toReal = ∑ i, Real.sin (a i)*Real.cos (a i) := by
    rw [contactTriangle_center_fan_area b h0,Fin.sum_univ_three]
    have H (i : Fin 3) := triangle_fan_area_angle b hv h0 (hij i) (hik i) (hjk i)
    exact congrArg₂ (·+·) (congrArg₂ (·+·) (H 0) (H 1)) (H 2)
  have Afinite (i : Fin 3) : volume (contactTriangleCap K b i) ≠ ⊤ :=
    ne_top_of_le_ne_top hK.measure_lt_top.ne (measure_mono inter_subset_left)
  have Tfinite : volume (convexHull ℝ (range b)) ≠ ⊤ :=
    ne_top_of_le_ne_top hK.measure_lt_top.ne (measure_mono (convexHull_min hsub hcK))
  have EArea : (volume K).toReal = ∑ i,A i := by
    rw [contactTriangleCaps_volume_sum K b hK hcK hKb hv hsub,
      ENNReal.toReal_add Tfinite (ENNReal.sum_ne_top.mpr (fun i _ => Afinite i)),
      ENNReal.toReal_sum (fun i _ => Afinite i),hT,← Finset.sum_add_distrib]
  have HLen : ∑ i, Real.sin (a i)/2*p i ≤ q := by
    refine (Finset.sum_le_sum (fun i _ => hℓ i)).trans ?_
    have HL := contactTriangleArcs_length_sum K b hK hcK hKb hv hsub
    have F (i : Fin 3) : Measure.hausdorffMeasure 1 (contactTriangleArc K b i) ≠ ⊤ :=
      ne_top_of_le_ne_top hfin (measure_mono inter_subset_left)
    rw [← ENNReal.toReal_sum (fun i _ => F i), ← HL]
    exact hLen
  rw [EArea]
  exact favard_from_normalized_sector_decomposition Finset.univ a p A hq
    (fun i _ => (HCut i).1) (fun i _ => hp i) angleSum HLen (fun i _ =>
      add_le_add_right (hcap i) _)

end
end Lemniscate22
#print axioms Lemniscate22.favard_of_contact_triangle
