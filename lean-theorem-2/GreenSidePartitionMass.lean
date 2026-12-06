import FiniteComponentMassPartition
import EmpiricalChargeComponentMass
open scoped Polynomial BigOperators
namespace Lemniscate22
open Set Complex Polynomial Finset Function
noncomputable section

private theorem green_side_indicator {α ι : Type*} [Fintype ι] (U : ι → Set α)
    (K₁ K₂ : Set α) (hdis : Disjoint K₁ K₂)
    (hsep : ∀ i, Disjoint (U i) K₁ ∨ Disjoint (U i) K₂) {x : α} (hx : x∈K₁∪K₂)
    (hcover : ∃ i, x∈U i) :
    (x∈K₁ ↔ ∃ i, ¬Disjoint (U i) K₁ ∧ x∈U i) ∧
    (x∈K₂ ↔ ∃ i, Disjoint (U i) K₁ ∧ x∈U i) := by
  have h₁ (i : ι) (hi : ¬Disjoint (U i) K₁) (hix : x∈U i) : x∈K₁ :=
    hx.resolve_right (fun hp => (Set.disjoint_left.mp ((hsep i).resolve_left hi)) hix hp)
  have h₂ (i : ι) (hi : Disjoint (U i) K₁) (hix : x∈U i) : x∈K₂ :=
    hx.resolve_left (fun hp => Set.disjoint_left.mp hi hix hp)
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩⟩
  · intro h
    obtain ⟨i,hi⟩ := hcover
    exact ⟨i,fun H => Set.disjoint_left.mp H hi h,hi⟩
  · rintro ⟨i,hi,hix⟩
    exact h₁ i hi hix
  · intro h
    obtain ⟨i,hi⟩ := hcover
    refine ⟨i,?_ ,hi⟩
    by_contra H
    exact Set.disjoint_left.mp hdis (h₁ i H hi) h
  · rintro ⟨i,hi,hix⟩
    exact h₂ i hi hix

/-- Root and point counts can use the same arbitrary finite partition, with
the two merger sides distinguished only by which components meet them. -/
theorem green_side_count_partition {α ι : Type*} [Fintype ι]
    (U : ι → Set α) (K₁ K₂ : Set α) (hdis : Disjoint K₁ K₂)
    (hpair : Pairwise (Disjoint on U))
    (hsep : ∀ i, Disjoint (U i) K₁ ∨ Disjoint (U i) K₂)
    (m : Multiset α) (hK : ∀ z∈m,z∈K₁∪K₂) (hcov : ∀ z∈m, ∃ i,z∈U i) :
    letI : DecidableEq ι := Classical.decEq _
    letI : ∀ i : ι, Decidable (Disjoint (U i) K₁) := fun _ => Classical.propDecidable _
    letI : ∀ i : ι, DecidablePred (· ∈ U i) := fun _ => Classical.decPred _
    letI : DecidablePred (· ∈ K₁) := Classical.decPred _
    letI : DecidablePred (· ∈ K₂) := Classical.decPred _
    (∑ i ∈ (Finset.univ.filter fun i => ¬Disjoint (U i) K₁), (m.filter (· ∈ U i)).card) =
      (m.filter (· ∈ K₁)).card ∧
    (∑ i ∈ (Finset.univ.filter fun i => Disjoint (U i) K₁), (m.filter (· ∈ U i)).card) =
      (m.filter (· ∈ K₂)).card := by
  classical
  have hd (x : α) (i j : ι) (hi : x∈U i) (hj : x∈U j) : i=j := by
    by_contra h
    exact Set.disjoint_left.mp (hpair h) hi hj
  constructor
  · apply multiset_partition_region_count
    · exact fun x hm i hi j hj => hd x i j
    · intro x hm
      simpa only [Finset.mem_filter,Finset.mem_univ,true_and] using
        (green_side_indicator U K₁ K₂ hdis hsep (hK x hm) (hcov x hm)).1
  · apply multiset_partition_region_count
    · exact fun x hm i hi j hj => hd x i j
    · intro x hm
      simpa only [Finset.mem_filter,Finset.mem_univ,true_and] using
        (green_side_indicator U K₁ K₂ hdis hsep (hK x hm) (hcov x hm)).2

end
end Lemniscate22
#print axioms Lemniscate22.green_side_count_partition
