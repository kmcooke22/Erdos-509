import ContactTriangleAngles

namespace Lemniscate22
open Set Complex MeasureTheory Metric EuclideanGeometry
open scoped ENNReal BigOperators EuclideanGeometry
noncomputable section

private theorem fin3_eq_one_of_three {i j k : Fin 3} (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (l : Fin 3) : l=i ∨ l=j ∨ l=k := by
  have hij' : i.val≠j.val := fun e => hij (Fin.ext e)
  have hik' : i.val≠k.val := fun e => hik (Fin.ext e)
  have hjk' : j.val≠k.val := fun e => hjk (Fin.ext e)
  by_contra! h
  have a : l.val≠i.val := fun e => h.1 (Fin.ext e)
  have b : l.val≠j.val := fun e => h.2.1 (Fin.ext e)
  have c : l.val≠k.val := fun e => h.2.2 (Fin.ext e)
  omega

private theorem triangle_coord_to_chord (b : AffineBasis (Fin 3) ℝ ℂ)
    {i j k : Fin 3} (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (e : ℂ ≃ₗᵢ[ℝ] ℂ) {d : ℝ} (hi : (e (b i)).re<d)
    (hj : (e (b j)).re=d) (hk : (e (b k)).re=d) (z : ℂ) :
    (b.coord i z ≤ 0) ↔ d ≤ (e z).re := by
  classical
  let W (l : Fin 3) := b.coord l z
  let f : ℂ →ₗ[ℝ] ℝ := reCLM.toLinearMap ∘ₗ e.toLinearEquiv.toLinearMap
  have E : ∑ l, W l * (e (b l)).re = (e z).re := by
    have H := congrArg f (b.linear_combination_coord_eq_self z)
    rw [map_sum] at H
    simp_rw [LinearMap.map_smul,smul_eq_mul] at H
    exact H
  have Hsum := b.sum_coord_apply_eq_one z
  change ∑ l,W l=1 at Hsum
  have F : ∑ l,W l*((e (b l)).re-d) = W i*((e (b i)).re-d) := by
    apply Finset.sum_eq_single i
    · intro l _ hl
      rcases fin3_eq_one_of_three hij hik hjk l with rfl|rfl|rfl
      · exact (hl rfl).elim
      · rw [hj,sub_self,mul_zero]
      · rw [hk,sub_self,mul_zero]
    · simp
  simp_rw [mul_sub] at F
  rw [Finset.sum_sub_distrib,E,← Finset.sum_mul,Hsum,one_mul,← mul_sub] at F
  change W i ≤ 0 ↔ _
  constructor
  · intro H
    have HF := mul_nonneg_of_nonpos_of_nonpos H (sub_nonpos.mpr hi.le)
    rwa [← F,sub_nonneg] at HF
  · intro H
    by_contra! H'
    have HF := mul_neg_of_pos_of_neg H' (sub_neg.mpr hi)
    rw [← F,sub_neg] at HF
    exact HF.not_ge H

theorem contactTriangle_one_cut_bound (K : Set ℂ) (b : AffineBasis (Fin 3) ℝ ℂ)
    (hK : IsCompact K) (hcK : Convex ℝ K) (hKb : K ⊆ closedBall 0 1)
    (hv : ∀ i, ‖b i‖=1) (hsub : range b ⊆ K)
    (h0 : (0:ℂ) ∈ convexHull ℝ (range b))
    (hfin : Measure.hausdorffMeasure 1 (frontier K) ≠ ⊤)
    {i j k : Fin 3} (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    let a := ∠ (b j) (b i) (b k)
    a ∈ Ioc 0 (Real.pi/2) ∧ ∃ p ∈ Icc 4 (2*Real.pi),
      Real.sin a/2*p ≤ (Measure.hausdorffMeasure 1 (contactTriangleArc K b i)).toReal ∧
      (volume (contactTriangleCap K b i)).toReal ≤ (Real.sin a)^2/2*lensAreaEnvelope p := by
  obtain ⟨e,d,c,hd,hc,hdc,hi,Hord⟩ := triangle_chord_rotation b hv h0 hij hik hjk
  have Rj : (e (b j)).re=d := by rcases Hord with ⟨H,_⟩ | ⟨H,_⟩ <;> rw [H]
  have Rk : (e (b k)).re=d := by rcases Hord with ⟨_,H⟩ | ⟨_,H⟩ <;> rw [H]
  let a := ∠ (b j) (b i) (b k)
  have HA : a ∈ Ioc 0 (Real.pi/2) ∧ Real.sin a=c ∧ Real.cos a=d := by
    rcases Hord with ⟨Hj,Hk⟩|⟨Hj,Hk⟩
    · exact normalized_chord_angle b hv hij hik hjk e hd hc hdc hi Hj Hk
    · simpa only [a,EuclideanGeometry.angle_comm (b k) (b i) (b j)] using
        normalized_chord_angle b hv hik hij hjk.symm e hd hc hdc hi Hk Hj
  let V : Set ℂ := e '' K
  have hV : IsCompact V := hK.image e.continuous
  have hcV : Convex ℝ V := hcK.linear_image e.toLinearEquiv.toLinearMap
  have hVb : V ⊆ closedBall 0 1 := by
    rintro _ ⟨z,hz,rfl⟩
    exact mem_closedBall_zero_iff.mpr (by rw [e.norm_map]; exact mem_closedBall_zero_iff.mp (hKb hz))
  have h0' : (⟨d,-c⟩:ℂ) ∈ V := by
    rcases Hord with ⟨H,_⟩ | ⟨_,H⟩
    · exact ⟨b j,hsub (mem_range_self j),H⟩
    · exact ⟨b k,hsub (mem_range_self k),H⟩
  have h1' : (⟨d,c⟩:ℂ) ∈ V := by
    rcases Hord with ⟨_,H⟩ | ⟨H,_⟩
    · exact ⟨b k,hsub (mem_range_self k),H⟩
    · exact ⟨b j,hsub (mem_range_self j),H⟩
  have arcE : e '' contactTriangleArc K b i = rightBoundaryArc V d := by
    have E : e '' frontier K = frontier V := e.toHomeomorph.image_frontier K
    change e '' (frontier K ∩ {z | b.coord i z≤0}) = frontier V ∩ {z | d≤z.re}
    rw [Set.image_inter e.injective,E]
    congr 1
    ext w
    obtain ⟨z,rfl⟩ := e.surjective w
    rw [show (e z ∈ e '' {w : ℂ | b.coord i w≤0}) ↔ z ∈ {w : ℂ | b.coord i w≤0} from by
      simp [Set.mem_image,e.injective.eq_iff]]
    exact triangle_coord_to_chord b hij hik hjk e hi Rj Rk z
  have capE : e '' contactTriangleCap K b i = rightConvexCap V d := by
    change e '' (K ∩ {z | b.coord i z≤0}) = (e '' K) ∩ {z | d≤z.re}
    rw [Set.image_inter e.injective]
    congr 1
    ext w
    obtain ⟨z,rfl⟩ := e.surjective w
    rw [show (e z ∈ e '' {w : ℂ | b.coord i w≤0}) ↔ z ∈ {w : ℂ | b.coord i w≤0} from by
      simp [Set.mem_image,e.injective.eq_iff]]
    exact triangle_coord_to_chord b hij hik hjk e hi Rj Rk z
  have lenE : Measure.hausdorffMeasure 1 (rightBoundaryArc V d) =
      Measure.hausdorffMeasure 1 (contactTriangleArc K b i) := by
    rw [← arcE,e.isometry.hausdorffMeasure_image (Or.inr e.surjective)]
  have capm : MeasurableSet (contactTriangleCap K b i) :=
    (hK.isClosed.inter (isClosed_le (continuous_barycentric_coord b i) continuous_const)).measurableSet
  have hm : volume (rightConvexCap V d) = volume (contactTriangleCap K b i) := by
    have hcc : IsCompact (contactTriangleCap K b i) := hK.inter_right
      (isClosed_le (continuous_barycentric_coord b i) continuous_const)
    rw [← capE,← e.measurePreserving.measure_preimage
      (hcc.image e.continuous).measurableSet.nullMeasurableSet,Set.preimage_image_eq _ e.injective]
  obtain ⟨p,hp,L,A⟩ := favard_actual_vertical_cut hV hcV (by norm_num) hd hc hVb (by simpa using hdc)
    h0' h1' (by rw [lenE]; exact ne_top_of_le_ne_top hfin (measure_mono inter_subset_left))
  exact ⟨HA.1,p,hp,by rwa [HA.2.1,← lenE],by rwa [HA.2.1,← hm]⟩

end
end Lemniscate22
#print axioms Lemniscate22.contactTriangle_one_cut_bound
