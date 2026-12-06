import CircumdiskHelly
import Mathlib.Analysis.Normed.Affine.AddTorsorBases
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped RealInnerProductSpace BigOperators ENNReal
noncomputable section

/-- A point in a disk cannot lie outward of both sides incident to a
vertex on the circle. In barycentric coordinates, if all but one
coefficient are nonpositive, it must be that vertex. -/
theorem eq_contact_vertex_of_nonpos_other_coords {ι : Type*} [Fintype ι]
    (b : AffineBasis ι ℝ ℂ) (hv : ∀ i, ‖b i‖=1)
    {z : ℂ} (hz : ‖z‖≤1) (k : ι) (hw : ∀ i, i≠k → b.coord i z ≤ 0) :
    z=b k := by
  classical
  let w (i : ι) := b.coord i z
  let f (i : ι) := -(w i) * (1-⟪b k,b i⟫)
  have hsum : ∑ i,w i=1 := b.sum_coord_apply_eq_one z
  have he : ∑ i,w i • b i = z := b.linear_combination_coord_eq_self z
  have hfz : f k = 0 := by
    change -w k * (1 - ⟪b k,b k⟫) = 0
    rw [real_inner_self_eq_norm_sq,hv]
    ring
  have hp (i : ι) (hi : i≠k) : 0 < 1-⟪b k,b i⟫ := by
    have hn : ‖b k-b i‖ ≠ 0 := norm_ne_zero_iff.mpr (sub_ne_zero.mpr
      (fun he => hi ((b.ind.injective he).symm)))
    have H := norm_sub_sq_real (b k) (b i)
    rw [hv k,hv i] at H
    have H₀ : 0 < ‖b k-b i‖^2 := sq_pos_of_pos (lt_of_le_of_ne (norm_nonneg _) (Ne.symm hn))
    linarith only [H,H₀]
  have hf (i : ι) : 0 ≤ f i := by
    by_cases hi : i=k
    · rw [hi,hfz]
    · exact mul_nonneg (neg_nonneg.mpr (hw i hi)) (hp i hi).le
  have He : ∑ i,w i*⟪b k,b i⟫ = ⟪b k,z⟫ := by
    rw [← he,inner_sum]
    exact Finset.sum_congr rfl (fun i _ => (real_inner_smul_right _ _ _).symm)
  have Hs : ∑ i,f i ≤ 0 := by
    have H := real_inner_le_norm (b k) z
    rw [hv k,one_mul] at H
    have J : ∑ i, f i = ⟪b k,z⟫-1 := by
      simp_rw [f,show ∀ i, -(w i) * (1-⟪b k,b i⟫) = w i*⟪b k,b i⟫ - w i by
        intro i; ring]
      rw [Finset.sum_sub_distrib,He,hsum]
    rw [J]
    exact sub_nonpos.mpr (H.trans hz)
  have Hw (i : ι) (hi : i≠k) : w i=0 := by
    have F := (Finset.single_le_sum (fun j _ => hf j) (Finset.mem_univ i)).trans Hs
    have G : 0= f i := le_antisymm (hf i) F
    rcases mul_eq_zero.mp G.symm with h|h
    · exact neg_eq_zero.mp h
    · exact False.elim ((hp i hi).ne' h)
  have Hk : w k=1 := by
    have Z := Finset.sum_eq_single k (s := Finset.univ) (f := w)
      (fun i _ hi => Hw i hi) (by simp)
    linarith
  calc
    z = ∑ i, w i • b i := he.symm
    _ = w k • b k := Finset.sum_eq_single k (fun i _ hi => by rw [Hw i hi,zero_smul]) (by simp)
    _ = _ := by rw [Hk,one_smul]

def contactTriangleCap (K : Set ℂ) (b : AffineBasis (Fin 3) ℝ ℂ) (i : Fin 3) : Set ℂ :=
  K ∩ {z : ℂ | b.coord i z ≤ 0}

def contactTriangleArc (K : Set ℂ) (b : AffineBasis (Fin 3) ℝ ℂ) (i : Fin 3) : Set ℂ :=
  frontier K ∩ {z : ℂ | b.coord i z ≤ 0}

theorem contactTriangle_two_caps_meet_at_vertex
    (b : AffineBasis (Fin 3) ℝ ℂ) (hv : ∀ i, ‖b i‖=1)
    {z : ℂ} (hz : ‖z‖≤1) {i j : Fin 3} (hij : i≠j)
    (hi : b.coord i z≤0) (hj : b.coord j z≤0) :
    z ∈ range b := by
  have hne : i.val ≠ j.val := fun h => hij (Fin.ext h)
  let k : Fin 3 := ⟨3-i.val-j.val,by omega⟩
  have H (l : Fin 3) (hl : l≠k) : b.coord l z ≤ 0 := by
    have Hne : l.val ≠ k.val := fun h => hl (Fin.ext h)
    have H' : l.val = i.val ∨ l.val = j.val := by dsimp [k] at Hne; omega
    rcases H' with H'|H'
    · simpa only [Fin.ext H'] using hi
    · simpa only [Fin.ext H'] using hj
  exact ⟨k,(eq_contact_vertex_of_nonpos_other_coords b hv hz k H).symm⟩

theorem contactTriangle_caps_union (K : Set ℂ) (b : AffineBasis (Fin 3) ℝ ℂ)
    (hv : range b ⊆ K) (hcv : Convex ℝ K) :
    convexHull ℝ (range b) ∪ ⋃ i, contactTriangleCap K b i = K := by
  have hc : convexHull ℝ (range b) ⊆ K := convexHull_min hv hcv
  ext z
  constructor
  · rintro (h|h)
    · exact hc h
    · obtain ⟨i,hi⟩ := mem_iUnion.mp h
      exact hi.1
  · intro h
    by_cases h' : ∀ i, 0≤b.coord i z
    · exact Or.inl ((b.convexHull_eq_nonneg_coord).symm ▸ h')
    · push_neg at h'
      obtain ⟨i,hi⟩ := h'
      exact Or.inr (mem_iUnion.mpr ⟨i,⟨h,hi.le⟩⟩)

theorem contactTriangleArc_overlap_subset (K : Set ℂ) (b : AffineBasis (Fin 3) ℝ ℂ)
    (hK : IsClosed K) (hKb : K ⊆ closedBall 0 1) (hv : ∀ i, ‖b i‖=1)
    {i j : Fin 3} (hij : i≠j) :
    contactTriangleArc K b i ∩ contactTriangleArc K b j ⊆ range b := by
  rintro z ⟨hi,hj⟩
  exact contactTriangle_two_caps_meet_at_vertex b hv
    (mem_closedBall_zero_iff.mp (hKb (hK.frontier_subset hi.1))) hij hi.2 hj.2

end
end Lemniscate22
#print axioms Lemniscate22.eq_contact_vertex_of_nonpos_other_coords
#print axioms Lemniscate22.contactTriangle_caps_union
#print axioms Lemniscate22.contactTriangleArc_overlap_subset
