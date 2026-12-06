import LemniscateCompactTransfer
import ClosedDiskFusion

namespace Lemniscate22
open Set Metric
open scoped BigOperators

theorem coveredAtCost_mono {K : Set ℂ} {r s : ℝ} (h : CoveredAtCost K r) (hrs : r ≤ s) :
    CoveredAtCost K s := by
  obtain ⟨n,c,R,hn,hC,hS⟩ := h
  exact ⟨n,c,R,hn,hC,hS.trans hrs⟩

theorem coveredAtCost_union {K J : Set ℂ} {r s : ℝ} (h : CoveredAtCost K r) (h' : CoveredAtCost J s) :
    CoveredAtCost (K∪J) (r+s) := by
  obtain ⟨n,c,R,hn,hC,hS⟩ := h
  obtain ⟨m,d,S,hm,hD,hT⟩ := h'
  let A : Fin (n+m) → ℂ := Fin.append c d
  let B : Fin (n+m) → ℝ := Fin.append R S
  refine ⟨n+m,A,B,?_,?_,?_⟩
  · rw [Fin.forall_fin_add]
    exact ⟨fun j => by simpa [B] using hn j, fun j => by simpa [B] using hm j⟩
  · rintro z (hz|hz)
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (hC hz)
      exact mem_iUnion.mpr ⟨Fin.castAdd m i,by simpa [A,B] using hi⟩
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (hD hz)
      exact mem_iUnion.mpr ⟨Fin.natAdd n i,by simpa [A,B] using hi⟩
  · rw [Fin.sum_univ_add]
    simpa [A,B] using add_le_add hS hT

theorem diskCoverContent_nonneg (K : Set ℂ) : 0 ≤ diskCoverContent K := by
  apply Real.sInf_nonneg
  rintro _ ⟨n,c,R,h,_,h'⟩
  exact (Finset.sum_nonneg (fun i _ => h i)).trans h'

theorem coveredAtCost_of_content_lt {K : Set ℂ} (hK : Bornology.IsBounded K) {r : ℝ}
    (hr : diskCoverContent K < r) : CoveredAtCost K r := by
  have hN : {v : ℝ | CoveredAtCost K v}.Nonempty := by
    obtain ⟨s,hs⟩ := hK.subset_closedBall (0:ℂ)
    refine ⟨max 0 s,1,(fun _ => (0:ℂ)),(fun _ => max 0 s),fun _ => le_max_left _ _,?_,?_⟩
    · intro z hz
      exact mem_iUnion.mpr ⟨0,(closedBall_subset_closedBall (le_max_right _ _)) (hs hz)⟩
    · simp
  obtain ⟨s,hs,hsr⟩ := exists_lt_of_csInf_lt hN hr
  exact coveredAtCost_mono hs hsr.le

theorem diskCoverContent_union_le {K J : Set ℂ} (hK : Bornology.IsBounded K)
    (hJ : Bornology.IsBounded J) :
    diskCoverContent (K∪J) ≤ diskCoverContent K + diskCoverContent J := by
  by_contra! H
  let e := (diskCoverContent (K∪J)-diskCoverContent K-diskCoverContent J)/3
  have he : 0<e := by dsimp [e]; linarith
  have hk := coveredAtCost_of_content_lt hK (lt_add_of_pos_right (diskCoverContent K) he)
  have hj := coveredAtCost_of_content_lt hJ (lt_add_of_pos_right (diskCoverContent J) he)
  have hh := diskCoverContent_le_of_covered (coveredAtCost_union hk hj)
  dsimp [e] at hh
  linarith

end Lemniscate22
#print axioms Lemniscate22.coveredAtCost_of_content_lt
#print axioms Lemniscate22.diskCoverContent_union_le
