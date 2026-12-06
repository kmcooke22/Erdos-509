import ContactTrianglePartition

namespace Lemniscate22
open Set Complex MeasureTheory Function Metric
open scoped ENNReal

private theorem contact_coord_zero_null (b : AffineBasis (Fin 3) ℝ ℂ) (i : Fin 3) :
    volume {z : ℂ | b.coord i z = 0} = 0 := by
  let S := (affineSpan ℝ ({0} : Set ℝ)).comap (b.coord i)
  have E : (S : Set ℂ) = {z : ℂ | b.coord i z = 0} := by
    simp only [S,AffineSubspace.coe_comap,AffineSubspace.coe_affineSpan_singleton]
    rfl
  have H : S ≠ ⊤ := by
    intro h
    have Q : b i ∈ (S : Set ℂ) := by rw [h]; trivial
    rw [E] at Q
    have L : b.coord i (b i) = 0 := Q
    rw [b.coord_apply_eq] at L
    norm_num at L
  rw [← E]
  exact Measure.addHaar_affineSubspace volume S H

theorem contactTriangleCaps_pairwise_aeDisjoint (K : Set ℂ) (b : AffineBasis (Fin 3) ℝ ℂ)
    (hKb : K ⊆ closedBall 0 1) (hv : ∀ i, ‖b i‖=1) :
    Pairwise (AEDisjoint (volume : Measure ℂ) on contactTriangleCap K b) := by
  intro i j hij
  apply measure_mono_null (t := range b) _ ((finite_range b).measure_zero volume)
  rintro z ⟨hi,hj⟩
  exact contactTriangle_two_caps_meet_at_vertex b hv (mem_closedBall_zero_iff.mp (hKb hi.1))
    hij hi.2 hj.2

theorem contactTriangleCaps_volume_sum (K : Set ℂ) (b : AffineBasis (Fin 3) ℝ ℂ)
    (hK : IsCompact K) (hcK : Convex ℝ K) (hKb : K ⊆ closedBall 0 1)
    (hv : ∀ i, ‖b i‖=1) (hsub : range b ⊆ K) :
    volume K = volume (convexHull ℝ (range b)) + ∑ i, volume (contactTriangleCap K b i) := by
  have hM (i : Fin 3) : MeasurableSet (contactTriangleCap K b i) :=
    (hK.isClosed.inter (isClosed_le (continuous_barycentric_coord b i) continuous_const)).measurableSet
  have H₁ : volume (⋃ i, contactTriangleCap K b i) = ∑ i, volume (contactTriangleCap K b i) := by
    rw [measure_iUnion₀ (contactTriangleCaps_pairwise_aeDisjoint K b hKb hv)
      (fun i => (hM i).nullMeasurableSet),tsum_fintype]
  have H₀ : AEDisjoint (volume : Measure ℂ) (convexHull ℝ (range b))
      (⋃ i, contactTriangleCap K b i) := by
    rw [AEDisjoint,inter_iUnion,measure_iUnion_null_iff]
    intro i
    apply measure_mono_null (t := {z | b.coord i z = 0}) _ (contact_coord_zero_null b i)
    rintro z ⟨hz,hzi⟩
    rw [b.convexHull_eq_nonneg_coord] at hz
    exact le_antisymm hzi.2 (hz i)
  calc
    volume K = volume (convexHull ℝ (range b) ∪ ⋃ i, contactTriangleCap K b i) :=
      congrArg volume (contactTriangle_caps_union K b hsub hcK).symm
    _ = _ := by rw [
      measure_union₀ (MeasurableSet.iUnion hM).nullMeasurableSet H₀,H₁]

theorem contactTriangleArcs_union (K : Set ℂ) (b : AffineBasis (Fin 3) ℝ ℂ)
    (hcK : Convex ℝ K) (hsub : range b ⊆ K) :
    (⋃ i, contactTriangleArc K b i) = frontier K := by
  apply le_antisymm
  · rw [iUnion_subset_iff]
    exact fun _ => inter_subset_left
  · intro z hz
    by_contra! hn
    have Hw (i : Fin 3) : 0 < b.coord i z :=
      lt_of_not_ge fun h => hn (mem_iUnion.mpr ⟨i,⟨hz,h⟩⟩)
    have Hc : z ∈ interior (convexHull ℝ (range b)) := by
      rw [b.interior_convexHull]
      exact Hw
    exact hz.2 (interior_mono (convexHull_min hsub hcK) Hc)

theorem contactTriangleArcs_length_sum (K : Set ℂ) (b : AffineBasis (Fin 3) ℝ ℂ)
    (hK : IsCompact K) (hcK : Convex ℝ K) (hKb : K ⊆ closedBall 0 1)
    (hv : ∀ i, ‖b i‖=1) (hsub : range b ⊆ K) :
    Measure.hausdorffMeasure 1 (frontier K) =
      ∑ i, Measure.hausdorffMeasure 1 (contactTriangleArc K b i) := by
  let μ := (Measure.hausdorffMeasure 1 : Measure ℂ)
  haveI : NullSingletonClass μ := Measure.nullSingletonClass_hausdorff ℂ (by norm_num : (0 : ℝ)<1)
  have H : Pairwise (AEDisjoint μ on contactTriangleArc K b) := by
    intro i j hij
    exact measure_mono_null (contactTriangleArc_overlap_subset K b hK.isClosed hKb hv hij)
      ((finite_range b).measure_zero μ)
  rw [← contactTriangleArcs_union K b hcK hsub,measure_iUnion₀ H (fun i =>
    (isClosed_frontier.inter (isClosed_le (continuous_barycentric_coord b i) continuous_const)).measurableSet.nullMeasurableSet),
    tsum_fintype]

end Lemniscate22
#print axioms Lemniscate22.contactTriangleCaps_volume_sum
#print axioms Lemniscate22.contactTriangleArcs_length_sum
