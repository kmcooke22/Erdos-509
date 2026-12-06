import ClosedDiskFusion
import ConnectedSideFiniteCover

namespace Lemniscate22
open Set Metric
open scoped BigOperators Function

/-- A smallest-cardinality cover can be chosen pairwise disjoint:
if two of its disks meet, fuse them and remove one index. -/
theorem pairwise_disjoint_disk_cover {K : Set ℂ} {B : ℝ} (h : CoveredAtCost K B) :
    ∃ (n : ℕ) (c : Fin n → ℂ) (r : Fin n → ℝ),
      (∀ i, 0≤r i) ∧ (K ⊆ ⋃ i, closedBall (c i) (r i)) ∧
      (∑ i,r i)≤B ∧ Pairwise (Disjoint on (fun i => closedBall (c i) (r i))) := by
  classical
  have hExists : ∃ n : ℕ, FixedCoverAtCost K n B := by
    obtain ⟨n,c,r,hr,hcov,hs⟩ := h
    exact ⟨n,c,r,hr,hcov,hs⟩
  let n := Nat.find hExists
  obtain ⟨c,r,hr,hcov,hs⟩ := Nat.find_spec hExists
  refine ⟨n,c,r,hr,hcov,hs,?_⟩
  intro i j hij
  by_contra hD
  obtain ⟨z,hi,hj⟩ := not_disjoint_iff.mp hD
  have hdist : dist (c i) (c j) ≤ r i+r j := by
    refine (dist_triangle (c i) z (c j)).trans ?_
    rw [dist_comm (c i)]
    exact add_le_add (mem_closedBall.mp hi) (mem_closedBall.mp hj)
  obtain ⟨a,ha⟩ := closed_disk_fusion (hr i) (hr j) hdist
  let S := (Finset.univ : Finset (Fin n)).erase j
  let C (k : Fin n) := if k=i then a else c k
  let R (k : Fin n) := r k + if k=i then r j else 0
  have hiS : i∈S := Finset.mem_erase.mpr ⟨hij,Finset.mem_univ _⟩
  have Hcov : K⊆⋃ k : S, closedBall (C k) (R k) := by
    intro z hz
    obtain ⟨k,hk⟩ := mem_iUnion.mp (hcov hz)
    by_cases he : k=i
    · subst k
      exact mem_iUnion.mpr ⟨⟨i,hiS⟩,by simpa [C,R] using ha (Or.inl hk)⟩
    · by_cases hj' : k=j
      · subst k
        exact mem_iUnion.mpr ⟨⟨i,hiS⟩,by simpa [C,R] using ha (Or.inr hk)⟩
      · exact mem_iUnion.mpr ⟨⟨k,Finset.mem_erase.mpr ⟨hj',Finset.mem_univ _⟩⟩,
          by simpa [C,R,he] using hk⟩
  have hSum : ∑ k : S, R k ≤ B := by
    rw [Finset.sum_coe_sort]
    simp only [R,Finset.sum_add_distrib]
    have hI : (∑ k ∈ S, if k=i then r j else 0) = r j := by
      rw [Finset.sum_ite_eq' S i (fun _ => r j),if_pos hiS]
    rw [hI,Finset.sum_erase_add _ _ (Finset.mem_univ j)]
    exact hs
  have hR (k : S) : 0≤R k := by
    unfold R
    split_ifs
    · exact add_nonneg (hr k) (hr j)
    · exact add_nonneg (hr k) le_rfl
  have H := fixed_cover_of_fintype (fun k : S => C k) (fun k : S => R k) hR Hcov hSum
  have hjn : 0<n := Nat.zero_lt_of_lt j.isLt
  have hCard : Fintype.card S < n := by
    rw [Fintype.card_coe,Finset.card_erase_of_mem (Finset.mem_univ j),Finset.card_univ,Fintype.card_fin]
    omega
  exact (not_lt_of_ge (Nat.find_min' hExists H)) hCard

/-- A finite connected cover gives a fixed disk-count bound for any
near-minimal disk cover, without changing the total cost. -/
theorem fixed_cover_compress_connected {ι : Type*} [Fintype ι] (E : ι → Set ℂ)
    (hE : ∀ i, IsConnected (E i)) (hEc : ∀ i, IsClosed (E i)) {B : ℝ} (h : CoveredAtCost (⋃ i, E i) B) :
    FixedCoverAtCost (⋃ i, E i) (Fintype.card ι) B := by
  classical
  obtain ⟨n,c,r,hr,hcov,hs,hD⟩ := pairwise_disjoint_disk_cover h
  let D (j : Fin n) := closedBall (c j) (r j)
  have hChoose (i : ι) : ∃ j, E i ⊆ D j := by
    obtain ⟨x,hx⟩ := (hE i).nonempty
    have he : E i ⊆ ⋃ j, D j := (subset_iUnion E i).trans hcov
    obtain ⟨j,hj⟩ := mem_iUnion.mp (he hx)
    let R := ⋃ k : {k : Fin n // k≠j}, D k
    have hRc : IsClosed R := isClosed_iUnion_of_finite (fun _ => isClosed_closedBall)
    have hDR : Disjoint (D j) R := by
      apply Set.disjoint_left.mpr
      intro z hz hzR
      obtain ⟨k,hk⟩ := mem_iUnion.mp hzR
      exact Set.disjoint_left.mp (hD (Ne.symm k.property)) hz hk
    have hU : E i ⊆ D j ∪ R := by
      intro y hy
      obtain ⟨k,hk⟩ := mem_iUnion.mp (he hy)
      by_cases e : k=j
      · subst k
        exact Or.inl hk
      · exact Or.inr (mem_iUnion.mpr ⟨⟨k,e⟩,hk⟩)
    have H := (isPreconnected_iff_subset_of_fully_disjoint_closed (hEc i)).mp (hE i).isPreconnected
      (D j) R isClosed_closedBall hRc hU hDR
    exact ⟨j,H.resolve_right (fun h => Set.disjoint_left.mp hDR hj (h hx))⟩
  choose j hj using hChoose
  let S := Finset.univ.image j
  have hSub : (⋃ i, E i) ⊆ ⋃ z : S, D z := by
    intro z hz
    obtain ⟨i,hi⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨⟨j i,Finset.mem_image_of_mem j (Finset.mem_univ i)⟩,hj i hi⟩
  have hSum : ∑ z : S, r z ≤ B := by
    rw [Finset.sum_coe_sort]
    exact (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ S)
      (fun i _ _ => hr i)).trans hs
  have H := fixed_cover_of_fintype (fun z : S => c z) (fun z : S => r z)
    (fun z => hr z) hSub hSum
  apply H.mono_size
  rw [Fintype.card_coe,← Finset.card_univ]
  exact Finset.card_image_le

end Lemniscate22
#print axioms Lemniscate22.pairwise_disjoint_disk_cover
#print axioms Lemniscate22.fixed_cover_compress_connected
